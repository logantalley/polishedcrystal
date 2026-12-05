"""Yellow's opening: Game Freak shooting star, Pikachu movie, title screen.

The boot runs PC's copyright screen, then Yellow's splash and intro movie
(engine/movie/yellow_intro.asm) and Yellow's title (engine/movie/title.asm).
These tests watch the intro play through every scene without crashing, check
the title screen's colors and music, and that the title leads to New Game.
"""

import pytest

from emu import Emu, map_ids

LAST_SCENE = 17
SCENE_DONE = 0x80


def music(emu):
    return emu['wMusicIDLo'] | emu['wMusicIDHi'] << 8


def const_value(path, name):
    """Index of `const name` in a constants file that starts with const_def."""
    from emu import ROOT
    n = 0
    for line in open(ROOT / path):
        line = line.split(';')[0].strip()
        if line.startswith('const_def'):
            n = 0
        elif line.startswith('const '):
            if line.split()[1] == name:
                return n
            n += 1
    raise KeyError(name)


@pytest.fixture
def emu():
    e = Emu()
    calls = {}
    for label in ('YellowSplash', 'YellowIntro', '_TitleScreen', '_MainMenu'):
        b, a = e.sym[label]
        e.pb.hook_register(b, a, lambda ctx, l=label: calls.setdefault(l, e.frame), label)
    e.calls = calls
    e.frame = 0
    yield e
    e.close()


def run(emu, frames, until=None):
    for _ in range(frames):
        emu.pb.tick()
        emu.frame += 1
        if until and until():
            return True
    return False


def scene(emu):
    return emu['wYIScene']


def test_intro_plays_every_scene_then_title(emu):
    seen = []

    def watch():
        s = scene(emu)
        if 'YellowIntro' in emu.calls and (not seen or seen[-1] != s):
            seen.append(s)
        return '_TitleScreen' in emu.calls

    assert run(emu, 60 * 60, watch), 'never reached the title screen'
    assert not emu.crashes
    assert emu.calls['YellowSplash'] < emu.calls['YellowIntro'] < emu.calls['_TitleScreen']
    # each of Yellow's 18 scenes in order, then the "done" bit
    scenes = [s for s in seen if s < SCENE_DONE]
    assert scenes == list(range(LAST_SCENE + 1)), seen
    assert seen[-1] & SCENE_DONE
    # the movie runs about 20 seconds, as in pokeyellow
    length = emu.calls['_TitleScreen'] - emu.calls['YellowIntro']
    assert 60 * 17 < length < 60 * 23, length

    # the title: logo bounce, speech bubble, Pikachu's cry, then Yellow's title music
    title_music = const_value('constants/music_constants.asm', 'MUSIC_TITLE_RBY')
    assert run(emu, 60 * 15, lambda: music(emu) == title_music), 'no title music'
    run(emu, 30)
    assert not emu.crashes
    img = emu.pb.screen.image.convert('RGB')
    # "POKéMON" logo in the top rows: Yellow's blue (LOGO2) and yellow
    colors = {img.getpixel((x, y)) for x in range(16, 144) for y in range(8, 56)}
    assert any(b > 150 and r < 80 for r, g, b in colors), 'no blue logo'
    assert any(r > 200 and g > 200 and b < 60 for r, g, b in colors), 'no yellow logo'
    # Pikachu's red cheeks below it
    lower = {img.getpixel((x, y)) for x in range(32, 128) for y in range(80, 128)}
    assert any(r > 200 and g < 60 and b < 60 for r, g, b in lower), 'no red cheeks'


def test_button_skips_intro_to_title_and_new_game_works(emu):
    assert run(emu, 60 * 30, lambda: scene(emu) == 5 and 'YellowIntro' in emu.calls)
    run(emu, 30)
    emu.pb.button('start', 8)
    assert run(emu, 60, lambda: '_TitleScreen' in emu.calls), 'Start did not skip'
    assert scene(emu) == 5, 'the movie did not stop where it was'
    assert not emu.crashes
    # the title waits for a button; Start leads to the main menu
    run(emu, 60 * 6)
    assert '_MainMenu' not in emu.calls
    emu.pb.button('start', 8)
    assert run(emu, 60 * 5, lambda: '_MainMenu' in emu.calls), 'no main menu'
    # New Game reaches Red's room
    emu.calls.clear()
    assert emu.boot_to_overworld(map_ids()['REDS_HOUSE_2F'])
    assert not emu.crashes
