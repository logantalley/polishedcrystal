"""Wave-4 engine fixups (pyboy): ghost Marowak, Town Map, warp panels, Safari
game, Cycling Road gates, HM field moves, obedience.

    python3 -m pytest -q tests/test_yellow_fixup_engine.py
"""

import pytest

from emu import ROOT, Emu, map_ids

PIKACHU = 25


def const_index(path, name, start='const_def'):
    n = 0
    for line in open(ROOT / path):
        s = line.split(';')[0].strip()
        if s.startswith(start):
            parts = s.split()
            n = int(parts[1], 0) if len(parts) > 1 and start == 'const_def' else 0
        elif s.startswith('const_skip'):
            n += 1
        elif s.startswith('const '):
            if s.split()[1] == name:
                return n
            n += 1
    raise KeyError(name)


def item(name):
    return const_index('constants/item_constants.asm', name)


def key_item(name):
    return const_index('constants/item_constants.asm', name)


@pytest.fixture(scope='module')
def emu():
    e = Emu()
    e.ids = map_ids()
    assert e.boot_to_overworld(e.ids['REDS_HOUSE_2F'])
    e.give_mon(PIKACHU, 80)
    e.party = e.snapshot()
    yield e
    e.close()


def flag_addr(e, flag):
    i = const_index('constants/event_flags.asm', flag)
    b, a = e.sym['wEventFlags']
    return b, a + i // 8, 1 << (i % 8)


def set_flag(e, flag, value=True):
    b, a, bit = flag_addr(e, flag)
    e.m[b, a] = (e.m[b, a] | bit) if value else (e.m[b, a] & ~bit & 0xff)


def flag(e, name):
    b, a, bit = flag_addr(e, name)
    return bool(e.m[b, a] & bit)


def give_key_items(e, *names):
    a = e.addr('wKeyItems')
    for i, n in enumerate(names):
        e.m[1, a + i] = key_item(n)
    e.m[1, a + len(names)] = 0


def give_balls(e, ball, qty):
    a = e.addr('wNumBalls')
    e.m[1, a], e.m[1, a + 1], e.m[1, a + 2], e.m[1, a + 3] = 1, item(ball), qty, 0xff


def enter(e, const, x, y, flags=(), clear=(), frames=240):
    e.restore(e.party)
    e.crashes.clear()
    for f in flags:
        set_flag(e, f)
    for f in clear:
        set_flag(e, f, False)
    g, n = e.ids[const]
    e.warp(g, n, x, y, frames)
    assert e.cur_map() == (g, n)


def mash(e, until, presses=60, button='a', after=30):
    for _ in range(presses):
        if until():
            return True
        e.press(button, after=after)
    return until()


def test_ghost_marowak_cannot_be_caught(emu):
    emu.restore(emu.party)
    give_key_items(emu, 'SILPHSCOPE2')
    give_balls(emu, 'POKE_BALL', 5)
    emu.party_scope = emu.snapshot()
    g, n = emu.ids['POKEMON_TOWER_6F']
    emu.warp(g, n, 11, 16)
    emu.walk('left', 1)
    assert mash(emu, lambda: emu['wBattleMode'] != 0), 'Marowak battle did not start'
    # the Silph Scope unveils it: a normal wild battle from here on
    assert mash(emu, lambda: emu['wBattleType'] == 0, button='b', after=40)
    for _ in range(4):
        emu.press('b', after=40)
    emu.wait(120)
    # Bag -> Balls pocket -> Poké Ball -> Use
    for k in ('down', 'a', 'right', 'right', 'a', 'a'):
        emu.press(k, after=40)
    emu.wait(120)
    for _ in range(6):
        emu.press('b', after=40)
    assert emu['wBattleMode'] == 1, 'the battle should go on'
    balls = emu.addr('wNumBalls')
    assert emu.m[1, balls + 2] == 5, 'the ball should not be thrown'
    assert emu['wPartyCount'] == 1
    assert not emu.crashes


def has_key_item(e, name):
    a, want = e.addr('wKeyItems'), key_item(name)
    for i in range(64):
        v = e.m[1, a + i]
        if v == want:
            return True
        if v == 0:
            return False
    return False


