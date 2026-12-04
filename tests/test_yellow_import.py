"""Tests for the staged Yellow importer (utils/yellow/import.py).

Runs the importer over pokeyellow into a temp dir and checks counts against
the Yellow source, warp integrity, and that every generated file assembles
in isolation (utils/yellow/check_asm.py).
"""

import json
import os
import re
import subprocess
import sys
from pathlib import Path

import pytest

ROOT = Path(__file__).resolve().parent.parent
IMPORTER = ROOT / 'utils/yellow/import.py'
YELLOW = Path(os.environ.get('POKEYELLOW', '/home/user/pokeyellow'))

pytestmark = pytest.mark.skipif(not YELLOW.exists(), reason='pokeyellow source not found (set POKEYELLOW)')

sys.path.insert(0, str(ROOT / 'utils/yellow'))


@pytest.fixture(scope='module')
def out(tmp_path_factory):
    d = tmp_path_factory.mktemp('yellow_out')
    subprocess.run([sys.executable, str(IMPORTER), str(YELLOW), '--out', str(d)],
                   check=True, capture_output=True)
    return d


@pytest.fixture(scope='module')
def report(out):
    return json.loads((out / 'report.json').read_text())


@pytest.fixture(scope='module')
def yellow():
    from yellow_source import Yellow
    y = Yellow(YELLOW)
    for c in ('TRADE_CENTER', 'COLOSSEUM'):   # PC keeps its own link rooms
        y.maps.pop(c)
    return y


def parse_warps(path):
    return [tuple(a.strip() for a in m.group(1).split(','))
            for m in re.finditer(r'^\twarp_event (.*)$', path.read_text(), re.M)]


def test_map_count(out, report, yellow):
    # 249 Yellow map ids - 21 UNUSED_MAP_* - 4 *_COPY maps (no reachable header)
    # - Trade Center and Colosseum (PC's link rooms are kept instead)
    assert report['counts']['maps'] == 221 == len(yellow.maps)
    assert len(list((out / 'maps').glob('*.asm'))) == 221
    consts = re.findall(r'^\tmap_const (\w+),', (out / 'constants/map_constants.asm').read_text(), re.M)
    # + PC's Pokecenter 2F, Trade Center, Colosseum (utils/yellow/live_config.json)
    assert len(consts) == len(set(consts)) == 224


def test_groups_under_limit(out):
    text = (out / 'constants/map_constants.asm').read_text()
    for group in text.split('newgroup')[1:]:
        assert group.count('map_const') < 255


def test_warps_match_yellow(out, yellow):
    for ym in yellow.maps.values():
        assert len(parse_warps(out / 'maps' / f'{ym.name}.asm')) == len(ym.warps), ym.name


def test_warp_destinations_exist(out, yellow):
    names = {m.const: m.name for m in yellow.maps.values()}
    nwarps = {m.const: len(m.warps) for m in yellow.maps.values()}
    for ym in yellow.maps.values():
        for x, y, dest, n in parse_warps(out / 'maps' / f'{ym.name}.asm'):
            assert dest in names, (ym.name, dest)
            n = int(n)
            assert n == -1 or 1 <= n <= nwarps[dest], (ym.name, dest, n)


def test_item_balls(report):
    # 111 Yellow object_events carry a 7th arg, but 3 of them (Blue's house
    # Daisy x2 and Town Map) carry item 0 and are not item balls.
    assert report['counts']['item_balls'] == 108


def test_hidden_items(report, yellow):
    total = sum(1 for evs in yellow.hidden_events.values() for e in evs if e[2] == 'HiddenItems')
    assert total == 55
    # one of the 55 is on UNUSED_MAP_6F, which is not imported
    assert report['counts']['hidden_items'] == 54


def test_trainers(report):
    assert report['counts']['trainers'] == 329
    assert report['counts']['generic_trainers'] + report['counts']['todo_trainer_script'] == 329


def test_wild(report, yellow):
    # 60 wild tables in Yellow: NothingWildMons and the two empty Pokemon
    # Tower floors have no encounters
    assert len(yellow.wild_tables) == 60
    assert report['counts']['wild_maps'] == 57


def test_connections(report, out):
    assert report['counts']['connections'] == 78
    text = (out / 'data/maps/attributes.asm').read_text()
    assert text.count('\tconnection ') == 78


def test_ablk_sizes(out, yellow):
    for ym in yellow.maps.values():
        stem = Path(ym.blk_file).stem
        assert (out / 'maps' / f'{stem}.ablk').stat().st_size == ym.width * ym.height, ym.name


def test_no_bad_chars(report):
    assert report['charmap_issues'] == {}


def test_assembles(out):
    r = subprocess.run([sys.executable, str(ROOT / 'utils/yellow/check_asm.py'), '--out', str(out)],
                       capture_output=True, text=True)
    assert r.returncode == 0, r.stdout[-4000:]


def test_live_tree_is_current(out):
    """the live tables equal a fresh run (re-run `import.py --apply` after
    changing the importer or its inputs); map scripts still carrying an
    untouched generated marker equal the fresh output"""
    import live
    for rel in live.APPLY_FILES:
        assert (ROOT / rel).read_bytes() == (out / rel).read_bytes(), rel
    for p in (out / 'maps').glob('*'):
        dst = ROOT / 'maps' / p.name
        assert dst.exists(), p.name
        if p.suffix == '.ablk' or live.is_untouched(dst.read_text()):
            assert dst.read_bytes() == p.read_bytes(), p.name


def test_hand_edits_are_protected(tmp_path):
    import live
    text = live.mark_generated('Foo_MapScriptHeader:\n\tend\n')
    assert live.is_untouched(text)
    assert not live.is_untouched(text.replace('\tend', '\tend ; edited'))
    assert not live.is_untouched(text.split('\n', 1)[1])


def test_event_flag_merge():
    import live
    src = '\tconst_def\n' + '\tconst_skip\n' * 9 + '\tconst EVENT_PC\n\tconst EVENT_OLD ; yellow\n\tconst_skip\n'
    text, st = live.merge_event_flags(src, ['EVENT_PC', 'EVENT_NEW'])
    lines = text.split('\n')
    # slots 0-7 are the per-map temporary flags: never used
    assert lines[9] == '\tconst EVENT_NEW ; yellow'
    assert '\tconst_skip ; was EVENT_OLD (yellow)' in lines
    assert st['shared_with_pc'] == 1 and st['added'] == 1
    # stable: re-merging keeps the slot
    text2, st2 = live.merge_event_flags(text, ['EVENT_PC', 'EVENT_NEW'])
    assert text2 == text and st2['kept'] == 1
