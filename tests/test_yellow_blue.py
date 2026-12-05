"""Blue (the rival): trainer pic colours, win/loss texts, intro naming.

- Blue's trainer palettes are pokered-gbc's (PAL_GARY1-3).
- Losing a rival battle prints his win text ("Yeah! Am I great or what?" in
  the lab); the lab battle still continues the story.
- Oak's intro offers Yellow's rival names, and the naming screen shows Blue's
  overworld sprite, not Silver's.
"""

import re

import pytest

from emu import ROOT, Emu, map_ids
from test_yellow_story_area1 import const_index, enter, finish, scene

GROWL = 0x2d


def rgb(r, g, b):
    v = r | g << 5 | b << 10
    return [v & 0xff, v >> 8]


def trainer_pal_index(name):
    """Entry of gfx/trainers/<name>.pal in the colour TrainerPalettes table."""
    text = (ROOT / 'data/trainers/palettes.asm').read_text()
    block = text.split('if !DEF(MONOCHROME)')[1].split('else')[0]
    pals = re.findall(r'INCLUDE "gfx/trainers/(\w+)\.pal"', block)
    return pals.index(name)


def rom_bytes(e, label, offset, n):
    bank, addr = e.sym[label]
    rom = e.rom
    base = bank * 0x4000 + (addr - 0x4000) if bank else addr
    return list(rom[base + offset:base + offset + n])


def text_codes(s):
    out = []
    for ch in s:
        if 'A' <= ch <= 'Z':
            out.append(0x80 + ord(ch) - ord('A'))
        elif 'a' <= ch <= 'z':
            out.append(0xa0 + ord(ch) - ord('a'))
    return out + [0x53]  # "@"


@pytest.fixture(scope='module')
def rom_emu():
    e = Emu()
    e.rom = open(ROOT / sorted(ROOT.glob('polishedcrystal-*.gbc'),
                               key=lambda p: p.stat().st_mtime)[-1], 'rb').read()
    yield e
    e.close()


# pokered-gbc data/sgb/sgb_palettes.asm, the two middle colours
POKERED_GBC = {
    'blue_rival1': ((31, 24, 8), (12, 9, 19)),    # PAL_GARY1
    'blue_rival2': ((31, 24, 8), (12, 9, 19)),    # PAL_GARY2
    'blue_champion': ((31, 24, 8), (12, 9, 19)),  # PAL_GARY3
    'channeler': ((30, 22, 17), (8, 8, 20)),      # PAL_CHANNELER
    'gambler': ((28, 18, 12), (10, 3, 22)),       # PAL_GAMBLER
}


@pytest.mark.parametrize('name', sorted(POKERED_GBC))
def test_trainer_palette_in_rom(rom_emu, name):
    light, dark = POKERED_GBC[name]
    got = rom_bytes(rom_emu, 'TrainerPalettes', trainer_pal_index(name) * 4, 4)
    assert got == rgb(*light) + rgb(*dark)


def test_blue_rival_palette_is_for_blue_rival1_class():
    # the palette table is indexed by class - 1; BLUE_RIVAL1's entry is blue_rival1.pal
    classes = re.findall(r'^\ttrainerclass (\w+)', (ROOT / 'constants/trainer_constants.asm').read_text(), re.M)
    assert trainer_pal_index('blue_rival1') == classes.index('BLUE_RIVAL1') - 1
    assert trainer_pal_index('blue_champion') == classes.index('BLUE_CHAMPION') - 1


def test_every_rival_battle_has_win_and_loss_text():
    for f in ['OaksLab', 'Route22', 'CeruleanCity', 'SSAnne2F', 'PokemonTower2F',
              'SilphCo7F', 'ChampionsRoom']:
        text = (ROOT / 'maps' / f'{f}.asm').read_text()
        lines = text.split('\n')
        n = 0
        for i, line in enumerate(lines):
            if re.match(r'\s+loadtrainer BLUE_', line):
                n += 1
                j = i
                while not re.match(r'\s+winlosstext', lines[j]):
                    j -= 1
                    assert not re.match(r'^\w+:', lines[j]), (f, i)
                win, loss = re.match(r'\s+winlosstext\s+([\w.]+),\s*([\w.]+)', lines[j]).groups()
                assert win != '0' and loss != '0', (f, line)
                assert re.search(rf'^{loss}:', text, re.M), (f, loss)
        assert n, f


@pytest.fixture(scope='module')
def lab():
    e = Emu()
    ids = map_ids()
    assert e.boot_to_overworld(ids['REDS_HOUSE_2F'])
    e.ids = ids
    e.home = e.snapshot()
    yield e
    e.close()


