"""Area 3 story events (Route 9/10, Rock Tunnel, Lavender, Pokémon Tower, Routes 7/8,
Celadon, Game Corner, Rocket Hideout), checked headlessly with pyboy.

Each test warps next to its event with the flags it needs, instead of playing up to it.
"""

import pytest

from emu import ROOT, Emu, map_ids

PIKACHU = 25
DARKNESS_PALSET = 0b00011011


def const_index(path, name, start='const_def'):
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


def flag_index(flag):
    return const_index('constants/event_flags.asm', flag)


@pytest.fixture(scope='module')
def emu():
    e = Emu()
    ids = map_ids()
    assert e.boot_to_overworld(ids['REDS_HOUSE_2F'])
    e.ids = ids
    e.give_mon(PIKACHU, 50)
    assert e['wPartyCount'] == 1
    e.party = e.snapshot()
    yield e
    e.close()


def set_flag(e, flag, value=True):
    i = flag_index(flag)
    b, a = e.sym['wEventFlags']
    v = e.m[b, a + i // 8]
    e.m[b, a + i // 8] = (v | (1 << (i % 8))) if value else (v & ~(1 << (i % 8)))


def flag(e, name):
    i = flag_index(name)
    b, a = e.sym['wEventFlags']
    return bool(e.m[b, a + i // 8] >> (i % 8) & 1)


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


def mash(e, until, presses=40, button='a', after=30):
    for _ in range(presses):
        if until():
            return True
        e.press(button, after=after)
    return until()


def battle(e):
    return e['wBattleMode'] != 0


def test_rock_tunnel_is_dark(emu):
    enter(emu, 'ROCK_TUNNEL_1F', 15, 3)
    assert emu['wTimeOfDayPalset'] == DARKNESS_PALSET
    assert not emu.crashes


def test_tower_2f_rival_uses_wrivalstarter(emu):
    enter(emu, 'POKEMON_TOWER_2F', 16, 5)
    emu['wRivalStarter'] = 2  # Flareon
    emu.walk('left', 1)
    assert mash(emu, lambda: battle(emu)), 'rival battle did not start'
    assert emu['wBattleMode'] == 2
    assert emu['wOtherTrainerID'] == 3  # RIVAL2_TOWER_FLAREON
    assert not emu.crashes


def test_tower_6f_ghost_marowak(emu):
    enter(emu, 'POKEMON_TOWER_6F', 11, 16)
    emu.walk('left', 1)
    assert mash(emu, lambda: battle(emu)), 'Marowak battle did not start'
    ghost = const_index('constants/battle_constants.asm', 'BATTLETYPE_GHOST')
    assert emu['wBattleType'] == ghost
    assert not emu.crashes


def test_tower_5f_purified_zone_heals(emu):
    enter(emu, 'POKEMON_TOWER_5F', 10, 10)
    hp = emu.addr('wPartyMon1HP')
    emu.m[hp], emu.m[hp + 1] = 0, 1
    emu.walk('up', 1)
    emu.wait(120)
    mash(emu, lambda: not emu['wScriptRunning'], presses=10)
    assert (emu.m[hp] << 8 | emu.m[hp + 1]) > 1, 'party not healed'
    assert not emu.crashes


def test_tower_7f_jessie_james(emu):
    enter(emu, 'POKEMON_TOWER_7F', 10, 13)
    emu.walk('up', 1)
    assert mash(emu, lambda: battle(emu)), 'Jessie & James battle did not start'
    assert not emu.crashes


def test_mr_fuji_gives_poke_flute(emu):
    enter(emu, 'MR_FUJIS_HOUSE', 3, 2, flags=['EVENT_RESCUED_MR_FUJI'],
          clear=['EVENT_TOGGLE_MR_FUJIS_HOUSE_MR_FUJI'])
    emu.walk('up', 1)
    mash(emu, lambda: flag(emu, 'EVENT_GOT_POKE_FLUTE'))
    assert flag(emu, 'EVENT_GOT_POKE_FLUTE')
    assert not emu.crashes


def test_saffron_gate_guard_blocks_without_drink(emu):
    enter(emu, 'ROUTE_7_GATE', 2, 3)
    emu.walk('right', 2)
    mash(emu, lambda: False, presses=8)
    emu.wait(60)
    assert emu.xy()[0] == 2, f'player was not pushed back: {emu.xy()}'
    enter(emu, 'ROUTE_7_GATE', 2, 3, flags=['EVENT_GAVE_SAFFRON_GUARDS_DRINK'])
    emu.walk('right', 3)  # the first press only turns the player
    assert emu.xy()[0] == 4, f'player could not pass: {emu.xy()}'
    assert not emu.crashes


def test_celadon_gym_erika(emu):
    enter(emu, 'CELADON_GYM', 4, 5, flags=[f'EVENT_BEAT_CELADON_GYM_TRAINER_{i}' for i in range(7)])
    emu.walk('up', 1)
    assert mash(emu, lambda: battle(emu)), 'Erika battle did not start'
    assert not emu.crashes


def test_game_corner_poster_opens_hideout(emu):
    enter(emu, 'GAME_CORNER', 9, 5, flags=['EVENT_TOGGLE_GAME_CORNER_ROCKET'])
    emu.walk('up', 1)
    mash(emu, lambda: flag(emu, 'EVENT_FOUND_ROCKET_HIDEOUT'), presses=10)
    assert flag(emu, 'EVENT_FOUND_ROCKET_HIDEOUT')
    assert not emu.crashes


def test_rocket_hideout_spinner(emu):
    # Yellow's arrow at (4, 9) on B2F spins the player 2 tiles left
    enter(emu, 'ROCKET_HIDEOUT_B2F', 5, 9)
    emu.walk('left', 1)
    emu.wait(120)
    assert emu.xy() == (2, 9), emu.xy()
    assert not emu.crashes


def test_rocket_hideout_giovanni(emu):
    enter(emu, 'ROCKET_HIDEOUT_B4F', 25, 4)
    assert flag(emu, 'EVENT_ROCKET_HIDEOUT_B4F_SILPHSCOPE2'), 'Silph Scope ball should start hidden'
    emu.walk('up', 1)
    assert mash(emu, lambda: battle(emu)), 'Giovanni battle did not start'
    assert not emu.crashes
