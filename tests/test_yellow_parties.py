"""Yellow trainer parties and the species/item/class maps (utils/yellow/).

    python3 -m pytest tests/test_yellow_parties.py
"""

import json
import re
import sys
from pathlib import Path

import pytest

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / 'utils/yellow'))

import yellow_data as yd  # noqa: E402

pytestmark = pytest.mark.skipif(not (yd.YELLOW / 'data/trainers/parties.asm').exists(),
                                reason='needs pokeyellow (set POKEYELLOW)')

HERE = ROOT / 'utils/yellow'


def load(name):
    return json.loads((HERE / name).read_text())


@pytest.fixture(scope='module')
def parties():
    return yd.yellow_parties()


def test_party_count(parties):
    assert len(parties) == 396
    index = load('out/trainer_index.json')
    assert len(index) == 396
    assert set(index) == {f'{p["class"]},{p["index"]}' for p in parties}
    staged = (ROOT / 'data/trainers/parties.asm').read_text()
    assert len(re.findall(r'^\t; Yellow \w+ #\d+:', staged, re.M)) == 396


def test_every_class_mapped(parties):
    cmap = load('trainer_class_map.json')
    pc = set(yd.pc_classes())
    for c in yd.yellow_classes()[1:]:
        assert c in cmap, c
        assert cmap[c] in pc, (c, cmap[c])
    for p in parties:
        assert p['class'] in cmap


def test_every_species_mapped(parties):
    smap = load('species_map.json')
    pc = set(yd.pc_species())
    for s in yd.yellow_species():
        assert s in smap, s
        assert smap[s] is None or smap[s] in pc, s
    for p in parties:
        for _, s in p['mons']:
            assert smap[s] in pc, s


def test_every_item_mapped():
    imap = load('item_map.json')
    items, key, tmhm = yd.pc_items()
    pools = {'item': set(items), 'key_item': set(key), 'tmhm': set(tmhm),
             'special': {'POKEDEX', 'MAP_CARD'}}
    for i in yd.yellow_items():
        assert i in imap, i
        e = imap[i]
        if e['kind'] in pools:
            assert e['pc'] in pools[e['kind']], (i, e)
        elif e['kind'] == 'badge':
            assert e['pc'].startswith('ENGINE_') and e['pc'].endswith('BADGE')
        else:
            assert e['kind'] in ('none', 'missing') and e['pc'] is None and e['note'], i
    for i in yd.yellow_items():
        if i.startswith(('TM_', 'HM_')):
            assert imap[i]['kind'] == 'tmhm', i


def test_every_move_mapped():
    mmap = load('move_map.json')
    pc = set(yd.pc_moves())
    for m in yd.yellow_moves():
        assert mmap[m] in pc, m


def test_index_ids_match_staged_constants():
    index = load('out/trainer_index.json')
    consts = (ROOT / 'constants/trainer_constants.asm').read_text()
    staged = (ROOT / 'data/trainers/parties.asm').read_text()
    defined = set(re.findall(r'^\tconst (\w+)', consts, re.M))
    for k, v in index.items():
        if not v['pc_id'].isdigit():
            assert v['pc_id'] in defined, k
        assert f'\tdef_trainer {v["pc_id"]}, "{v["name"]}"' in staged, k


def test_rival_variants_keep_yellow_order():
    """scripts pick a rival team as base + wRivalStarter (1-3), as Yellow does"""
    index = load('out/trainer_index.json')
    for k, pc_id in [('RIVAL2,2', 'RIVAL2_TOWER_JOLTEON'), ('RIVAL2,6', 'RIVAL2_SILPH_FLAREON'),
                     ('RIVAL2,10', 'RIVAL2_ROUTE22_VAPOREON'), ('RIVAL3,1', 'CHAMPION_JOLTEON')]:
        assert index[k]['pc_id'] == pc_id
        assert index[k]['pc_index'] == int(k.split(',')[1])


def test_parties_are_wired():
    """wave 2 wired the staged parties; convert_parties.py is frozen (see its
    docstring), so the old "staged output is current" check is retired"""
    live = (ROOT / 'data/trainers/parties.asm').read_text()
    assert 'STAGED' not in live.splitlines()[0]
    for f in ('parties.asm', 'trainer_constants.asm'):
        assert not (HERE / 'out' / f).exists(), f