def test_losing_lab_battle_prints_am_i_great_or_what(lab):
    e = lab
    enter(e, 'OAKS_LAB', 7, 4, state=e.home,
          flags=['EVENT_FOLLOWED_OAK_INTO_LAB', 'EVENT_FOLLOWED_OAK_INTO_LAB_2',
                 'EVENT_OAK_ASKED_TO_CHOOSE_MON', 'EVENT_TOGGLE_OAKS_LAB_OAK_2'],
          clear=['EVENT_TOGGLE_OAKS_LAB_RIVAL', 'EVENT_TOGGLE_STARTER_BALL_1', 'EVENT_TOGGLE_OAKS_LAB_OAK_1'],
          scenes={'wOaksLabSceneID': scene('SCENE_OAKSLAB_CANT_LEAVE'), 'wPalletTownSceneID': 1})
    e.press('up', hold=2, after=10)
    e.press('a', after=30)
    assert finish(e, 120, after=30)
    assert e['wOaksLabSceneID'] == scene('SCENE_OAKSLAB_RIVAL_CHALLENGE')
    # a Pikachu that can only Growl, on 1 HP, loses
    b, a = e.sym['wPartyMon1Moves']
    for k in range(4):
        e.m[b, a + k] = GROWL if k == 0 else 0
    b, a = e.sym['wPartyMon1HP']
    e.m[b, a], e.m[b, a + 1] = 0, 1

    printed = []
    bank, addr = e.sym['PrintWinLossText.got_pointer']
    e.pb.hook_register(bank, addr, lambda _: printed.append(
        (e.pb.register_file.HL, e['wBattleResult'] & 0xf)), None)
    e.walk('down', 3)
    for _ in range(600):
        if e['wOaksLabSceneID'] == scene('SCENE_OAKSLAB_NOOP') and not e['wScriptRunning']:
            break
        e.press('a', after=20)
    e.pb.hook_deregister(bank, addr)
    loss = e.sym['OaksLabRivalAmIGreatOrWhatText'][1]
    assert (loss, 1) in [(e.m[1, hl] | e.m[1, hl + 1] << 8, r) for hl, r in printed]
    # the "can lose" battle goes on with the story: Blue keeps Vaporeon
    assert e['wRivalStarter'] == 3
    assert e['wOaksLabSceneID'] == scene('SCENE_OAKSLAB_NOOP')
    assert e.cur_map() == e.ids['OAKS_LAB']
    assert not e.crashes


@pytest.fixture(scope='module')
def intro():
    """New game, played up to the rival name menu."""
    e = Emu()
    hit = []
    bank, addr = e.sym['ChooseRivalName.menu']
    e.pb.hook_register(bank, addr, lambda _: hit.append(1), None)
    seq = ['a', 'start', 'a', 'a', 'down', 'a']
    for i in range(400):
        if hit:
            break
        e.press(seq[i % len(seq)] if i > 16 else 'start', hold=3, after=12)
    e.pb.hook_deregister(bank, addr)
    assert hit
    e.wait(60)
    e.menu = e.snapshot()
    yield e
    e.close()


@pytest.mark.parametrize('downs, name', [(1, 'Blue'), (2, 'Gary'), (3, 'John')])
def test_rival_preset_names(intro, downs, name):
    e = intro
    e.restore(e.menu)
    for _ in range(downs):
        e.press('down', after=8)
    e.press('a', after=30)
    b, a = e.sym['wRivalName']
    want = text_codes(name)
    assert [e.m[b, a + i] for i in range(len(want))] == want


def test_rival_naming_screen_shows_blue(intro):
    e = intro
    e.restore(e.menu)
    seen = []
    bank, addr = e.sym['NamingScreen.LoadSprite']
    e.pb.hook_register(bank, addr, lambda _: seen.append(
        (e.pb.register_file.HL, e.pb.register_file.B, e.pb.register_file.C)), None)
    e.press('a', after=90)  # New Name
    e.pb.hook_deregister(bank, addr)
    gfx_bank, gfx = e.sym['BlueSpriteGFX']
    blue_walk = const_index('constants/sprite_anim_constants.asm', 'SPRITE_ANIM_INDEX_BLUE_WALK')
    assert seen == [(gfx, gfx_bank, blue_walk)]
    # an empty name falls back to Blue
    e.press('start', after=10)
    e.press('a', after=60)
    b, a = e.sym['wRivalName']
    assert [e.m[b, a + i] for i in range(5)] == text_codes('Blue')
