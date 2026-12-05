"""Wave-4 map/data fix-ups (cut trees, link receptionists, trades, ...), headless."""

import pytest

from emu import Emu, map_ids
from test_yellow_maps import PIKACHU, enter, event_index, event_set

CUT = 0x0f


@pytest.fixture(scope='module')
def emu():
    e = Emu()
    ids = map_ids()
    assert e.boot_to_overworld(ids['REDS_HOUSE_2F']), f'never reached REDS_HOUSE_2F; on {e.cur_map()}'
    e.ids = ids
    e.home = e.snapshot()
    e.give_mon(PIKACHU, 30)
    assert e['wPartyCount'] == 1
    e.party = e.snapshot()
    e['wPartyMon1Moves'] = CUT
    e['wKantoBadges'] = 0xff
    e.cutter = e.snapshot()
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


def cut_and_walk(e, const, x, y, direction, state):
    """Stand at (x, y), face the tree, answer the Cut prompt, step onto it."""
    enter(e, const, x, y, state=state)
    e.press(direction, hold=2, after=12)
    assert e.xy() == (x, y)
    mash(e)
    e.walk(direction, 1)
    assert not e.crashes
    return e.xy()


@pytest.mark.parametrize('const,x,y,tree', [
    ('ROUTE_9', 5, 9, (5, 8)),
    ('CELADON_GYM', 2, 5, (2, 4)),
    ('ROUTE_2', 5, 11, (5, 10)),
])
def test_cut_tree(emu, const, x, y, tree):
    assert cut_and_walk(emu, const, x, y, 'up', emu.party) == (x, y), 'tree did not block without Cut'
    assert cut_and_walk(emu, const, x, y, 'up', emu.cutter) == tree, 'tree was not cut'


@pytest.mark.parametrize('const', ['VIRIDIAN_POKECENTER', 'CERULEAN_POKECENTER', 'SAFFRON_POKECENTER'])
def test_link_receptionist_leads_upstairs(emu, const):
    enter(emu, const, 11, 3, state=emu.party)
    set_event(emu, 'EVENT_GOT_POKEDEX')
    emu.press('up', hold=2, after=12)
    target = emu.ids['POKECENTER_2F']
    assert mash(emu, n=16, until=lambda: emu.cur_map() == target), 'receptionist did not take the player to the 2F'
    assert not emu.crashes


CUBONE, MACHOKE = 104, 67


def test_ricky_trade(emu):
    """Underground Path Route 5 entrance: Cubone for Machoke "Ricky"."""
    emu.restore(emu.party)
    emu.give_mon(CUBONE, 10)
    assert emu['wPartyCount'] == 2
    state = emu.snapshot()
    enter(emu, 'UNDERGROUND_PATH_ROUTE_5', 2, 4, state=state)
    emu.press('up', hold=2, after=12)
    b, a = emu.sym['wPartyMon2Species']
    mash(emu, n=4, after=60)  # intro, "would you trade", Yes -> party menu
    emu.press('down', after=20)  # PC's party menu: pick Cubone
    mash(emu, n=40, after=60, until=lambda: emu.m[b, a] == MACHOKE)
    assert emu.m[b, a] == MACHOKE, 'no Machoke from the Ricky trade'
    assert not emu.crashes


def test_npc_trades_match_yellow():
    """Every Yellow trade used by a map is in NPCTrades with Yellow's species and nickname."""
    import re
    from pathlib import Path
    from emu import ROOT
    yellow = Path('/home/user/pokeyellow/data/events/trades.asm')
    if not yellow.exists():
        pytest.skip('no pokeyellow checkout')
    want = {nick.lower(): (give, get) for give, get, nick, use in re.findall(
        r'npctrade (\w+),\s*(\w+),\s*\w+,\s*"(\w+)"\s*; (\w+)', yellow.read_text()) if use == 'used'}
    pc = (ROOT / 'data/events/npc_trades.asm').read_text()
    have = {nick.lower(): (wants, gives) for wants, gives, nick in re.findall(
        r'dp (\w+), \w+\s*; wants\n\tdp (\w+), [\w |]+; gives\n\trawchar "(\w+)@', pc)}
    assert set(want) <= set(have), f'missing trades: {set(want) - set(have)}'
    for nick, pair in want.items():
        pair = tuple(s.replace('MR_MIME', 'MR__MIME') for s in pair)
        assert have[nick] == pair, f'{nick}: Yellow {pair}, PC {have[nick]}'
    consts = re.findall(r'const (NPC_TRADE_\w+)', (ROOT / 'constants/npc_trade_constants.asm').read_text())
    for c in consts:
        assert re.search(rf'trade {c}\b', '\n'.join(p.read_text() for p in (ROOT / 'maps').glob('*.asm'))), f'{c} unused'


@pytest.mark.parametrize('after_hof', [False, True])
def test_cerulean_cave_guard(emu, after_hof):
    emu.restore(emu.party)
    set_event(emu, 'EVENT_TOGGLE_CERULEAN_CAVE_GUY', after_hof)
    state = emu.snapshot()
    enter(emu, 'CERULEAN_CITY', 4, 13, state=state)
    emu.walk('up', 3)
    emu.wait(120)
    in_cave = emu.cur_map() == emu.ids['CERULEAN_CAVE_1F']
    assert in_cave == after_hof, 'cave guard should block until the Hall of Fame and step aside after'
    assert not emu.crashes


