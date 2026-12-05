"""Wave 5 overworld fixes: the Pokécenter healing machine on Gen 1 tilesets,
Oak's and the old man's catching battles, the follower Pikachu's palette,
Cut on Gen 1 grass and the whiteout spawn after a Gen 1 Pokécenter.
Checked headlessly with pyboy."""

import re

import pytest

from emu import ROOT, Emu, map_ids, warps_of
from test_yellow_story_area1 import const_index, flag, scene, set_flag

PIKACHU = 25
RATTATA = 19
PIDGEY = 16
BATTLETYPE_TUTORIAL = 2
CATCHTUTORIAL_OAK = 1
CATCHTUTORIAL_OLD_MAN = 2
CUT = 0x0f

# pokeyellow's PokeCenterOAMData as raw OAM (y, x): monitor, then balls 1-6
GEN1_MONITOR = (36, 52)
GEN1_BALLS = [(43, 48), (43, 56), (48, 48), (48, 56), (53, 48), (53, 56)]
HEAL_MONITOR_TILE, HEAL_BALL_TILE = 0x78, 0x79


@pytest.fixture(scope='module')
def emu():
    e = Emu()
    ids = map_ids()
    assert e.boot_to_overworld(ids['REDS_HOUSE_2F'])
    e.ids = ids
    e.home = e.snapshot()
    e.give_mon(PIKACHU, 10)
    e.party = e.snapshot()
    yield e
    e.close()


def enter(e, const, x, y, state=None, frames=240):
    e.restore(state or e.party)
    e.crashes.clear()
    g, n = e.ids[const]
    e.warp(g, n, x, y, frames)
    assert e.cur_map() == (g, n)


def heal_oam(e):
    """(y, x) of the healing machine sprites on screen now."""
    out = []
    for i in range(40):
        y, x, t = e.m[0xfe00 + 4 * i], e.m[0xfe01 + 4 * i], e.m[0xfe02 + 4 * i]
        if t in (HEAL_MONITOR_TILE, HEAL_BALL_TILE) and y < 160:
            out.append((t, y, x))
    return out


def talk_to_nurse(e, frames=900):
    """Talk to the nurse (answering yes) and return every frame's heal sprites."""
    e.press('up', after=10)
    e.press('a', after=30)
    seen = []
    for i in range(frames):
        if i % 30 == 0:
            e.press('a', hold=2, after=0)
        e.wait(1)
        seen.append(heal_oam(e))
    return seen


@pytest.mark.parametrize('const,x,y,count', [
    ('VIRIDIAN_POKECENTER', 3, 3, 3),
    ('CERULEAN_POKECENTER', 3, 3, 1),
    ('INDIGO_PLATEAU_LOBBY', 7, 7, 6),
])
def test_heal_machine_uses_yellow_layout(emu, const, x, y, count):
    e = emu
    e.restore(e.party)
    for species in (RATTATA, PIDGEY, RATTATA, PIDGEY, RATTATA)[:count - 1]:
        assert e.give_mon(species, 5)
    assert e['wPartyCount'] == count
    state = e.snapshot()
    enter(e, const, x, y, state=state)
    frames = talk_to_nurse(e)
    most = max(frames, key=len)
    assert (HEAL_MONITOR_TILE, *GEN1_MONITOR) in most
    balls = sorted((y, x) for t, y, x in most if t == HEAL_BALL_TILE)
    assert balls == sorted(GEN1_BALLS[:count])
    # nothing is drawn where Crystal's machine is
    assert not any(y < 36 for f in frames for t, y, x in f)
    assert not e.crashes


def test_heal_machine_crystal_layout_unchanged():
    """PC's own Pokécenter tileset keeps Crystal's machine (up and left)."""
    src = (ROOT / 'engine/events/heal_machine_anim.asm').read_text()
    assert 'cp TILESET_GEN1_OVERWORLD' in src
    assert re.search(r'\.Pokecenter:\n\tdb 0, 1, 3, -1', src)


