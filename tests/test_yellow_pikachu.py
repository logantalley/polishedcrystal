"""Yellow's Pikachu follower (docs/yellow/pikachu.md), checked headlessly with pyboy."""

import re

import pytest

from emu import ROOT, Emu, map_ids
from test_yellow_story_area1 import const_index, set_flag

PIKACHU = 25
RATTATA = 19
PIKACHU_FOLLOWER_MAPOBJ = 20
OBJECT_LENGTH = 0x22
PLAYER_BIKE = 2
ASLEEP = 1 << 4  # PIKAFOLLOW_ASLEEP_F


@pytest.fixture(scope='module')
def emu():
    e = Emu()
    ids = map_ids()
    assert e.boot_to_overworld(ids['REDS_HOUSE_2F'])
    e.ids = ids
    assert e.give_mon(PIKACHU, 10)
    set_flag(e, 'EVENT_PIKACHU_OUT_OF_BALL')
    # a Repel keeps Route 1's wild Pokémon (all below level 10) from
    # interrupting the walks; encounters depend on the RNG, which shifts
    # whenever the ROM changes
    e['wRepelEffect'] = 250
    e.party = e.snapshot()
    yield e
    e.close()


def enter(e, const, x, y):
    e.restore(e.party)
    e.crashes.clear()
    g, n = e.ids[const]
    e.warp(g, n, x, y)
    assert e.cur_map() == (g, n)


def player_xy(e):
    a = e.addr('wPlayerStruct')
    return e.m[1, a + 0x10], e.m[1, a + 0x11]


def follower(e):
    """(x, y, invisible) of the Pikachu follower's object struct, or None."""
    if not e['wPikachuFollowFlags'] & 1:
        return None
    b, a = e.sym['wMap20Object']
    sid = e.m[b, a]
    if sid >= 13:
        return None
    s = e.addr('wPlayerStruct') + sid * OBJECT_LENGTH
    return e.m[1, s + 0x10], e.m[1, s + 0x11], bool(e.m[1, s + 4] & 1)


def step(e, direction, n=1):
    for _ in range(n):
        e.walk(direction, 1)
        e.wait(20)


def test_slot_20_is_free_on_every_map():
    """The follower uses map object 20; no map may fill it."""
    for f in (ROOT / 'maps').glob('*.asm'):
        s = f.read_text()
        i = s.find('def_object_events')
        if i < 0:
            continue
        n = 0
        for line in s[i:].split('\n')[1:]:
            t = line.strip()
            if not t:
                break
            if t.startswith(';'):
                continue
            n += 1
        assert n < PIKACHU_FOLLOWER_MAPOBJ, f.name


def test_follower_walks_behind(emu):
    e = emu
    enter(e, 'ROUTE_1', 11, 10)
    px, py = player_xy(e)
    assert follower(e) == (px, py, True)  # hidden on the player's tile after a warp
    step(e, 'up', 2)
    px, py = player_xy(e)
    assert follower(e) == (px, py + 1, False)
    # walking back onto Pikachu swaps places
    step(e, 'down')
    assert player_xy(e) == (px, py + 1)
    assert follower(e) == (px, py, False)
    assert not e.crashes


def test_follower_crosses_map_connection(emu):
    e = emu
    enter(e, 'ROUTE_1', 11, 3)
    step(e, 'up', 4)
    assert e.cur_map() == e.ids['VIRIDIAN_CITY']
    px, py = player_xy(e)
    assert follower(e) == (px, py + 1, False)
    step(e, 'up')
    px, py = player_xy(e)
    assert follower(e) == (px, py + 1, False)
    assert not e.crashes


def test_follower_through_door(emu):
    e = emu
    enter(e, 'PALLET_TOWN', 5, 7)
    step(e, 'up', 2)
    assert e.cur_map() == e.ids['REDS_HOUSE_1F']
    assert follower(e) is not None
    step(e, 'up', 2)
    step(e, 'down', 3)
    assert e.cur_map() == e.ids['PALLET_TOWN']
    px, py = player_xy(e)
    assert follower(e) == (px, py - 1, False)  # stands in the doorway
    assert not e.crashes


def test_follower_needs_the_event(emu):
    e = emu
    e.restore(e.party)
    set_flag(e, 'EVENT_PIKACHU_OUT_OF_BALL', False)
    g, n = e.ids['ROUTE_1']
    e.warp(g, n, 11, 10)
    step(e, 'up')
    assert follower(e) is None


