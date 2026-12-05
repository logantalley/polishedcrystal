"""End-to-end smoke run through Yellow's story milestones (pyboy, slow).

    YELLOW_SLOW=1 python3 -m pytest -q tests/test_yellow_progression.py

One emulator plays the whole story in order. Each test starts from the state
the previous milestone left behind (no story flags are injected), warps next
to the following milestone's trigger and checks that it fires, so a flag that
one area sets and another checks has to line up across areas. Only things
that are not story hand-offs are injected: the player's position (warps
instead of walking), a strong Pikachu, optional trainers along the way, and
puzzles that the area tests already cover (marked "inject" below).
"""

import os

import pytest

from emu import ROOT, Emu, map_ids

pytestmark = pytest.mark.skipif(not os.environ.get('YELLOW_SLOW'), reason='slow; set YELLOW_SLOW=1')

PIKACHU = 25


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


class Run:
    def __init__(self):
        self.e = Emu()
        self.e.ids = map_ids()
        self.states = {}

    # -- state hand-off between tests ----------------------------------------
    def start(self, prev):
        if prev not in self.states:
            pytest.skip(f'needs milestone {prev!r}')
        self.e.restore(self.states[prev])
        self.e.crashes.clear()
        return self.e

    def done(self, name):
        assert not self.e.crashes, self.e.crashes
        self.states[name] = self.e.snapshot()


@pytest.fixture(scope='module')
def run():
    r = Run()
    e = r.e
    assert e.boot_to_overworld(e.ids['REDS_HOUSE_2F'])
    r.states['boot'] = e.snapshot()
    yield r
    e.close()


# -- helpers -------------------------------------------------------------------

def _flag_addr(e, name):
    i = const_index('constants/event_flags.asm', name)
    b, a = e.sym['wEventFlags']
    return b, a + i // 8, 1 << (i % 8)


def flag(e, name):
    b, a, bit = _flag_addr(e, name)
    return bool(e.m[b, a] & bit)


def inject(e, *names):
    """Set flags that aren't story hand-offs (beaten optional trainers, puzzles)."""
    for name in names:
        b, a, bit = _flag_addr(e, name)
        e.m[b, a] |= bit


def badge(e, n):
    return bool(e['wKantoBadges'] >> n & 1)


def warp(e, const, x, y, frames=120):
    # a Repel (the level-100 starter outlevels everything) keeps random
    # wild encounters out of the scripted walks
    e['wRepelEffect'] = 255
    g, n = e.ids[const]
    e.warp(g, n, x, y, frames)
    assert e.cur_map() == (g, n)


def mash_until(e, cond, n=200, after=20, button='a'):
    for _ in range(n):
        if cond():
            return True
        if e['wBattleMode']:
            keep_alive(e)
        e.press(button, after=after)
    return cond()


HEALING_MOVES = {const_index('constants/move_constants.asm', m) for m in ('RECOVER', 'ROOST', 'REST')}
TACKLE = const_index('constants/move_constants.asm', 'TACKLE')


def keep_alive(e):
    """Keep the battling Pokémon topped up so long fights end."""
    b, a = e.sym['wBattleMonHP']
    e.m[b, a], e.m[b, a + 1] = 3, 0xe7
    # Psychic is resisted by Psychic types, so a healer like Sabrina's
    # Alakazam (Recover) can outlast it for thousands of turns, depending on
    # the RNG state the boot left behind: take its healing moves away
    b, a = e.sym['wEnemyMonMoves']
    for i in range(4):
        if e.m[b, a + i] in HEALING_MOVES:
            e.m[b, a + i] = TACKLE
    b, a = e.sym['wBattleMonPP']
    for i in range(4):
        e.m[b, a + i] = max(e.m[b, a + i] & 0x3f, 10) | (e.m[b, a + i] & 0xc0)


def idle(e):
    return not e['wScriptRunning'] and not e['wBattleMode']


def play_until(e, cond, n=600):
    """Mash A through scripts and battles until cond() holds and all is idle."""
    return mash_until(e, lambda: cond() and idle(e), n=n, after=20)


def face(e, direction):
    e.press(direction, hold=2, after=12)


def talk(e, direction, tries=10):
    for _ in range(tries):
        face(e, direction)
        e.press('a', after=20)
        if e['wScriptRunning']:
            return True
    return False