def test_entering_gen1_pokecenter_sets_whiteout_spawn(emu):
    e = emu
    x, y, dest, _ = next(w for w in warps_of('ViridianCity') if w[2] == 'VIRIDIAN_POKECENTER')
    enter(e, 'VIRIDIAN_CITY', x, y + 1)
    e['wLastSpawnMapGroup'] = 0
    e['wLastSpawnMapNumber'] = 0
    e.walk('up', 1)
    e.wait(120)
    assert e.cur_map() == e.ids['VIRIDIAN_POKECENTER']
    assert (e['wLastSpawnMapGroup'], e['wLastSpawnMapNumber']) == e.ids['VIRIDIAN_CITY']
    assert not e.crashes


def obj_pal(e, slot):
    b, a = e.sym['wOBPals2']
    a += slot * 8
    cols = []
    for i in range(4):
        v = e.m[b, a + 2 * i] | e.m[b, a + 2 * i + 1] << 8
        cols.append((v & 31, v >> 5 & 31, v >> 10 & 31))
    return cols


def test_follower_pikachu_palette(emu):
    e = emu
    e.restore(e.party)
    set_flag(e, 'EVENT_PIKACHU_OUT_OF_BALL')
    e['wRepelEffect'] = 250
    g, n = e.ids['ROUTE_1']
    e.warp(g, n, 11, 10)
    e.walk('up', 2)
    e.wait(30)
    # the sprite header uses PAL_OW_PIKACHU
    assert re.search(r'overworld_sprite PikachuSpriteGFX, WALKING_SPRITE, PAL_OW_PIKACHU',
                     (ROOT / 'data/sprites/sprites.asm').read_text())
    pals = re.findall(r'^\tow_npc_pal_const (\w+)', (ROOT / 'constants/sprite_data_constants.asm').read_text(), re.M)
    pal = pals.index('PIKACHU')
    loaded = [e[f'wLoadedObjPal{i}'] for i in range(8)]
    assert pal in loaded
    _, stripes, body, outline = obj_pal(e, loaded.index(pal))
    r, g, b = stripes
    assert r > g > b and r < 24, stripes  # brown, not skin pink
    r, g, b = body
    assert r > 24 and g > 20 and b < 8, body  # yellow
    assert outline == (0, 0, 0)
    assert not e.crashes


def run_script(e, limit=250):
    """Press A through a running script; returns what the battle looked like
    and the Poké Ball result ('caught' or the break-free text label)."""
    battle = None
    result = []
    texts = {e.sym[t][1]: t for t in ('Text_NoShake', 'Text_OneShake', 'Text_TwoShakes',
                                      'Text_ThreeShakes')}
    bank, addr = e.sym['PokeBallEffect.shake_and_break_free']
    e.pb.hook_register(bank, addr, lambda _: result.append(texts.get(e.pb.register_file.HL)), None)
    for i in range(limit):
        if not e['wScriptRunning'] and i > 5:
            e.wait(40)
            if not e['wScriptRunning'] and not e['wBattleMode']:
                break
        for _ in range(4):
            e.pb.button('a', 3)
            e.wait(5)
            if e['wBattleMode'] and battle is None:
                battle = dict(mode=e['wBattleMode'], type=e['wBattleType'],
                              species=e['wTempEnemyMonSpecies'],
                              trainer=e['wCatchTutorialTrainer'])
    e.pb.hook_deregister(bank, addr)
    if battle is not None:
        battle['result'] = result[0] if result else 'caught'
    return battle