def test_follower_leaves_when_fainted_boxed_or_biking(emu):
    e = emu
    enter(e, 'ROUTE_1', 11, 10)
    step(e, 'up')
    assert follower(e) is not None
    hp = e.addr('wPartyMon1HP')
    saved = e.m[1, hp], e.m[1, hp + 1]
    e.m[1, hp] = e.m[1, hp + 1] = 0
    e.wait(5)
    assert follower(e) is None
    e.m[1, hp], e.m[1, hp + 1] = saved
    e.wait(5)
    assert follower(e) is not None
    # not in the party (boxed or traded)
    e['wPartyCount'] = 0
    e.wait(5)
    assert follower(e) is None
    e['wPartyCount'] = 1
    e.wait(5)
    assert follower(e) is not None
    # someone else's Pikachu does not follow
    e.m[1, e.addr('wPartyMon1ID')] ^= 0xff
    e.wait(5)
    assert follower(e) is None
    e.m[1, e.addr('wPartyMon1ID')] ^= 0xff
    e.wait(5)
    e['wPlayerState'] = PLAYER_BIKE
    e.wait(5)
    assert follower(e) is None
    assert not e.crashes


def test_talk_to_pikachu(emu):
    e = emu
    enter(e, 'ROUTE_1', 11, 10)
    step(e, 'up', 2)
    e.press('down', hold=2, after=20)  # turn to face Pikachu
    assert e['wPlayerDirection'] == 0
    for happiness, mood, emotion in ((255, 0x80, 'PIKAEMO_2_HEARTS'), (20, 0x80, 'PIKAEMO_SIDE_BLINK'),
                                     (120, 0x80, 'PIKAEMO_BLINK'), (255, 0xff, 'PIKAEMO_LOVE')):
        e.m[1, e.addr('wPartyMon1Happiness')] = happiness
        e['wPikachuMood'] = mood
        e.press('a', after=150)
        assert e['wScriptRunning'], 'talking should start the Pikachu script'
        assert e['wPikachuPortraitShown']
        assert e['wPikachuEmotion'] == const_index('constants/pikachu_constants.asm', emotion)
        for _ in range(6):
            e.press('a', after=40)
            if not e['wScriptRunning']:
                break
        assert not e['wScriptRunning']
    assert not e.crashes


def test_thunder_stone_refused(emu):
    e = emu
    enter(e, 'ROUTE_1', 11, 10)
    e['wCurItem'] = const_index('constants/item_constants.asm', 'THUNDERSTONE')
    e['wCurPartyMon'] = 0
    e['wPikachuMood'] = 0x80
    assert e.farcall('PikachuRefusesEvoStone', frames=60)
    for _ in range(3):
        e.press('a', after=30)
    assert e['wPikachuMood'] == 0x82  # refused (Yellow's mood after refusing)
    # someone else's Pikachu may evolve
    e['wPikachuMood'] = 0x80
    e.m[1, e.addr('wPartyMon1ID')] ^= 0xff
    assert e.farcall('PikachuRefusesEvoStone', frames=60)
    assert e['wPikachuMood'] == 0x80
    assert not e.crashes


def test_happiness_and_following_specials(emu):
    e = emu
    enter(e, 'ROUTE_1', 11, 10)
    step(e, 'up')
    e.m[1, e.addr('wPartyMon1Happiness')] = 150
    e.farcall('CheckPikachuHappiness', frames=0); e.wait(2)
    assert e['hScriptVar'] == 150
    e.farcall('CheckPikachuFollowing', frames=0); e.wait(2)
    assert e['hScriptVar'] == 1
    e['wPartyCount'] = 0
    e.farcall('CheckPikachuHappiness', frames=0); e.wait(2)
    assert e['hScriptVar'] == 0
    e.farcall('CheckPikachuFollowing', frames=0); e.wait(2)
    assert e['hScriptVar'] == 0


def test_pikachu_falls_asleep_and_wakes(emu):
    e = emu
    enter(e, 'ROUTE_1', 11, 10)
    step(e, 'up', 2)
    e.farcall('PikachuFallAsleep', frames=0)
    assert e['hScriptVar'] == 1
    e.wait(2)
    assert e['wPikachuFollowFlags'] & ASLEEP
    px, py = player_xy(e)
    step(e, 'up', 2)
    assert follower(e)[:2] == (px, py + 1)  # stays where it fell asleep
    # walk back down next to it, face it and talk: it wakes up
    step(e, 'down', 2)
    assert player_xy(e) == (px, py)
    e.press('a', after=150)
    assert e['wPikachuEmotion'] == const_index('constants/pikachu_constants.asm', 'PIKAEMO_WAKE_UP')
    for _ in range(6):
        e.press('a', after=40)
        if not e['wScriptRunning']:
            break
    e.wait(5)
    assert not e['wPikachuFollowFlags'] & ASLEEP
    px, py = player_xy(e)
    assert follower(e) == (px, py, True)  # back at the player's side
    assert not e.crashes


def test_surfing_pikachu_check(emu):
    """Summer Beach House: Yellow's 'Pikachu follows and knows Surf'."""
    e = emu
    enter(e, 'ROUTE_1', 11, 10)
    step(e, 'up')
    e.farcall('CheckPikachuSurfer', frames=0); e.wait(2)
    assert e['hScriptVar'] == 0
    e.m[1, e.addr('wPartyMon1Moves') + 3] = const_index('constants/move_constants.asm', 'SURF')
    e.farcall('CheckPikachuSurfer', frames=0); e.wait(2)
    assert e['hScriptVar'] == 1
