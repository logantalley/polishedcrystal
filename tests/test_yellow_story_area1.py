"""Area 1 story events (Pallet Town, Route 1, Viridian City, Routes 2/22,
Viridian Forest, Pewter City), checked headlessly with pyboy.

Each test warps next to its event with the flags it needs, instead of playing
up to it. Tests that run a whole battle are marked slow and only run with
YELLOW_SLOW=1 (python3 -m pytest -q tests/test_yellow_story_area1.py).
"""

import os

import pytest

from emu import ROOT, Emu, map_ids

PIKACHU = 25
BLASTOISE = 9
SURF = 0x39

slow = pytest.mark.skipif(not os.environ.get('YELLOW_SLOW'), reason='slow: set YELLOW_SLOW=1')


def const_index(path, name):
    n = None
    for line in open(ROOT / path):
        s = line.split(';')[0].strip()
        if s.startswith('const_def'):
            parts = s.split()
            n = int(parts[1], 0) if len(parts) > 1 else 0
        elif s.startswith('const_skip'):
            n += 1
        elif s.startswith('const '):
            if s.split()[1] == name:
                return n
            n += 1
    raise KeyError(name)


def scene(name):
    return const_index('constants/yellow_area1_constants.asm', name)


def set_flag(e, flag, value=True, table='wEventFlags', path='constants/event_flags.asm'):
    i = const_index(path, flag)
    b, a = e.sym[table]
    v = e.m[b, a + i // 8]
    e.m[b, a + i // 8] = (v | (1 << (i % 8))) if value else (v & ~(1 << (i % 8)))


def flag(e, name, table='wEventFlags', path='constants/event_flags.asm'):
    i = const_index(path, name)
    b, a = e.sym[table]
    return bool(e.m[b, a + i // 8] >> (i % 8) & 1)


@pytest.fixture(scope='module')
def emu():
    e = Emu()
    ids = map_ids()
    assert e.boot_to_overworld(ids['REDS_HOUSE_2F'])
    e.ids = ids
    e.home = e.snapshot()
    e.give_mon(PIKACHU, 10)
    assert e['wPartyCount'] == 1
    e.party = e.snapshot()
    yield e
    e.close()


def enter(e, const, x, y, flags=(), clear=(), scenes=None, state=None, frames=240):
    e.restore(state or e.party)
    e.crashes.clear()
    for f in flags:
        set_flag(e, f)
    for f in clear:
        set_flag(e, f, False)
    for var, val in (scenes or {}).items():
        e[var] = val
    g, n = e.ids[const]
    e.warp(g, n, x, y, frames)
    assert e.cur_map() == (g, n)


def finish(e, presses=300, button='a', after=20):
    """Press through a running script until it ends."""
    for _ in range(presses):
        if not e['wScriptRunning']:
            e.wait(40)
            if not e['wScriptRunning']:
                return True
        e.press(button, after=after)
    return False


def test_pallet_oak_stops_player_and_catches_pikachu(emu):
    enter(emu, 'PALLET_TOWN', 10, 1, state=emu.home)
    emu.walk('up', 1)
    for _ in range(400):
        if emu.cur_map() == emu.ids['OAKS_LAB']:
            break
        emu.press('a', after=20)
    assert emu.cur_map() == emu.ids['OAKS_LAB']
    assert flag(emu, 'EVENT_OAK_APPEARED_IN_PALLET')
    assert emu['wPalletTownSceneID'] == scene('SCENE_PALLETTOWN_NOOP')
    assert not emu.crashes


def test_oaks_lab_blue_takes_eevee_and_player_gets_pikachu(emu):
    enter(emu, 'OAKS_LAB', 7, 4, state=emu.home,
          flags=['EVENT_FOLLOWED_OAK_INTO_LAB', 'EVENT_FOLLOWED_OAK_INTO_LAB_2',
                 'EVENT_OAK_ASKED_TO_CHOOSE_MON', 'EVENT_TOGGLE_OAKS_LAB_OAK_2'],
          clear=['EVENT_TOGGLE_OAKS_LAB_RIVAL', 'EVENT_TOGGLE_STARTER_BALL_1', 'EVENT_TOGGLE_OAKS_LAB_OAK_1'],
          scenes={'wOaksLabSceneID': scene('SCENE_OAKSLAB_CANT_LEAVE'), 'wPalletTownSceneID': 1})
    emu.press('up', hold=2, after=10)
    emu.press('a', after=30)
    assert finish(emu, 120, after=30)
    assert emu['wPartyCount'] == 1
    assert emu['wPartyMon1Species'] == PIKACHU
    assert emu['wPartyMon1Level'] == 5
    assert flag(emu, 'EVENT_GOT_STARTER')
    # Yellow gives Oak's Pikachu without a nickname prompt (mashing A would
    # otherwise have typed a nickname)
    nick = emu.addr('wPartyMonNicknames')
    assert [emu.m[1, nick + i] for i in range(3)] == [0x8f, 0xa8, 0xaa]  # "Pik"
    assert not flag(emu, 'EVENT_GIFT_MON_NO_NICKNAME')
    assert emu['wRivalStarter'] == 1  # RIVAL_STARTER_JOLTEON
    assert emu['wOaksLabSceneID'] == scene('SCENE_OAKSLAB_RIVAL_CHALLENGE')
    emu.lab_after_pikachu = emu.snapshot()


@slow
def test_oaks_lab_rival_eevee_battle(emu):
    if not hasattr(emu, 'lab_after_pikachu'):
        pytest.skip('needs test_oaks_lab_blue_takes_eevee_and_player_gets_pikachu')
    emu.restore(emu.lab_after_pikachu)
    emu.walk('down', 3)
    for _ in range(400):
        if emu['wOaksLabSceneID'] == scene('SCENE_OAKSLAB_NOOP') and not emu['wScriptRunning']:
            break
        emu.press('a', after=20)
    assert flag(emu, 'EVENT_BATTLED_RIVAL_IN_OAKS_LAB')
    assert emu['wRivalStarter'] in (2, 3)  # won -> Flareon, lost -> Vaporeon
    assert not emu.crashes


def test_viridian_mart_gives_oaks_parcel(emu):
    enter(emu, 'VIRIDIAN_MART', 3, 7, flags=['EVENT_GOT_STARTER', 'EVENT_BATTLED_RIVAL_IN_OAKS_LAB'],
          scenes={'wViridianMartSceneID': scene('SCENE_VIRIDIANMART_OAKS_PARCEL')}, frames=60)
    assert finish(emu, 60, after=30)
    assert flag(emu, 'EVENT_GOT_OAKS_PARCEL')
    assert emu['wViridianMartSceneID'] == scene('SCENE_VIRIDIANMART_NOOP')
    emu.with_parcel = emu.snapshot()


def test_oak_takes_parcel_and_gives_pokedex(emu):
    if not hasattr(emu, 'with_parcel'):
        pytest.skip('needs test_viridian_mart_gives_oaks_parcel')
    enter(emu, 'OAKS_LAB', 5, 3, state=emu.with_parcel,
          flags=['EVENT_FOLLOWED_OAK_INTO_LAB', 'EVENT_TOGGLE_OAKS_LAB_OAK_2'],
          clear=['EVENT_TOGGLE_OAKS_LAB_OAK_1'],
          scenes={'wOaksLabSceneID': scene('SCENE_OAKSLAB_NOOP'), 'wPalletTownSceneID': 1})
    emu.press('up', hold=2, after=10)
    emu.press('a', after=30)
    assert finish(emu, 200, after=25)
    assert flag(emu, 'EVENT_OAK_GOT_PARCEL')
    assert flag(emu, 'EVENT_GOT_POKEDEX')
    assert not flag(emu, 'EVENT_TOGGLE_ROUTE_22_RIVAL_1')
    assert emu['wViridianCitySceneID'] == scene('SCENE_VIRIDIANCITY_AFTER_POKEDEX')
    assert not emu.crashes


def test_daisy_gives_town_map(emu):
    enter(emu, 'BLUES_HOUSE', 2, 4, flags=['EVENT_GOT_POKEDEX', 'EVENT_TOGGLE_DAISY_WALKING'],
          clear=['EVENT_TOGGLE_DAISY_SITTING'])
    emu.press('up', hold=2, after=10)
    emu.press('a', after=30)
    assert finish(emu, 40, after=30)
    assert flag(emu, 'EVENT_GOT_TOWN_MAP')
    # Yellow's Town Map is a key item (usable from the bag)
    town_map = const_index('constants/item_constants.asm', 'TOWN_MAP')
    keys = emu.addr('wKeyItems')
    assert town_map in [emu.m[1, keys + i] for i in range(8)]


def test_viridian_old_man_catching_demo(emu):
    enter(emu, 'VIRIDIAN_CITY', 19, 10, flags=['EVENT_GOT_POKEDEX', 'EVENT_TOGGLE_LYING_OLD_MAN'],
          clear=['EVENT_TOGGLE_OLD_MAN_2'],
          scenes={'wViridianCitySceneID': scene('SCENE_VIRIDIANCITY_AFTER_POKEDEX')})
    emu.walk('up', 1)
    emu.wait(20)
    assert emu['wScriptRunning']
    assert finish(emu, 120, after=30)
    assert flag(emu, 'EVENT_COMPLETED_CATCH_TRAINING')
    assert not emu.crashes


@slow
def test_route22_first_rival_battle(emu):
    enter(emu, 'ROUTE_22', 30, 5, state=emu.home, flags=['EVENT_GOT_POKEDEX', 'EVENT_1ST_ROUTE22_RIVAL_BATTLE',
                                         'EVENT_ROUTE22_RIVAL_WANTS_BATTLE'],
          clear=['EVENT_TOGGLE_ROUTE_22_RIVAL_1'])
    emu.give_mon(BLASTOISE, 70)
    b, a = emu.sym['wPartyMon1Moves']
    for k in range(4):
        emu.m[b, a + k] = SURF
    emu.walk('left', 2)
    for _ in range(400):
        if flag(emu, 'EVENT_BEAT_ROUTE22_RIVAL_1ST_BATTLE') and not emu['wScriptRunning']:
            break
        emu.press('a', after=20)
    assert flag(emu, 'EVENT_BEAT_ROUTE22_RIVAL_1ST_BATTLE')
    assert not emu.crashes


def test_route22_gate_needs_boulder_badge(emu):
    enter(emu, 'ROUTE_22_GATE', 4, 3)
    emu.walk('up', 1)
    assert finish(emu, 20, after=30)
    assert emu.xy()[1] >= 3  # pushed back


def test_pewter_gym_kid_blocks_east_exit(emu):
    enter(emu, 'PEWTER_CITY', 36, 18)
    emu.walk('up', 1)
    assert finish(emu, 120, after=20)
    assert emu.xy() == (11, 18)  # led round to the gym
    assert not emu.crashes


def test_pewter_east_exit_open_after_brock(emu):
    enter(emu, 'PEWTER_CITY', 36, 18, flags=['EVENT_BEAT_BROCK'],
          scenes={'wPewterCitySceneID': scene('SCENE_PEWTERCITY_NOOP')})
    emu.walk('up', 1)
    emu.wait(30)
    assert emu.xy() == (36, 17) and not emu['wScriptRunning']


@pytest.mark.parametrize('x,y,face', [(27, 18, 'up'), (27, 16, 'down')])
def test_pewter_museum_guy_leads_to_museum(emu, x, y, face):
    enter(emu, 'PEWTER_CITY', x, y)
    emu.press(face, hold=2, after=10)
    emu.press('a', after=60)
    emu.press('down', after=10)  # "Did you check out the Museum?" -> No
    emu.press('a', after=40)
    assert finish(emu, 150, after=20)
    assert emu.xy() == (14, 8)  # right below the museum door


def test_museum_ticket(emu):
    enter(emu, 'MUSEUM_1F', 10, 7, scenes={'wMuseum1FSceneID': scene('SCENE_MUSEUM1F_TICKET')})
    emu.walk('up', 3)
    emu.wait(20)
    assert emu['wScriptRunning']
    emu.press('a', after=40)
    emu.press('a', after=30)  # yes
    assert finish(emu, 30, after=30)
    assert flag(emu, 'EVENT_BOUGHT_MUSEUM_TICKET')
    assert emu['wMuseum1FSceneID'] == scene('SCENE_MUSEUM1F_NOOP')


@slow
def test_brock(emu):
    enter(emu, 'PEWTER_GYM', 4, 12, state=emu.home, flags=['EVENT_BEAT_PEWTER_GYM_TRAINER_0'])
    emu.give_mon(BLASTOISE, 70)
    b, a = emu.sym['wPartyMon1Moves']
    for k in range(4):
        emu.m[b, a + k] = SURF
    emu.walk('up', 12)
    assert emu.xy() == (4, 2)
    emu.press('a', after=30)
    for _ in range(600):
        emu.press('a', after=20)
        if flag(emu, 'EVENT_GOT_TM34') and not emu['wScriptRunning']:
            break
    assert flag(emu, 'EVENT_BEAT_BROCK')
    assert flag(emu, 'EVENT_GOT_TM34')
    assert flag(emu, 'EVENT_TOGGLE_GYM_GUY')
    assert emu['wPewterCitySceneID'] == scene('SCENE_PEWTERCITY_NOOP')
    assert not emu.crashes
