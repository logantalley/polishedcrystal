"""Yellow story events for area 4: Saffron / Silph Co., Routes 11-18,
Fuchsia and the Safari Zone (pyboy).

Run from the repo root after `make`:
    python3 -m pytest -q tests/test_yellow_story_area4.py
    YELLOW_SLOW=1 python3 -m pytest -q tests/test_yellow_story_area4.py   # with the slow ones

Each case restores one New Game boot (with a Pikachu in the party), sets the
flags it needs straight in WRAM, warps next to the event and drives it with
the joypad.
"""

import os

import pytest

from emu import ROOT, Emu, map_ids

# Long scripted battles: skipped unless YELLOW_SLOW=1 so the default run stays short.
slow = pytest.mark.skipif(not os.environ.get('YELLOW_SLOW'), reason='slow; set YELLOW_SLOW=1')

PIKACHU = 25
MEWTWO = 150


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


def move_id(name):
    n = 0
    for line in open(ROOT / 'constants/move_constants.asm'):
        s = line.split(';')[0].strip()
        if s.startswith('const_def'):
            n = 0
        elif s.startswith('const '):
            if s.split()[1] == name:
                return n
            n += 1
    raise KeyError(name)


@pytest.fixture(scope='module')
def emu():
    e = Emu()
    ids = map_ids()
    assert e.boot_to_overworld(ids['REDS_HOUSE_2F']), f'never reached REDS_HOUSE_2F; on {e.cur_map()}'
    e.ids = ids
    # a strong lead so scripted battles can be won by mashing A
    e.give_mon(MEWTWO, 100)
    e.give_mon(PIKACHU, 10)
    assert e['wPartyCount'] == 2
    # every move slot Psychic, so mashing A wins scripted battles quickly
    moves, pp = e.addr('wPartyMon1Moves'), e.addr('wPartyMon1PP')
    for i in range(4):
        e.m[1, moves + i] = move_id('PSYCHIC_M')
        e.m[1, pp + i] = 30
    e.party = e.snapshot()
    yield e
    e.close()


def _flag_addr(e, flag):
    i = event_index(flag)
    b, a = e.sym['wEventFlags']
    return b, a + i // 8, 1 << (i % 8)


def event_set(e, flag):
    b, a, bit = _flag_addr(e, flag)
    return bool(e.m[b, a] & bit)


def set_event(e, flag, value=True):
    b, a, bit = _flag_addr(e, flag)
    e.m[b, a] = (e.m[b, a] | bit) if value else (e.m[b, a] & ~bit & 0xff)


def enter(e, const, x, y, flags=(), frames=240):
    e.restore(e.party)
    e.crashes.clear()
    for f in flags:
        set_event(e, f)
    g, n = e.ids[const]
    e.warp(g, n, x, y, frames)
    assert e.cur_map() == (g, n)


def mash_until(e, cond, presses=200, button='a', after=20):
    for _ in range(presses):
        if cond():
            return True
        e.press(button, after=after)
    return cond()


def in_trainer_battle(e):
    return e['wBattleMode'] == 2


def win_battle(e, presses=400):
    """Mash A (Mewtwo's first move) until the battle is over."""
    assert mash_until(e, lambda: e['wBattleMode'] != 0, presses=60)
    return mash_until(e, lambda: e['wBattleMode'] == 0, presses=presses)


def test_route17_forces_bike(emu):
    enter(emu, 'ROUTE_17', 7, 10)
    assert emu['wPlayerState'] == 2, 'Cycling Road did not put the player on the bike'
    assert not emu.crashes


def test_snorlax_sleeps_without_flute(emu):
    enter(emu, 'ROUTE_12', 10, 63)
    emu.walk('up', 1)
    mash_until(emu, lambda: False, presses=6, after=30)
    assert emu['wBattleMode'] == 0
    assert not event_set(emu, 'EVENT_BEAT_ROUTE12_SNORLAX')
    assert not emu.crashes


@slow
def test_snorlax_wakes_with_flute(emu):
    enter(emu, 'ROUTE_12', 10, 63)
    emu.walk('up', 1)
    emu['wPokeFluteUsed'] = 1  # as if the Poké Flute had just been played at it
    assert mash_until(emu, lambda: emu['wBattleMode'] == 1, presses=20, after=30), 'no Snorlax battle'
    assert emu['wTempWildMonSpecies'] == 143 or emu['wEnemyMonSpecies'] == 143
    win_battle(emu)
    mash_until(emu, lambda: event_set(emu, 'EVENT_BEAT_ROUTE12_SNORLAX'), presses=20)
    assert event_set(emu, 'EVENT_BEAT_ROUTE12_SNORLAX')
    assert event_set(emu, 'EVENT_TOGGLE_ROUTE_12_SNORLAX')
    assert not emu.crashes