def boost_starter(e):
    """Make the starter Pikachu strong enough to win every scripted battle by
    mashing A (Psychic in every slot). It stays the player's own Pikachu."""
    assert e['wPartyMon1Species'] == PIKACHU
    e['wPartyMon1Level'] = 100
    exp = e.addr('wPartyMon1Exp')
    e.m[1, exp], e.m[1, exp + 1], e.m[1, exp + 2] = 0x0f, 0x42, 0x40
    for label in ('wPartyMon1HP', 'wPartyMon1MaxHP', 'wPartyMon1Stats', 'wPartyMon1Stats + 2',
                  'wPartyMon1Speed', 'wPartyMon1SpAtk', 'wPartyMon1SpDef'):
        name, _, off = label.partition(' + ')
        a = e.addr(name) + int(off or 0)
        e.m[1, a], e.m[1, a + 1] = 0x03, 0xe7
    psychic = const_index('constants/move_constants.asm', 'PSYCHIC_M')
    moves, pp = e.addr('wPartyMon1Moves'), e.addr('wPartyMon1PP')
    for i in range(4):
        e.m[1, moves + i] = psychic
        e.m[1, pp + i] = 30


# -- milestones ----------------------------------------------------------------

def test_01_oak_and_the_starter(run):
    e = run.start('boot')
    warp(e, 'PALLET_TOWN', 10, 1)
    e.walk('up', 1)
    # Oak catches Pikachu and leads the player into the lab
    assert mash_until(e, lambda: flag(e, 'EVENT_OAK_ASKED_TO_CHOOSE_MON') and idle(e), 400), 'Oak never led the way'
    assert e.cur_map() == e.ids['OAKS_LAB'] and e.xy() == (5, 3)
    # going for the last ball makes Blue snatch it; Oak gives the player Pikachu
    e.walk('down', 1)
    e.walk('right', 2)
    assert talk(e, 'up'), 'no ball on the table'
    assert play_until(e, lambda: flag(e, 'EVENT_GOT_STARTER'), 200), 'no starter Pikachu'
    assert e['wPartyCount'] == 1 and e['wPartyMon1Species'] == PIKACHU
    assert e['wOaksLabSceneID'] == scene('SCENE_OAKSLAB_RIVAL_CHALLENGE')
    # Blue challenges the player on the way out (the battle can be lost)
    e.walk('down', 3)
    assert play_until(e, lambda: flag(e, 'EVENT_BATTLED_RIVAL_IN_OAKS_LAB'), 400)
    assert e['wRivalStarter'] in (2, 3)  # Flareon (won) / Vaporeon (lost)
    # after the battle Pikachu leaves its ball and follows the player
    assert flag(e, 'EVENT_PIKACHU_OUT_OF_BALL'), 'Pikachu stayed in its ball'
    assert e['wPikachuFollowFlags'] & 1, 'no Pikachu follower'
    boost_starter(e)
    run.done('starter')


def test_02_oaks_parcel(run):
    e = run.start('starter')
    warp(e, 'VIRIDIAN_CITY', 29, 20)
    e.walk('up', 1)  # into the mart
    assert mash_until(e, lambda: flag(e, 'EVENT_GOT_OAKS_PARCEL') and idle(e), 100), \
        'Viridian Mart clerk did not hand over the parcel'
    run.done('parcel')


def test_03_pokedex(run):
    e = run.start('parcel')
    warp(e, 'OAKS_LAB', 5, 3)
    assert talk(e, 'up'), 'Oak is not at his desk'
    assert play_until(e, lambda: flag(e, 'EVENT_GOT_POKEDEX'), 200)
    assert flag(e, 'EVENT_OAK_GOT_PARCEL')
    # Daisy hands over the Town Map once the player has the Pokédex
    warp(e, 'BLUES_HOUSE', 2, 4)
    assert talk(e, 'up')
    assert play_until(e, lambda: flag(e, 'EVENT_GOT_TOWN_MAP'), 60)
    run.done('pokedex')


def test_04_brock(run):
    e = run.start('pokedex')
    inject(e, 'EVENT_BEAT_PEWTER_GYM_TRAINER_0')
    warp(e, 'PEWTER_GYM', 4, 12)
    e.walk('up', 12)
    assert e.xy() == (4, 2)
    assert talk(e, 'up')
    assert play_until(e, lambda: flag(e, 'EVENT_BEAT_BROCK'), 2500)
    assert badge(e, 0), 'no Boulder Badge'
    # the gym kid no longer blocks Pewter's east exit
    warp(e, 'PEWTER_CITY', 36, 18)
    e.walk('up', 1)
    e.wait(30)
    assert e.xy() == (36, 17) and not e['wScriptRunning']
    run.done('brock')