def test_town_map_from_the_bag(emu):
    enter(emu, 'PALLET_TOWN', 5, 6)
    give_key_items(emu, 'TOWN_MAP')
    shown = []
    b, a = emu.sym['_TownMap']
    emu.pb.hook_register(b, a, lambda _: shown.append(1), None)
    try:
        # Start -> Bag -> Key Items pocket (left of Items) -> Town Map -> Use
        for k in ('start', 'down', 'a', 'left', 'a', 'a'):
            emu.press(k, after=50)
        emu.wait(120)
    finally:
        emu.pb.hook_deregister(b, a)
    assert shown, 'the Town Map did not open'
    for k in ('b', 'b', 'b'):
        emu.press(k, after=60)
    assert emu.cur_map() == emu.ids['PALLET_TOWN']
    assert not emu.crashes


@pytest.mark.parametrize('const,x,y,step,dest', [
    ('SAFFRON_GYM', 1, 4, 'up', (15, 5)),          # warp 3 -> warp 23
    ('SILPH_CO_5F', 27, 4, 'up', ('SILPH_CO_7F', None)),
    ('SILPH_CO_5F', 9, 14, 'down', ('SILPH_CO_9F', (17, 15))),
    ('SILPH_CO_9F', 9, 4, 'up', ('SILPH_CO_3F', None)),
])
def test_warp_panels(emu, const, x, y, step, dest):
    enter(emu, const, x, y)
    emu.walk(step, 1)
    emu.wait(120)
    if isinstance(dest[0], str):
        assert emu.cur_map() == emu.ids[dest[0]]
        if dest[1]:
            assert emu.xy() == dest[1]
    else:
        assert emu.cur_map() == emu.ids[const]
        assert emu.xy() == dest
    assert not emu.crashes


def safari_enter(e):
    """Pay at the gate and walk in; returns with the player in the Safari Zone."""
    enter(e, 'SAFARI_ZONE_GATE', 4, 3)
    m = e.addr('wMoney')
    e.m[1, m], e.m[1, m + 1], e.m[1, m + 2] = 0, 0x27, 0x10  # ¥10000
    e.walk('up', 1)
    assert mash(e, lambda: e.cur_map() == e.ids['SAFARI_ZONE_CENTER'], presses=40, after=40), \
        'the gate script did not take the player into the Safari Zone'
    assert e['wSafariBallsRemaining'] == 30
    e.wait(60)


def back_at_gate(e):
    return e.cur_map() == e.ids['SAFARI_ZONE_GATE'] and not e['wScriptRunning'] and e.xy()[1] >= 3


def test_safari_step_limit_game_over(emu):
    safari_enter(emu)
    t = emu.addr('wSafariTimeRemaining')
    emu.m[1, t], emu.m[1, t + 1] = 3, 0
    emu.walk('up', 4)
    assert mash(emu, lambda: back_at_gate(emu), presses=30, after=40), 'not sent back to the gate'
    assert emu['wSafariBallsRemaining'] == 0
    assert not flag(emu, 'EVENT_IN_SAFARI_ZONE')
    assert not emu.crashes


def test_safari_last_ball_game_over(emu):
    safari_enter(emu)
    emu['wSafariBallsRemaining'] = 1
    emu.walk('up', 2)
    emu.walk('left', 3)  # into the grass
    for i in range(300):
        emu.walk('left' if i % 2 else 'right', 1)
        if emu['wBattleMode']:
            break
    assert emu['wBattleMode'] == 1, 'no wild battle in the Safari Zone grass'
    # throw the last Safari Ball; caught or not, the game is over afterwards
    assert mash(emu, lambda: emu.cur_map() == emu.ids['SAFARI_ZONE_GATE'], presses=80, after=40)
    assert mash(emu, lambda: back_at_gate(emu), presses=30, after=40)
    assert emu['wSafariBallsRemaining'] == 0
    assert not emu.crashes


@pytest.mark.parametrize('gate,x,y,step,route,bike', [
    ('ROUTE_16_GATE_1F', 1, 8, 'left', 'ROUTE_16', True),    # Cycling Road side
    ('ROUTE_16_GATE_1F', 1, 2, 'left', 'ROUTE_16', False),   # north path to Celadon
    ('ROUTE_16_GATE_1F', 6, 8, 'right', 'ROUTE_16', False),
    ('ROUTE_18_GATE_1F', 1, 4, 'left', 'ROUTE_18', True),
    ('ROUTE_18_GATE_1F', 6, 4, 'right', 'ROUTE_18', False),
])
def test_cycling_road_gates_force_the_bike(emu, gate, x, y, step, route, bike):
    enter(emu, gate, x, y)
    give_key_items(emu, 'BICYCLE')
    emu.walk(step, 2)
    emu.wait(60)
    assert emu.cur_map() == emu.ids[route]
    assert (emu['wPlayerState'] == 2) == bike  # PLAYER_BIKE
    assert not emu.crashes
