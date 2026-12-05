"""Area 5 story scripts (Routes 19-23, Seafoam, Cinnabar, Mansion, Power Plant,
Victory Road, Indigo Plateau / Elite Four / Hall of Fame, Cerulean Cave,
Viridian Gym) in the live build (pyboy).

Each test starts from a saved boot, injects a party / flags, warps next to the
event and checks it. Long ones (full battles, Hall of Fame + credits) only run
with YELLOW_SLOW=1:

    YELLOW_SLOW=1 python3 -m pytest -q tests/test_yellow_story_area5.py
"""

import os

import pytest

from emu import Emu, map_ids
from test_yellow_maps import event_index

MEWTWO, PIKACHU = 150, 25
slow = pytest.mark.skipif(not os.environ.get('YELLOW_SLOW'), reason='slow; set YELLOW_SLOW=1')


@pytest.fixture(scope='module')
def emu():
    e = Emu()
    e.ids = map_ids()
    assert e.boot_to_overworld(e.ids['REDS_HOUSE_2F'])
    e.home = e.snapshot()
    for _ in range(3):
        e.give_mon(MEWTWO, 100)
    e.strong = e.snapshot()
    yield e
    e.close()


def flag_addr(e, flag):
    i = event_index(flag)
    b, a = e.sym['wEventFlags']
    return b, a + i // 8, 1 << (i % 8)


def ev(e, flag):
    b, a, m = flag_addr(e, flag)
    return bool(e.m[b, a] & m)


def setev(e, flag, on=True):
    b, a, m = flag_addr(e, flag)
    e.m[b, a] = (e.m[b, a] | m) if on else (e.m[b, a] & ~m)


def enter(e, const, x, y, state=None, frames=120, flags=()):
    e.restore(state or e.strong)
    e.crashes.clear()
    for f in flags:
        setev(e, f)
    g, n = e.ids[const]
    e.warp(g, n, x, y, frames)
    assert e.cur_map() == (g, n)


def mash_until(e, cond, n=200, after=20, button='a'):
    for _ in range(n):
        if cond():
            return True
        e.press(button, after=after)
    return cond()


def win_battle(e, limit=6000):
    for _ in range(limit):
        if not e['wBattleMode']:
            return True
        # keep the player's mon topped up (big-endian HP) so long fights end
        b, a = e.sym['wBattleMonHP']
        e.m[b, a], e.m[b, a + 1] = 1, 0x00
        b, a = e.sym['wBattleMonPP']
        for i in range(4):
            e.m[b, a + i] = max(e.m[b, a + i] & 0x3f, 10) | (e.m[b, a + i] & 0xc0)
        e.press('a', after=20)
    return False


# -- Indigo Plateau ----------------------------------------------------------

def test_lobby_resets_league(emu):
    enter(emu, 'INDIGO_PLATEAU', 9, 6,
          flags=('EVENT_BEAT_LORELEIS_ROOM_TRAINER_0', 'EVENT_LANCES_ROOM_LOCK_DOOR'))
    emu.walk('up', 2, lambda: emu.cur_map() == emu.ids['INDIGO_PLATEAU_LOBBY'])
    emu.wait(60)
    assert emu.cur_map() == emu.ids['INDIGO_PLATEAU_LOBBY']
    assert not ev(emu, 'EVENT_BEAT_LORELEIS_ROOM_TRAINER_0')
    assert not ev(emu, 'EVENT_LANCES_ROOM_LOCK_DOOR')
    assert not emu.crashes


def test_lorelei_walk_in_and_battle_start(emu):
    enter(emu, 'INDIGO_PLATEAU_LOBBY', 8, 1)
    emu.walk('up', 1)
    emu.wait(200)
    assert emu.cur_map() == emu.ids['LORELEIS_ROOM']
    assert emu.xy() == (4, 5), 'no six-step walk into the room'
    assert ev(emu, 'EVENT_AUTOWALKED_INTO_LORELEIS_ROOM')
    emu.walk('right', 1)
    emu.walk('up', 2)
    assert mash_until(emu, lambda: emu['wBattleMode'] == 2, 40, 30), 'Lorelei did not battle'
    emu.lorelei = emu.snapshot()
    assert not emu.crashes