def test_05_cerulean_rival_and_misty(run):
    e = run.start('brock')
    warp(e, 'CERULEAN_CITY', 20, 7)
    e.walk('up', 1)
    assert mash_until(e, lambda: e['wBattleMode'] == 2, 120, 30), 'no rival on the north bridge'
    assert play_until(e, lambda: True, 2500)
    inject(e, 'EVENT_BEAT_CERULEAN_GYM_TRAINER_0', 'EVENT_BEAT_CERULEAN_GYM_TRAINER_1')
    warp(e, 'CERULEAN_GYM', 4, 3)
    assert talk(e, 'up')
    assert play_until(e, lambda: flag(e, 'EVENT_BEAT_MISTY'), 2500)
    assert badge(e, 1), 'no Cascade Badge'
    run.done('misty')


def test_06_bill_and_the_ss_ticket(run):
    e = run.start('misty')
    warp(e, 'BILLS_HOUSE', 5, 5)
    assert talk(e, 'right'), "Bill (as a Pokémon) isn't there"
    assert play_until(e, lambda: flag(e, 'EVENT_BILL_SAID_USE_CELL_SEPARATOR'), 60)
    warp(e, 'BILLS_HOUSE', 1, 5)
    assert talk(e, 'up')
    assert play_until(e, lambda: flag(e, 'EVENT_GOT_SS_TICKET'), 200)
    run.done('ss_ticket')


def test_07_ss_anne_and_cut(run):
    e = run.start('ss_ticket')
    # the sailor lets the player onto the dock with the ticket
    warp(e, 'VERMILION_CITY', 18, 29)
    e.walk('down', 2)
    assert mash_until(e, lambda: idle(e) and (e.cur_map() != e.ids['VERMILION_CITY'] or e.xy()[1] > 29), 60, 30), \
        f'S.S. Anne sailor turned the player away: {e.cur_map()} {e.xy()}'
    warp(e, 'SS_ANNE_2F', 37, 9)
    e.walk('up', 1)
    assert mash_until(e, lambda: e['wBattleMode'] == 2, 120, 30), 'no rival on the S.S. Anne'
    assert play_until(e, lambda: True, 2500)
    warp(e, 'SS_ANNE_CAPTAINS_ROOM', 4, 3)
    assert talk(e, 'up')
    assert play_until(e, lambda: flag(e, 'EVENT_GOT_HM01'), 200)
    run.done('cut')


def test_08_lt_surge(run):
    e = run.start('cut')
    # inject: the trash-can locks (tests/test_yellow_story_area2.py) and the trainers
    inject(e, 'EVENT_1ST_LOCK_OPENED', 'EVENT_2ND_LOCK_OPENED',
           *(f'EVENT_BEAT_VERMILION_GYM_TRAINER_{i}' for i in range(3)))
    warp(e, 'VERMILION_GYM', 5, 2)
    assert talk(e, 'up')
    assert play_until(e, lambda: flag(e, 'EVENT_BEAT_LT_SURGE'), 2500)
    assert badge(e, 2), 'no Thunder Badge'
    run.done('surge')


def test_09_erika(run):
    e = run.start('surge')
    inject(e, *(f'EVENT_BEAT_CELADON_GYM_TRAINER_{i}' for i in range(7)))
    warp(e, 'CELADON_GYM', 4, 5)
    e.walk('up', 1)
    assert mash_until(e, lambda: e['wBattleMode'] == 2, 120, 30), 'Erika did not battle'
    assert play_until(e, lambda: flag(e, 'EVENT_BEAT_ERIKA'), 2500)
    assert badge(e, 3), 'no Rainbow Badge'
    run.done('erika')


def test_10_rocket_hideout_silph_scope(run):
    e = run.start('erika')
    warp(e, 'GAME_CORNER', 9, 5)
    inject(e, 'EVENT_TOGGLE_GAME_CORNER_ROCKET')  # inject: the poster guard's battle
    warp(e, 'GAME_CORNER', 9, 5)
    e.walk('up', 1)
    assert mash_until(e, lambda: flag(e, 'EVENT_FOUND_ROCKET_HIDEOUT'), 20)
    warp(e, 'ROCKET_HIDEOUT_B4F', 25, 4)
    e.walk('up', 1)
    assert mash_until(e, lambda: e['wBattleMode'] == 2, 120, 30), 'Giovanni did not battle'
    assert play_until(e, lambda: flag(e, 'EVENT_BEAT_ROCKET_HIDEOUT_GIOVANNI'), 2500)
    # the Silph Scope drops where Giovanni stood
    warp(e, 'ROCKET_HIDEOUT_B4F', 25, 3)
    assert talk(e, 'up')
    assert play_until(e, lambda: not flag(e, 'EVENT_ROCKET_HIDEOUT_B4F_SILPHSCOPE2') or True, 30)
    keys = e.addr('wKeyItems')
    scope = const_index('constants/item_constants.asm', 'SILPHSCOPE2')
    assert scope in [e.m[1, keys + i] for i in range(32)], 'no Silph Scope'
    run.done('silph_scope')


