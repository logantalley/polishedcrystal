"""Area 2 story scripts (Mt. Moon - Cerulean - Vermilion - S.S. Anne), headless.

Each test warps next to the event it checks. Tests that fight a whole battle
are marked slow and only run with YELLOW_SLOW=1.
"""

import os

import pytest

from emu import Emu, map_ids
from test_yellow_maps import PIKACHU, enter, event_index, event_set

slow = pytest.mark.skipif(not os.environ.get('YELLOW_SLOW'), reason='slow; set YELLOW_SLOW=1')


@pytest.fixture(scope='module')
def emu():
    e = Emu()
    ids = map_ids()
    assert e.boot_to_overworld(ids['REDS_HOUSE_2F']), f'never reached REDS_HOUSE_2F; on {e.cur_map()}'
    e.ids = ids
    e.home = e.snapshot()
    e.give_mon(PIKACHU, 50)
    assert e['wPartyCount'] == 1
    e.party = e.snapshot()
    yield e
    e.close()


def set_event(e, flag, value=True):
    i = event_index(flag)
    b, a = e.sym['wEventFlags']
    v = e.m[b, a + i // 8]
    bit = 1 << (i % 8)
    e.m[b, a + i // 8] = (v | bit) if value else (v & ~bit)


def mash(e, button='a', n=12, after=40, until=None):
    for _ in range(n):
        e.press(button, hold=6, after=after)
        if until and until():
            return True
    return bool(until and until())


def battle_started(e):
    return lambda: e['wBattleMode'] == 2


def face(e, direction):
    e.press(direction, hold=2, after=12)


def test_misty_battle_starts(emu):
    enter(emu, 'CERULEAN_GYM', 4, 3, state=emu.party)
    face(emu, 'up')
    assert mash(emu, until=battle_started(emu)), 'Misty did not battle'
    assert not emu.crashes


def test_cerulean_rival_trigger(emu):
    enter(emu, 'CERULEAN_CITY', 20, 7, state=emu.party)
    emu.walk('up', 1)
    assert mash(emu, n=30, until=battle_started(emu)), 'rival did not battle on the north bridge'
    assert not emu.crashes


def test_route5_gate_guard_blocks(emu):
    enter(emu, 'ROUTE_5_GATE', 3, 2)
    emu.walk('down', 1)
    mash(emu, n=8)
    emu.wait(60)
    assert emu.xy()[1] == 2, f'thirsty guard let the player through: {emu.xy()}'
    assert not event_set(emu, 'EVENT_GAVE_SAFFRON_GUARDS_DRINK')
    assert not emu.crashes


def test_vermilion_ss_ticket_sailor_blocks(emu):
    enter(emu, 'VERMILION_CITY', 18, 29)
    emu.walk('down', 1)
    mash(emu, n=20)
    emu.wait(60)
    assert emu.xy()[1] == 29, f'sailor let the player on without a ticket: {emu.xy()}'
    assert not emu.crashes


def enter_gym(e, x, y):
    """Vermilion Gym with its trainers beaten, so none of them walks up."""
    e.restore(e.home)
    for i in range(3):
        set_event(e, f'EVENT_BEAT_VERMILION_GYM_TRAINER_{i}')
    enter(e, 'VERMILION_GYM', x, y, state=e.snapshot())


def check_can(e):
    """Read the can above once, then close the text with B (A would read it again)."""
    face(e, 'up')
    e.press('a', hold=6, after=40)
    mash(e, 'b', n=8)


def test_vermilion_gym_trash_cans(emu):
    enter_gym(emu, 1, 8)
    assert not event_set(emu, 'EVENT_1ST_LOCK_OPENED')
    emu['wVermilionGymTrashCan1'] = 0  # can at (1, 7)
    check_can(emu)
    assert event_set(emu, 'EVENT_1ST_LOCK_OPENED'), 'first switch not found'
    # the second switch is in one of the cans next to the first
    pair = {emu['wVermilionGymTrashCan1'], emu['wVermilionGymTrashCan2']}
    assert pair <= {1, 3, 0xff}, pair
    # Entering the gym restarts the locks, so walk over to the next can
    # instead: (1, 8) -> (3, 8)? cans are in the way; use can 1 at (1, 9)
    # from below, re-arming the switch state after the warp.
    can = 1 if 1 in pair else 3
    x, y = {1: (1, 10), 3: (3, 8)}[can]
    enter_gym(emu, x, y)
    set_event(emu, 'EVENT_1ST_LOCK_OPENED')
    emu['wVermilionGymTrashCan1'] = can
    emu['wVermilionGymTrashCan2'] = can
    check_can(emu)
    assert event_set(emu, 'EVENT_2ND_LOCK_OPENED'), 'second switch not found'
    assert not emu.crashes


def test_vermilion_gym_wrong_can_resets(emu):
    enter_gym(emu, 5, 8)
    set_event(emu, 'EVENT_1ST_LOCK_OPENED')
    emu['wVermilionGymTrashCan1'] = 0
    emu['wVermilionGymTrashCan2'] = 0
    check_can(emu)  # can (5, 7) = 6
    assert not event_set(emu, 'EVENT_1ST_LOCK_OPENED'), 'locks not reset'
    assert not event_set(emu, 'EVENT_2ND_LOCK_OPENED')
    assert not emu.crashes


def test_ss_anne_captain_gives_cut(emu):
    enter(emu, 'SS_ANNE_CAPTAINS_ROOM', 4, 3)
    face(emu, 'up')
    mash(emu, n=60, until=lambda: event_set(emu, 'EVENT_GOT_HM01'))
    assert event_set(emu, 'EVENT_GOT_HM01'), 'no HM01 from the Captain'
    assert event_set(emu, 'EVENT_RUBBED_CAPTAINS_BACK')
    assert not emu.crashes


def test_ss_anne_rival_trigger(emu):
    enter(emu, 'SS_ANNE_2F', 37, 9, state=emu.party)
    emu.walk('up', 1)
    assert mash(emu, n=30, until=battle_started(emu)), 'rival did not battle on the S.S. Anne'
    assert not emu.crashes


def test_mt_moon_super_nerd_trigger(emu):
    enter(emu, 'MT_MOON_B2F', 13, 9, state=emu.party)
    emu.walk('up', 1)
    assert mash(emu, n=30, until=battle_started(emu)), 'Super Nerd did not battle'
    assert not emu.crashes