@slow
def test_lorelei_win_opens_exit(emu):
    if not hasattr(emu, 'lorelei'):
        pytest.skip('needs test_lorelei_walk_in_and_battle_start')
    emu.restore(emu.lorelei)
    assert win_battle(emu)
    emu.wait(120)
    assert ev(emu, 'EVENT_BEAT_LORELEIS_ROOM_TRAINER_0')
    assert mash_until(emu, lambda: not emu['wScriptRunning'], 40, 30, 'b')
    emu.wait(30)
    emu.walk('left', 1)
    assert emu.walk('up', 6, lambda: emu.cur_map() == emu.ids['BRUNOS_ROOM']), emu.cur_map()
    assert not emu.crashes


def test_dont_run_away(emu):
    enter(emu, 'LORELEIS_ROOM', 4, 9, flags=('EVENT_AUTOWALKED_INTO_LORELEIS_ROOM',))
    emu.m[emu._bank('wLoreleisRoomSceneID'), emu.addr('wLoreleisRoomSceneID')] = 1
    emu.walk('down', 1)
    for _ in range(6):
        emu.press('a', after=30)
    emu.wait(60)
    assert emu.cur_map() == emu.ids['LORELEIS_ROOM']
    assert emu.xy()[1] == 9, emu.xy()


@slow
def test_champion_hall_of_fame_credits_continue(emu):
    emu.restore(emu.strong)
    emu['wRivalStarter'] = 2  # RIVAL_STARTER_FLAREON
    g, n = emu.ids['CHAMPIONS_ROOM']
    emu.warp(g, n, 3, 7, 60)
    assert mash_until(emu, lambda: emu['wBattleMode'] == 2, 200), 'no champion battle'
    assert emu['wOtherTrainerID'] == 2  # CHAMPION_FLAREON
    assert win_battle(emu)
    assert mash_until(emu, lambda: emu.cur_map() == emu.ids['HALL_OF_FAME'], 300)
    assert ev(emu, 'EVENT_BEAT_CHAMPION_RIVAL')
    assert mash_until(emu, lambda: emu['wSpawnAfterChampion'] == 1, 100), 'Hall of Fame did not run'
    assert ev(emu, 'EVENT_TOGGLE_CERULEAN_CAVE_GUY')
    assert not ev(emu, 'EVENT_BEAT_CHAMPION_RIVAL')
    # Hall of Fame, credits, reset, title, Continue -> Pallet Town (Yellow)
    assert mash_until(emu, lambda: emu.cur_map() == emu.ids['PALLET_TOWN'], 60 * 60 * 6 // 30, after=26)
    assert not emu.crashes


# -- Viridian Gym --------------------------------------------------------------

def test_viridian_gym_spinner(emu):
    enter(emu, 'VIRIDIAN_GYM', 19, 12, flags=tuple(f'EVENT_BEAT_VIRIDIAN_GYM_TRAINER_{i}' for i in range(8)))
    emu.walk('up', 1)
    emu.wait(200)
    assert emu.xy() == (19, 2), emu.xy()
    assert not emu.crashes


def test_giovanni_gym_battle(emu):
    enter(emu, 'VIRIDIAN_GYM', 2, 2, flags=tuple(f'EVENT_BEAT_VIRIDIAN_GYM_TRAINER_{i}' for i in range(8)))
    emu.walk('up', 1)
    assert mash_until(emu, lambda: emu['wBattleMode'] == 2, 40, 30), 'Giovanni did not battle'
    assert win_battle(emu)
    assert mash_until(emu, lambda: ev(emu, 'EVENT_GOT_TM27') and not emu['wScriptRunning'], 60, 30)
    assert ev(emu, 'EVENT_BEAT_VIRIDIAN_GYM_GIOVANNI')
    assert not ev(emu, 'EVENT_TOGGLE_ROUTE_22_RIVAL_2')
    assert not emu.crashes


# -- Route 23 ------------------------------------------------------------------

def test_route23_badge_check(emu):
    # no Cascade Badge: stepping onto the guard's row pushes the player back
    enter(emu, 'ROUTE_23', 6, 137)
    emu.walk('up', 1)
    mash_until(emu, lambda: not emu['wScriptRunning'] and emu.xy() == (6, 137), 30, 30)
    assert emu.xy() == (6, 137), emu.xy()
    assert not ev(emu, 'EVENT_PASSED_CASCADEBADGE_CHECK')
    # with it: passed
    enter(emu, 'ROUTE_23', 6, 137)
    emu['wKantoBadges'] = 0xff
    emu.walk('up', 1)
    mash_until(emu, lambda: ev(emu, 'EVENT_PASSED_CASCADEBADGE_CHECK') and not emu['wScriptRunning'], 30, 30)
    assert ev(emu, 'EVENT_PASSED_CASCADEBADGE_CHECK')
    emu.walk('up', 1)
    assert emu.xy()[1] < 136, emu.xy()
    assert not emu.crashes


# -- Victory Road --------------------------------------------------------------

OBJECT_LENGTH, OBJECT_MOVEMENT_TYPE, OBJECT_MAP_X, OBJECT_MAP_Y = 34, 3, 0x10, 0x11
OBJECT_TILE_COLLISION, COLL_HOLE = 0x0e, 0x60
SPRITEMOVEDATA_STRENGTH_BOULDER = 0x13


def boulders(e):
    base = e.addr('wPlayerStruct')
    b = e._bank('wPlayerStruct')
    return [(b, base + i * OBJECT_LENGTH) for i in range(13)
            if e.m[b, base + i * OBJECT_LENGTH] and
            e.m[b, base + i * OBJECT_LENGTH + OBJECT_MOVEMENT_TYPE] == SPRITEMOVEDATA_STRENGTH_BOULDER]


def put_boulder(e, x, y, coll=None):
    """Move the first loaded Strength boulder to (x, y) (as if pushed there;
    coll = the square's collision, e.g. 0x60 COLL_HOLE, for the stone table)."""
    b, a = boulders(e)[0]
    e.m[b, a + OBJECT_MAP_X] = x + 4
    e.m[b, a + OBJECT_MAP_Y] = y + 4
    if coll is not None:
        e.m[b, a + OBJECT_TILE_COLLISION] = coll


def test_victory_road_1f_boulder_switch(emu):
    enter(emu, 'VICTORY_ROAD_1F', 8, 17)
    assert not ev(emu, 'EVENT_VICTORY_ROAD_1_BOULDER_ON_SWITCH')
    put_boulder(emu, 17, 13)
    emu.wait(60)
    assert ev(emu, 'EVENT_VICTORY_ROAD_1_BOULDER_ON_SWITCH')
    assert not emu.crashes


# -- Seafoam Islands -----------------------------------------------------------

def test_seafoam_boulder_falls_through_hole(emu):
    enter(emu, 'SEAFOAM_ISLANDS_1F', 15, 8)
    put_boulder(emu, 17, 6, COLL_HOLE)
    emu.wait(240)
    assert ev(emu, 'EVENT_SEAFOAM1_BOULDER1_DOWN_HOLE')
    assert ev(emu, 'EVENT_TOGGLE_SEAFOAM_ISLANDS_1F_BOULDER_1')
    assert not ev(emu, 'EVENT_TOGGLE_SEAFOAM_ISLANDS_B1F_BOULDER_1')
    assert not emu.crashes


def test_seafoam_player_falls_through_hole(emu):
    enter(emu, 'SEAFOAM_ISLANDS_1F', 17, 5)
    emu.walk('down', 1)
    emu.wait(240)
    assert emu.cur_map() == emu.ids['SEAFOAM_ISLANDS_B1F'], emu.cur_map()
    assert emu.xy() == (18, 7), emu.xy()
    assert not emu.crashes


def test_seafoam_b3f_current_sweeps_to_b4f(emu):
    # landing from B2F's hole with the current still flowing
    enter(emu, 'SEAFOAM_ISLANDS_B3F', 18, 7, frames=30)
    emu.wait(600)
    assert emu.cur_map() == emu.ids['SEAFOAM_ISLANDS_B4F'], emu.cur_map()
    assert emu.xy() == (20, 15), emu.xy()
    assert not emu.crashes


def test_seafoam_b3f_no_current_when_blocked(emu):
    enter(emu, 'SEAFOAM_ISLANDS_B3F', 18, 7, frames=300,
          flags=('EVENT_SEAFOAM3_BOULDER1_DOWN_HOLE', 'EVENT_SEAFOAM3_BOULDER2_DOWN_HOLE'))
    assert emu.cur_map() == emu.ids['SEAFOAM_ISLANDS_B3F']
    assert emu.xy() == (18, 7)
    assert emu['wPlayerState'] == 4  # PLAYER_SURF


# -- Cinnabar Gym ----------------------------------------------------------------

def block(e, bx, by):
    w = e['wMapWidth'] + 6
    return e.m[0, e.addr('wOverworldMapBlocks') + (by + 3) * w + bx + 3]


def test_cinnabar_gym_quiz_correct_opens_gate(emu):
    enter(emu, 'CINNABAR_GYM', 15, 8)
    assert block(emu, 9, 3) == 0x54, 'gate 1 not locked on entry'
    emu.walk('up', 1)
    # intro, question, YES (the default), correct
    assert mash_until(emu, lambda: ev(emu, 'EVENT_CINNABAR_GYM_GATE1_UNLOCKED'), 80, 30)
    mash_until(emu, lambda: not emu['wScriptRunning'], 20, 30, 'b')
    assert ev(emu, 'EVENT_CINNABAR_GYM_GATE1_UNLOCKED')
    assert block(emu, 9, 3) == 0x0e
    assert not emu['wBattleMode']
    assert not emu.crashes


def test_cinnabar_gym_quiz_wrong_starts_battle(emu):
    # question 2's answer is NO; YES (the default) is wrong
    enter(emu, 'CINNABAR_GYM', 10, 2)
    emu.walk('up', 1)
    assert mash_until(emu, lambda: emu['wBattleMode'] == 2, 40, 40), 'no battle after a wrong answer'
    assert win_battle(emu)
    mash_until(emu, lambda: not emu['wScriptRunning'], 40, 30, 'b')
    assert ev(emu, 'EVENT_BEAT_CINNABAR_GYM_TRAINER_2')
    assert ev(emu, 'EVENT_CINNABAR_GYM_GATE2_UNLOCKED')
    assert block(emu, 6, 3) == 0x0e
    assert not emu.crashes


def test_blaine_battle_badge_tm(emu):
    enter(emu, 'CINNABAR_GYM', 3, 4)
    emu.walk('up', 1)
    assert mash_until(emu, lambda: emu['wBattleMode'] == 2, 40, 30), 'Blaine did not battle'
    assert win_battle(emu)
    assert mash_until(emu, lambda: ev(emu, 'EVENT_GOT_TM38') and not emu['wScriptRunning'], 60, 30)
    assert ev(emu, 'EVENT_BEAT_BLAINE')
    assert ev(emu, 'EVENT_BEAT_CINNABAR_GYM_TRAINER_6')
    assert not emu.crashes


# -- Cinnabar Lab ----------------------------------------------------------------

def talk_to(e, direction, tries=20):
    # face an NPC (that may wander) and press A until a script runs
    for _ in range(tries):
        e.press(direction, hold=2, after=4)
        e.press('a', after=20)
        if e['wScriptRunning']:
            return True
    return False


def test_fossil_revived_after_walk(emu):
    # the scientist wanders left/right around (5, 2): stand below his start
    # and retry with different delays until he is in front of the player
    # (he walks one tile either way, so try below each of his three spots;
    # where he is at a given frame depends on the RNG state at boot)
    for x in (5, 4, 6):
        for delay in range(20):
            enter(emu, 'CINNABAR_LAB_FOSSIL_ROOM', x, 3,
                  flags=('EVENT_GAVE_FOSSIL_TO_LAB', 'EVENT_LAB_REVIVING_DOME_FOSSIL'))
            emu.wait(delay * 13)
            emu.press('up', hold=2, after=12)
            for _ in range(3):
                emu.press('a', after=30)
                if emu['wScriptRunning']:
                    break
            if emu['wScriptRunning'] and emu.xy() == (x, 3):
                break
        if emu['wScriptRunning'] and emu.xy() == (x, 3):
            break
    n = emu['wPartyCount']
    assert emu['wScriptRunning'], 'could not talk to the scientist'
    assert mash_until(emu, lambda: emu['wPartyCount'] == n + 1, 80, 30, 'b'), 'no Kabuto'
    mash_until(emu, lambda: not emu['wScriptRunning'], 60, 30, 'b')
    assert not ev(emu, 'EVENT_GAVE_FOSSIL_TO_LAB')
    assert not ev(emu, 'EVENT_LAB_REVIVING_DOME_FOSSIL')
    assert not emu.crashes


def test_lab_trade_dialog(emu):
    enter(emu, 'CINNABAR_LAB_TRADE_ROOM', 1, 5)
    assert talk_to(emu, 'up')
    mash_until(emu, lambda: not emu['wScriptRunning'], 60, 30, 'b')
    assert not emu.crashes


# -- Pokémon Mansion -------------------------------------------------------------

def test_mansion_switch_toggles_gates(emu):
    enter(emu, 'POKEMON_MANSION_1F', 2, 6)
    assert block(emu, 12, 6) == 0x0e and block(emu, 8, 3) == 0x2d
    emu.walk('up', 1)
    assert mash_until(emu, lambda: ev(emu, 'EVENT_MANSION_SWITCH_ON'), 30, 30)  # YES
    mash_until(emu, lambda: not emu['wScriptRunning'], 30, 30, 'b')
    assert block(emu, 12, 6) == 0x2d and block(emu, 8, 3) == 0x0e
    # leaving the Mansion for Cinnabar Island turns it off again
    enter(emu, 'CINNABAR_ISLAND', 6, 4, state=emu.snapshot())
    assert not ev(emu, 'EVENT_MANSION_SWITCH_ON')
    assert not emu.crashes


def test_mansion_3f_hole(emu):
    enter(emu, 'POKEMON_MANSION_3F', 16, 13)
    emu.walk('down', 1)
    emu.wait(240)
    assert emu.cur_map() == emu.ids['POKEMON_MANSION_1F'], emu.cur_map()
    assert emu.xy() == (16, 14), emu.xy()
    assert not emu.crashes


# -- Legendary statics -------------------------------------------------------------

@pytest.mark.parametrize('const,x,y,species', [
    ('POWER_PLANT', 4, 10, 145),         # Zapdos
    ('CERULEAN_CAVE_B1F', 27, 14, 150),  # Mewtwo
    ('VICTORY_ROAD_2F', 11, 6, 146),     # Moltres
    ('SEAFOAM_ISLANDS_B4F', 6, 2, 144),  # Articuno
])
def test_legendary_static_battle(emu, const, x, y, species):
    enter(emu, const, x, y)
    emu.press('up', hold=2, after=10)
    assert mash_until(emu, lambda: emu['wBattleMode'] == 1, 30, 30), 'no wild battle'
    assert emu['wEnemyMonSpecies'] == species
    assert not emu.crashes