def test_silph_elevator(emu):
    enter(emu, 'SILPH_CO_1F', 20, 1)
    emu.walk('up', 1)
    emu.wait(120)
    assert emu.cur_map() == emu.ids['SILPH_CO_ELEVATOR']
    x, y = emu.xy()
    emu.walk('right', 3 - x)
    emu.walk('up', y - 1)
    emu.press('up')
    emu.press('a', after=60)
    emu.press('down', after=20)  # 1F -> 2F
    emu.press('a', after=20)
    mash_until(emu, lambda: not emu['wScriptRunning'], presses=10, button='b', after=60)
    emu.walk('left', 1)
    emu.walk('down', 3)
    emu.wait(120)
    assert emu.cur_map() == emu.ids['SILPH_CO_2F']
    assert not emu.crashes


def test_silph_card_key_door_locked(emu):
    # the locked door's lower half (y=13) is solid
    enter(emu, 'SILPH_CO_11F', 7, 12)
    emu.walk('down', 1)
    assert emu.xy() == (7, 12), 'walked through the locked card-key door'
    assert not emu.crashes


@slow
def test_silph_11f_jessie_james(emu):
    enter(emu, 'SILPH_CO_11F', 3, 2)
    emu.walk('down', 1)
    assert mash_until(emu, lambda: in_trainer_battle(emu), presses=40, after=30), 'Jessie & James never battled'
    win_battle(emu)
    assert mash_until(emu, lambda: event_set(emu, 'EVENT_BEAT_SILPH_CO_11F_JESSIE_JAMES'), presses=30, after=30)
    assert event_set(emu, 'EVENT_TOGGLE_SILPH_CO_11F_JESSIE')
    assert not emu.crashes


@slow
def test_silph_11f_giovanni_and_master_ball(emu):
    enter(emu, 'SILPH_CO_11F', 7, 11, flags=['EVENT_SILPH_CO_11_UNLOCKED_DOOR'])
    emu.walk('down', 1)
    assert mash_until(emu, lambda: in_trainer_battle(emu), presses=40, after=30), 'Giovanni never battled'
    win_battle(emu)
    assert mash_until(emu, lambda: event_set(emu, 'EVENT_BEAT_SILPH_CO_GIOVANNI'), presses=30, after=30)
    # Team Rocket leaves Saffron
    assert event_set(emu, 'EVENT_TOGGLE_SAFFRON_CITY_1')
    assert not event_set(emu, 'EVENT_TOGGLE_SAFFRON_CITY_8')
    assert event_set(emu, 'EVENT_TOGGLE_SILPH_CO_2F_2')
    assert not emu.crashes


def test_silph_president_master_ball(emu):
    enter(emu, 'SILPH_CO_11F', 7, 6, flags=['EVENT_BEAT_SILPH_CO_GIOVANNI'])
    emu.press('up', after=20)
    assert mash_until(emu, lambda: event_set(emu, 'EVENT_GOT_MASTER_BALL'), presses=30, after=30)
    mash_until(emu, lambda: not emu['wScriptRunning'], presses=20, button='b')
    assert not emu.crashes


def test_silph_lapras_gift(emu):
    enter(emu, 'SILPH_CO_7F', 1, 6, flags=['EVENT_BEAT_SILPH_CO_GIOVANNI'])
    emu.press('up', after=20)
    count = emu['wPartyCount']
    assert mash_until(emu, lambda: event_set(emu, 'EVENT_GOT_LAPRAS'), presses=40, after=30), 'no Lapras'
    mash_until(emu, lambda: not emu['wScriptRunning'], presses=30, button='b')
    assert emu['wPartyCount'] == count + 1
    assert not emu.crashes


@slow
def test_koga_badge(emu):
    enter(emu, 'FUCHSIA_GYM', 4, 11)
    emu.walk('up', 1)
    assert mash_until(emu, lambda: in_trainer_battle(emu), presses=40, after=30), 'Koga never battled'
    win_battle(emu)
    assert mash_until(emu, lambda: event_set(emu, 'EVENT_BEAT_KOGA'), presses=120, after=30)
    assert not emu.crashes


def test_safari_gate_welcome(emu):
    enter(emu, 'SAFARI_ZONE_GATE', 3, 3)
    emu.pb.button('up', 16)
    ran = False
    for _ in range(60):
        emu.wait(2)
        if emu['wScriptRunning']:
            ran = True
            break
    assert ran, 'Safari Zone gate welcome script did not run'
    mash_until(emu, lambda: not emu['wScriptRunning'], presses=30, button='b', after=30)
    assert not emu.crashes
