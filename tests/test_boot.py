"""Boot test: New Game reaches the overworld in Red's house, and warps work.

Run from the repo root after `make`:  python3 -m pytest tests/test_boot.py
Set ROM=path/to/rom.gbc to test a specific build (its .sym must sit beside it).

The test drives the game with button presses only, so it does not depend on
the intro's exact text or menu layout: it mashes A/Start through the intro
until the player is standing in REDS_HOUSE_2F, then walks to the stairs and
checks that the map changes (a warp was taken).
"""

import io
import os
from pathlib import Path

import pytest

pyboy = pytest.importorskip('pyboy')

ROOT = Path(__file__).resolve().parent.parent


def find_rom():
    if os.environ.get('ROM'):
        return Path(os.environ['ROM'])
    roms = sorted(ROOT.glob('polishedcrystal-*.gbc'), key=lambda p: p.stat().st_mtime)
    roms = [r for r in roms if 'debug' not in r.name] or roms
    if not roms:
        pytest.skip('no ROM built; run make first')
    return roms[-1]


def map_ids():
    """Parse constants/map_constants.asm into {name: (group, map)}."""
    ids, group, num = {}, 0, 1
    for line in open(ROOT / 'constants/map_constants.asm'):
        line = line.split(';')[0].strip()
        if line == 'newgroup':
            group, num = group + 1, 1
        elif line.startswith('map_const '):
            name = line.split()[1].rstrip(',')
            ids[name] = (group, num)
            num += 1
    return ids


class Emu:
    def __init__(self, rom):
        self.sym = {}
        for line in open(rom.with_suffix('.sym')):
            p = line.split()
            if len(p) == 2 and ':' in p[0]:
                b, a = p[0].split(':')
                self.sym[p[1]] = (int(b, 16), int(a, 16))
        self.pb = pyboy.PyBoy(str(rom), window='null', cgb=True, sound_emulated=False)
        self.pb.set_emulation_speed(0)
        self.m = self.pb.memory

    def close(self):
        self.pb.stop(save=False)

    def __getitem__(self, label):
        return self.m[self.sym[label][1]]

    def wait(self, n=1):
        for _ in range(n):
            self.pb.tick()

    def press(self, button, hold=4, after=10):
        self.pb.button(button, hold)
        self.wait(after)

    def cur_map(self):
        return self['wMapGroup'], self['wMapNumber']

    def snapshot(self):
        f = io.BytesIO()
        self.pb.save_state(f)
        return f


@pytest.fixture(scope='module')
def emu():
    e = Emu(find_rom())
    yield e
    e.close()


def boot_to_overworld(emu, target, max_frames=60 * 120):
    """Mash through the title and intro until the player stands in `target`."""
    frames = 0
    i = 0
    seq = ['a', 'start', 'a', 'a', 'down', 'a']  # down picks names/menus off the top row
    while frames < max_frames:
        if emu.cur_map() == target:
            # let the map finish loading and any entry script finish
            emu.wait(120)
            return True
        btn = seq[i % len(seq)] if frames > 60 * 4 else 'start'
        emu.press(btn, hold=3, after=12)
        frames += 15
        i += 1
    return False


def test_new_game_reaches_reds_house_and_warps(emu):
    ids = map_ids()
    target = ids['REDS_HOUSE_2F']
    assert boot_to_overworld(emu, target), \
        f'never reached REDS_HOUSE_2F; stuck on map {emu.cur_map()}'

    # Clear any lingering text box, then walk around until a warp is taken.
    for _ in range(4):
        emu.press('b', after=20)
    start = emu.cur_map()
    assert start == target
    # Red's room: stairs are in the top-right corner. Try a walk pattern that
    # reaches them from anywhere in a small room; stop as soon as the map changes.
    path = ['right'] * 6 + ['up'] * 6 + ['right'] * 3 + ['left'] * 6 + ['up'] * 2 + ['down'] * 6 + ['right'] * 6
    for d in path:
        emu.pb.button(d, 16)
        emu.wait(20)
        if emu.cur_map() != start:
            break
    emu.wait(120)
    assert emu.cur_map() != start, 'no warp taken from REDS_HOUSE_2F'
    assert emu.cur_map() == ids['REDS_HOUSE_1F'], \
        f'warped to unexpected map {emu.cur_map()}'