def test_11_pokemon_tower_and_poke_flute(run):
    e = run.start('silph_scope')
    warp(e, 'POKEMON_TOWER_6F', 11, 16)
    e.walk('left', 1)
    assert mash_until(e, lambda: e['wBattleMode'] == 1, 120, 30), 'no ghost Marowak'
    assert play_until(e, lambda: flag(e, 'EVENT_BEAT_GHOST_MAROWAK'), 2500)
    assert e['wPartyCount'] == 1, 'the ghost Marowak joined the party'
    warp(e, 'POKEMON_TOWER_7F', 10, 13)
    e.walk('up', 1)
    assert mash_until(e, lambda: e['wBattleMode'] == 2, 120, 30), 'Jessie & James did not battle'
    assert play_until(e, lambda: flag(e, 'EVENT_BEAT_POKEMONTOWER_7_JESSIE_JAMES'), 2500)
    # with Team Rocket gone, Mr. Fuji thanks the player and takes them home
    if e.xy()[0] != 10:
        e.walk('left', 1)
    e.walk('up', e.xy()[1] - 4)
    assert e.xy() == (10, 4), e.xy()
    assert talk(e, 'up'), 'Mr. Fuji is not on 7F'
    assert play_until(e, lambda: flag(e, 'EVENT_RESCUED_MR_FUJI'), 200)
    assert e.cur_map() == e.ids['MR_FUJIS_HOUSE']
    warp(e, 'MR_FUJIS_HOUSE', 3, 2)
    e.walk('up', 1)
    assert play_until(e, lambda: flag(e, 'EVENT_GOT_POKE_FLUTE'), 200), 'Mr. Fuji has no Poké Flute'
    run.done('poke_flute')


def test_12_snorlax(run):
    e = run.start('poke_flute')
    warp(e, 'ROUTE_12', 10, 63)
    e.walk('up', 1)
    e['wPokeFluteUsed'] = 1  # as if the Poké Flute were played at it (see the fixup-engine test)
    assert mash_until(e, lambda: e['wBattleMode'] == 1, 30, 30), 'Snorlax did not wake'
    assert play_until(e, lambda: flag(e, 'EVENT_BEAT_ROUTE12_SNORLAX'), 2500)
    run.done('snorlax')


def test_13_silph_co_and_sabrina(run):
    e = run.start('snorlax')
    # inject: the drink for the Saffron guards and the card-key door on 11F
    inject(e, 'EVENT_GAVE_SAFFRON_GUARDS_DRINK', 'EVENT_SILPH_CO_11_UNLOCKED_DOOR')
    warp(e, 'SILPH_CO_11F', 7, 11)
    e.walk('down', 1)
    assert mash_until(e, lambda: e['wBattleMode'] == 2, 120, 30), 'Giovanni did not battle in Silph Co.'
    assert play_until(e, lambda: flag(e, 'EVENT_BEAT_SILPH_CO_GIOVANNI'), 2500)
    warp(e, 'SILPH_CO_11F', 7, 6)
    assert talk(e, 'up')
    assert play_until(e, lambda: flag(e, 'EVENT_GOT_MASTER_BALL'), 100)
    inject(e, *(f'EVENT_BEAT_SAFFRON_GYM_TRAINER_{i}' for i in range(7)))
    warp(e, 'SAFFRON_GYM', 9, 9)
    assert talk(e, 'up')
    assert play_until(e, lambda: flag(e, 'EVENT_BEAT_SABRINA'), 2500)
    assert badge(e, 5), 'no Marsh Badge'
    run.done('sabrina')


def test_14_koga(run):
    e = run.start('sabrina')
    inject(e, *(f'EVENT_BEAT_FUCHSIA_GYM_TRAINER_{i}' for i in range(6)))
    warp(e, 'FUCHSIA_GYM', 4, 11)
    e.walk('up', 1)
    assert mash_until(e, lambda: e['wBattleMode'] == 2, 120, 30), 'Koga did not battle'
    assert play_until(e, lambda: flag(e, 'EVENT_BEAT_KOGA'), 2500)
    assert badge(e, 4), 'no Soul Badge'
    run.done('koga')


