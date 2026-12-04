"""Yellow's map set in the live build (pyboy; modelled on pokeyellow's
tests/test_maps.py).

Run from the repo root after `make`:  python3 -m pytest -q tests/test_yellow_maps.py
Set ROM=path/to/rom.gbc to test a specific build (its .sym must sit beside it).

One New Game boot is saved and restored for every case. Each map is entered
the way the `warp` script command does it (WRAM + MAPSETUP_WARP), at its first
warp's coordinates, then checked for: it loaded, no crash handler ran, the
player sprite and map tiles are on screen. Then a few walks: connections,
warps both ways, a trainer, an item ball, a sign, a wild encounter.
"""

import re

import pytest

from emu import ROOT, Emu, map_ids, map_table, warps_of

MAPS = map_table()
PIKACHU = 25


def event_index(flag):
    n = 0
    for line in open(ROOT / 'constants/event_flags.asm'):
        s = line.split(';')[0].strip()
        if s.startswith('const_def'):
            n = 0
        elif s.startswith('const_skip'):
            n += 1
        elif s.startswith('const '):
            if s.split()[1] == flag:
                return n
            n += 1
    raise KeyError(flag)


@pytest.fixture(scope='module')
def emu():
    e = Emu()
    ids = map_ids()
    assert e.boot_to_overworld(ids['REDS_HOUSE_2F']), f'never reached REDS_HOUSE_2F; on {e.cur_map()}'
    e.ids = ids
    e.home = e.snapshot()
    e.give_mon(PIKACHU, 10)
    assert e['wPartyCount'] == 1
    e.party = e.snapshot()
    yield e
    e.close()


def event_set(e, flag):
    i = event_index(flag)
    b, a = e.sym['wEventFlags']
    return bool(e.m[b, a + i // 8] >> (i % 8) & 1)


def enter(e, const, x, y, frames=240, state=None):
    e.restore(state or e.home)
    e.crashes.clear()
    g, n = e.ids[const]
    e.warp(g, n, x, y, frames)


@pytest.mark.parametrize('const,name,group,number,width,height', MAPS, ids=[m[0] for m in MAPS])
def test_map_loads(emu, const, name, group, number, width, height):
    warps = warps_of(name)
    x, y = (warps[0][0], warps[0][1]) if warps else (width, 2)  # top edge: no open sea
    enter(emu, const, x, y)
    assert not emu.crashes, f'crash handler hit: {emu.crashes}'
    assert emu.cur_map() == (group, number), f'map did not load (on {emu.cur_map()})'
    assert emu.player_sprite_visible(), 'no player sprite'
    assert len(emu.bg_tiles()) > 2, 'no map tiles on screen'


def test_new_game_start(emu):
    emu.restore(emu.home)
    assert emu.cur_map() == emu.ids['REDS_HOUSE_2F']
    assert emu.xy() == (3, 6)  # Yellow's NewGameWarp


def test_pallet_route1_viridian_connections(emu):
    # past Oak's intro: SCENE_PALLETTOWN_NOOP, so his north-exit stop (the
    # Pikachu cutscene, tests/test_yellow_story_area1.py) stays out of the way
    emu.restore(emu.home)
    emu['wPalletTownSceneID'] = 1
    enter(emu, 'PALLET_TOWN', 10, 2, state=emu.snapshot())
    assert emu.walk('up', 4, lambda: emu.cur_map() == emu.ids['ROUTE_1']), emu.cur_map()
    enter(emu, 'ROUTE_1', 10, 3)
    assert emu.walk('up', 5, lambda: emu.cur_map() == emu.ids['VIRIDIAN_CITY']), emu.cur_map()
    # and back south
    assert emu.walk('down', 5, lambda: emu.cur_map() == emu.ids['ROUTE_1']), emu.cur_map()
    assert not emu.crashes


def warp_pair(e, outside, inside):
    """Walk up into the door of `outside` that leads to `inside`, then back."""
    door = next((x, y) for x, y, dest, _ in warps_of(dict((c, n) for c, n, *_ in MAPS)[outside]) if dest == inside)
    enter(e, outside, door[0], door[1] + 1)
    assert e.walk('up', 3, lambda: e.cur_map() == e.ids[inside]), f'{outside} -> {inside}: on {e.cur_map()}'
    e.wait(60)
    assert e.walk('down', 4, lambda: e.cur_map() == e.ids[outside]), f'{inside} -> {outside}: on {e.cur_map()}'
    e.wait(60)
    assert not e.crashes


@pytest.mark.parametrize('outside,inside', [
    ('PALLET_TOWN', 'REDS_HOUSE_1F'),
    ('VIRIDIAN_CITY', 'VIRIDIAN_POKECENTER'),
    ('PEWTER_CITY', 'PEWTER_GYM'),
])
def test_warps_both_ways(emu, outside, inside):
    warp_pair(emu, outside, inside)


def test_reds_house_stairs(emu):
    emu.restore(emu.home)
    start = emu.cur_map()
    path = ['right'] * 6 + ['up'] * 6 + ['right'] * 3 + ['left'] * 6 + ['up'] * 2 + ['down'] * 6 + ['right'] * 6
    for d in path:
        emu.walk(d, 1)
        if emu.cur_map() != start:
            break
    emu.wait(60)
    assert emu.cur_map() == emu.ids['REDS_HOUSE_1F']


def test_viridian_forest_trainer_battle(emu):
    # Bug Catcher at (30, 33) facing left: talk to him from the left
    enter(emu, 'VIRIDIAN_FOREST', 29, 33, state=emu.party)
    emu.walk('right', 1)
    for _ in range(12):
        emu.press('a', after=30)
        if emu['wBattleMode']:
            break
    assert emu['wBattleMode'] == 2, 'no trainer battle'
    assert not emu.crashes


def test_item_ball(emu):
    flag = 'EVENT_VIRIDIAN_FOREST_POTION'
    enter(emu, 'VIRIDIAN_FOREST', 25, 12)
    assert not event_set(emu, flag)
    emu.walk('up', 1)
    for _ in range(6):
        emu.press('a', after=40)
    assert event_set(emu, flag), 'item ball not picked up'
    assert not emu.crashes


def test_sign(emu):
    enter(emu, 'PALLET_TOWN', 13, 14)
    emu.walk('up', 1)
    emu.pb.button('a', 4)
    shown = False
    for _ in range(60):
        emu.wait(2)
        if emu['wScriptRunning']:
            shown = True
            break
    assert shown, 'sign script did not run'
    emu.wait(60)
    assert not emu.crashes


def test_route1_wild_encounter(emu):
    enter(emu, 'ROUTE_1', 12, 6, state=emu.party)
    for i in range(80):
        emu.walk('right' if i % 4 < 2 else 'left', 1)
        if emu['wBattleMode']:
            break
    assert emu['wBattleMode'] == 1, 'no wild encounter in Route 1 grass'
    assert not emu.crashes