def safari_try(emu, state, money):
    enter(emu, 'SAFARI_ZONE_GATE', 4, 3, state=state)
    emu['wMoney'] = 0
    b, a = emu.sym['wMoney']
    emu.m[b, a + 1], emu.m[b, a + 2] = money >> 8, money & 0xff
    emu.walk('up', 1)
    gate = emu.ids['SAFARI_ZONE_GATE']
    # A answers Yes; the Safari Zone or the gate's south half ends it
    mash(emu, n=30, after=40, until=lambda: emu.cur_map() != gate or (
        not emu['wScriptRunning'] and emu.xy()[1] >= 3))
    emu.wait(200)
    assert not emu.crashes
    return emu.cur_map() != gate or emu.xy()[1] <= 1


def test_safari_low_cost_admission(emu):
    assert safari_try(emu, emu.party, 100), 'not let in with ¥100'
    assert emu['wSafariBallsRemaining'] == 100 // 23 + 1
    b, a = emu.sym['wMoney']
    assert [emu.m[b, a + i] for i in range(3)] == [0, 0, 0]


def test_safari_no_money_fourth_time_free(emu):
    state = emu.party
    for attempt in range(4):
        let_in = safari_try(emu, state, 0)
        assert let_in == (attempt == 3), f'attempt {attempt + 1}'
        state = emu.snapshot()
    assert emu['wSafariBallsRemaining'] == 1


def test_day_care_deposit_and_withdraw(emu):
    emu.restore(emu.party)
    emu.give_mon(CUBONE, 10)
    state = emu.snapshot()
    enter(emu, 'DAYCARE', 3, 3, state=state)
    emu.press('left', hold=2, after=12)
    mash(emu, n=14, until=lambda: emu['wPartyCount'] == 1 and not emu['wScriptRunning'])
    assert emu['wPartyCount'] == 1 and emu['wDayCareMan'] & 1, 'no deposit'
    b, a = emu.sym['wMoney']
    emu.m[b, a + 1] = 10
    mash(emu, n=14, until=lambda: emu['wPartyCount'] == 2 and not emu['wScriptRunning'])
    assert emu['wPartyCount'] == 2 and not emu['wDayCareMan'] & 1, 'no withdrawal'
    assert not emu.crashes


def no_wild_battle_here(emu):
    """Run YellowNoWildBattleHere from the overworld loop; True if it set carry."""
    bank, addr = emu.sym['YellowNoWildBattleHere']
    at_bank, at_addr = emu.sym['HandleMap']
    state = {'called': False, 'carry': None}

    def hook(_):
        rf = emu.pb.register_file
        if not state['called']:
            state['called'] = True
            rf.SP = (rf.SP - 2) & 0xffff
            emu.m[rf.SP] = at_addr & 0xff
            emu.m[rf.SP + 1] = at_addr >> 8
            rf.A = bank
            rf.HL = addr
            rf.PC = emu.sym['FarCall_hl'][1]
        elif state['carry'] is None:
            state['carry'] = bool(rf.F & 0x10)
    emu.pb.hook_register(at_bank, at_addr, hook, None)
    for _ in range(600):
        emu.wait(1)
        if state['carry'] is not None:
            break
    emu.pb.hook_deregister(at_bank, at_addr)
    return state['carry']


@pytest.mark.parametrize('const,x,y,flag,expect', [
    ('MT_MOON_B2F', 12, 6, None, False),
    ('MT_MOON_B2F', 12, 6, 'EVENT_BEAT_MT_MOON_EXIT_SUPER_NERD', True),
    ('MT_MOON_B2F', 16, 6, 'EVENT_BEAT_MT_MOON_EXIT_SUPER_NERD', False),
    ('POKEMON_TOWER_5F', 10, 8, None, True),
    ('POKEMON_TOWER_5F', 11, 9, None, True),
    ('POKEMON_TOWER_5F', 12, 9, None, False),
])
def test_no_wild_battle_zones(emu, const, x, y, flag, expect):
    emu.restore(emu.party)
    if flag:
        set_event(emu, flag)
    state = emu.snapshot()
    enter(emu, const, x, y, state=state)
    emu.wait(60)
    mash(emu, button='b', n=6, after=30)
    assert emu.xy() == (x, y)
    assert no_wild_battle_here(emu) is expect


SNORLAX = 143


def test_ss_anne_snorlax_gentleman_shows_dex(emu):
    enter(emu, 'SS_ANNE_2F_ROOMS', 1, 3, state=emu.party)
    emu.press('up', hold=2, after=12)
    b, a = emu.sym['wPokedexSeen']
    seen = lambda: emu.m[b, a + (SNORLAX - 1) // 8] >> ((SNORLAX - 1) % 8) & 1
    assert not seen()
    mash(emu, n=10, until=seen)
    assert seen(), 'Snorlax not marked seen (no Pokédex entry)'
    mash(emu, button='b', n=10, until=lambda: not emu['wScriptRunning'])
    assert not emu.crashes


FLAREON = 136


def test_bills_pc_pokemon_list(emu):
    emu.restore(emu.party)
    set_event(emu, 'EVENT_LEFT_BILLS_HOUSE_AFTER_HELPING')
    state = emu.snapshot()
    enter(emu, 'BILLS_HOUSE', 1, 5, state=state)
    emu.press('up', hold=2, after=12)
    b, a = emu.sym['wPokedexSeen']
    seen = lambda: emu.m[b, a + (FLAREON - 1) // 8] >> ((FLAREON - 1) % 8) & 1
    for k in ('a', 'a', 'down', 'a'):
        emu.press(k, hold=6, after=50)
    emu.wait(120)
    assert seen(), 'no Flareon Pokédex entry from Bill\'s PC'
    mash(emu, button='b', n=10, until=lambda: not emu['wScriptRunning'])
    assert not emu['wScriptRunning']
    assert not emu.crashes