def test_15_secret_key_and_blaine(run):
    e = run.start('koga')
    warp(e, 'POKEMON_MANSION_B1F', 5, 14)
    assert talk(e, 'up')
    assert play_until(e, lambda: flag(e, 'EVENT_POKEMON_MANSION_B1F_SECRET_KEY'), 30)
    # the gym door opens with the Secret Key
    warp(e, 'CINNABAR_ISLAND', 18, 5)
    e.walk('up', 2)
    e.wait(120)
    assert e.cur_map() == e.ids['CINNABAR_GYM'], 'Cinnabar Gym stayed locked with the Secret Key'
    inject(e, *(f'EVENT_BEAT_CINNABAR_GYM_TRAINER_{i}' for i in range(7)))
    warp(e, 'CINNABAR_GYM', 3, 4)
    e.walk('up', 1)
    assert mash_until(e, lambda: e['wBattleMode'] == 2, 120, 30), 'Blaine did not battle'
    assert play_until(e, lambda: flag(e, 'EVENT_BEAT_BLAINE'), 2500)
    assert badge(e, 6), 'no Volcano Badge'
    run.done('blaine')


def test_16_viridian_gym_giovanni(run):
    e = run.start('blaine')
    # seven badges open the Viridian Gym door
    warp(e, 'VIRIDIAN_CITY', 32, 9)
    e.walk('up', 2)
    e.wait(120)
    assert e.cur_map() == e.ids['VIRIDIAN_GYM'], 'Viridian Gym stayed locked with seven badges'
    inject(e, *(f'EVENT_BEAT_VIRIDIAN_GYM_TRAINER_{i}' for i in range(8)))
    warp(e, 'VIRIDIAN_GYM', 2, 2)
    e.walk('up', 1)
    assert mash_until(e, lambda: e['wBattleMode'] == 2, 120, 30), 'Giovanni did not battle'
    assert play_until(e, lambda: flag(e, 'EVENT_BEAT_VIRIDIAN_GYM_GIOVANNI'), 2500)
    assert e['wKantoBadges'] == 0xff, f'badges {e["wKantoBadges"]:08b}'
    run.done('earth')


def test_17_route_23_badge_checks(run):
    e = run.start('earth')
    warp(e, 'ROUTE_23', 6, 137)
    e.walk('up', 1)
    assert play_until(e, lambda: flag(e, 'EVENT_PASSED_CASCADEBADGE_CHECK'), 30)
    e.walk('up', 1)
    assert e.xy()[1] < 136, e.xy()
    run.done('route23')


def test_18_elite_four_lorelei(run):
    e = run.start('route23')
    warp(e, 'INDIGO_PLATEAU_LOBBY', 8, 1)
    e.walk('up', 1)
    e.wait(200)
    assert e.cur_map() == e.ids['LORELEIS_ROOM']
    e.walk('right', 1)
    e.walk('up', 2)
    assert mash_until(e, lambda: e['wBattleMode'] == 2, 120, 30), 'Lorelei did not battle'
    assert play_until(e, lambda: flag(e, 'EVENT_BEAT_LORELEIS_ROOM_TRAINER_0'), 2500)
    e.walk('left', 1)
    assert e.walk('up', 6, lambda: e.cur_map() == e.ids['BRUNOS_ROOM'])
    # Bruno's room walks the player in
    assert mash_until(e, lambda: idle(e) and flag(e, 'EVENT_AUTOWALKED_INTO_BRUNOS_ROOM'), 60)
    run.done('lorelei')


def test_19_champion_and_hall_of_fame(run):
    e = run.start('lorelei')
    # inject: Bruno, Agatha and Lance (their rooms work like Lorelei's)
    warp(e, 'CHAMPIONS_ROOM', 3, 7, 60)
    assert mash_until(e, lambda: e['wBattleMode'] == 2, 200), 'no champion battle'
    # the rival's team follows the lab battle (wRivalStarter)
    want = {2: 2, 3: 3}[e['wRivalStarter']]  # CHAMPION_FLAREON / CHAMPION_VAPOREON
    assert e['wOtherTrainerID'] == want, (e['wRivalStarter'], e['wOtherTrainerID'])
    assert mash_until(e, lambda: e.cur_map() == e.ids['HALL_OF_FAME'], 5000)
    assert mash_until(e, lambda: e['wSpawnAfterChampion'] == 1, 150), 'Hall of Fame did not run'
    assert flag(e, 'EVENT_TOGGLE_CERULEAN_CAVE_GUY')
    assert flag(e, 'EVENT_PIKACHU_OUT_OF_BALL')
    run.done('hall_of_fame')