def test_oak_catches_pikachu_in_a_battle(emu):
    e = emu
    enter(e, 'PALLET_TOWN', 10, 1, state=e.home)
    assert e['wPartyCount'] == 0
    name = [e.m[1, e.addr('wPlayerName') + i] for i in range(8)]
    e.walk('up', 1)
    battle = None
    for _ in range(400):
        if e['wBattleMode'] and battle is None:
            battle = dict(mode=e['wBattleMode'], type=e['wBattleType'],
                          species=e['wTempEnemyMonSpecies'],
                          trainer=e['wCatchTutorialTrainer'])
        if e.cur_map() == e.ids['OAKS_LAB']:
            break
        e.pb.button('a', 3)
        e.wait(8)
    assert battle == dict(mode=1, type=BATTLETYPE_TUTORIAL, species=PIKACHU,
                          trainer=CATCHTUTORIAL_OAK)
    # the scene goes on to the lab
    assert e.cur_map() == e.ids['OAKS_LAB']
    assert flag(e, 'EVENT_OAK_APPEARED_IN_PALLET')
    assert e['wPalletTownSceneID'] == scene('SCENE_PALLETTOWN_NOOP')
    # Oak's Pikachu is not yours, and your name is back
    assert e['wPartyCount'] == 0
    assert [e.m[1, e.addr('wPlayerName') + i] for i in range(8)] == name
    assert e['wCatchTutorialTrainer'] == 0
    assert not e.crashes


def test_old_man_catching_demo_is_a_battle(emu):
    e = emu
    e.restore(e.party)
    set_flag(e, 'EVENT_GOT_POKEDEX')
    set_flag(e, 'EVENT_TOGGLE_LYING_OLD_MAN')
    set_flag(e, 'EVENT_TOGGLE_OLD_MAN_2', False)
    e['wViridianCitySceneID'] = scene('SCENE_VIRIDIANCITY_AFTER_POKEDEX')
    state = e.snapshot()
    enter(e, 'VIRIDIAN_CITY', 19, 10, state=state)
    e.walk('up', 1)
    e.wait(20)
    assert e['wScriptRunning']
    battle = run_script(e)
    # three shakes, then it broke free (Yellow's first demo)
    assert battle == dict(mode=1, type=BATTLETYPE_TUTORIAL, species=RATTATA,
                          trainer=CATCHTUTORIAL_OLD_MAN | 0x80, result='Text_ThreeShakes')
    assert flag(e, 'EVENT_COMPLETED_CATCH_TRAINING')
    assert e['wPartyCount'] == 1
    assert e['wPartyMon1Species'] == PIKACHU
    assert not e.crashes

    # asked again, he catches it
    set_flag(e, 'EVENT_TOGGLE_OLD_MAN_1', False)
    g, n = e.ids['VIRIDIAN_CITY']
    # he walks left and right above x = 16..18; talk to him from below
    for _ in range(10):
        for x in (17, 16, 18):
            e.warp(g, n, x, 6, 60)
            e.press('up', hold=2, after=10)
            e.press('a', after=30)
            if e['wScriptRunning']:
                break
        if e['wScriptRunning']:
            break
    assert e['wScriptRunning']
    e.press('a', after=30)
    e.press('a', after=30)  # yes
    battle = run_script(e)
    assert battle == dict(mode=1, type=BATTLETYPE_TUTORIAL, species=RATTATA,
                          trainer=CATCHTUTORIAL_OLD_MAN, result='caught')
    assert flag(e, 'EVENT_COMPLETED_CATCH_TRAINING_AGAIN')
    assert e['wPartyCount'] == 1
    assert not e.crashes


def test_cut_on_gen1_grass(emu):
    e = emu
    e.restore(e.party)
    e.m[1, e.addr('wPartyMon1Moves') + 1] = CUT
    e['wKantoBadges'] = 0xff
    e['wRepelEffect'] = 250
    g, n = e.ids['ROUTE_1']
    e.warp(g, n, 10, 8)
    e.press('up', after=20)
    # the grass block north of the player: Route 1 is 10 blocks wide, + 3 border
    b, a = e.sym['wOverworldMapBlocks']
    width = 10 + 6
    blk = a + (3 + 3) * width + (5 + 3)
    assert e.m[b, blk] == 0x0b
    e.press('start', after=30)
    e.press('a', after=60)  # Pokémon
    e.press('a', after=30)  # Pikachu
    e.press('a', after=10)  # Cut
    for _ in range(12):
        e.press('a', hold=2, after=20)
    assert e.m[b, blk] == 0x0a
    assert not e.crashes
