"""pyboy helpers for the Yellow-on-PC tests (modelled on pokeyellow's tests/emu.py).

    from emu import Emu, find_rom, map_table
"""

import io
import os
import re
from pathlib import Path

import pytest

pyboy = pytest.importorskip('pyboy')

ROOT = Path(__file__).resolve().parent.parent

MAPSETUP_WARP = 0xf1
MAPSTATUS_ENTER = 1
CRASH_SYMBOLS = ('Crash', 'CrashRst0', 'CrashRst38')


def find_rom():
    if os.environ.get('ROM'):
        return Path(os.environ['ROM'])
    roms = sorted(ROOT.glob('polishedcrystal-*.gbc'), key=lambda p: p.stat().st_mtime)
    roms = [r for r in roms if 'debug' not in r.name] or roms
    if not roms:
        pytest.skip('no ROM built; run make first')
    return roms[-1]


def map_table():
    """[(const, name, group, number, width, height)] in map_constants order."""
    consts, group, num = [], 0, 1
    for line in open(ROOT / 'constants/map_constants.asm'):
        line = line.split(';')[0].strip()
        if line == 'newgroup':
            group, num = group + 1, 1
        elif line.startswith('map_const '):
            name, w, h = [a.strip() for a in line[len('map_const '):].split(',')]
            consts.append((name, group, num, int(w), int(h)))
            num += 1
    names = re.findall(r'^\tmap (\w+),', (ROOT / 'data/maps/maps.asm').read_text(), re.M)
    assert len(names) == len(consts)
    return [(c, n, g, m, w, h) for (c, g, m, w, h), n in zip(consts, names)]


def map_ids():
    return {c: (g, m) for c, _, g, m, _, _ in map_table()}


def warps_of(name):
    text = (ROOT / 'maps' / f'{name}.asm').read_text()
    return [(int(x), int(y), dest, int(n)) for x, y, dest, n in
            re.findall(r'^\twarp_event\s+(\d+),\s*(\d+),\s*(\w+),\s*(-?\d+)', text, re.M)]


class Emu:
    def __init__(self, rom=None):
        rom = rom or find_rom()
        self.sym = {}
        for line in open(rom.with_suffix('.sym')):
            p = line.split()
            if len(p) == 2 and ':' in p[0]:
                b, a = p[0].split(':')
                self.sym[p[1]] = (int(b, 16), int(a, 16))
        self.pb = pyboy.PyBoy(str(rom), window='null', cgb=True, sound_emulated=False)
        self.pb.set_emulation_speed(0)
        self.m = self.pb.memory
        self.crashes = []
        for s in CRASH_SYMBOLS:
            if s in self.sym:
                b, a = self.sym[s]
                self.pb.hook_register(b, a, lambda ctx: self.crashes.append(ctx), s)

    def close(self):
        self.pb.stop(save=False)

    def addr(self, label):
        return self.sym[label][1]

    def _bank(self, label):
        b, a = self.sym[label]
        return (b if b else 1) if 0xd000 <= a < 0xe000 else None

    def __getitem__(self, label):
        b = self._bank(label)
        a = self.addr(label)
        return self.m[b, a] if b is not None else self.m[a]

    def __setitem__(self, label, value):
        b = self._bank(label)
        a = self.addr(label)
        if b is not None:
            self.m[b, a] = value
        else:
            self.m[a] = value

    def wait(self, n=1):
        for _ in range(n):
            self.pb.tick()

    def press(self, button, hold=4, after=10):
        self.pb.button(button, hold)
        self.wait(after)

    def cur_map(self):
        return self['wMapGroup'], self['wMapNumber']

    def xy(self):
        return self['wXCoord'], self['wYCoord']

    def snapshot(self):
        f = io.BytesIO()
        self.pb.save_state(f)
        return f

    def restore(self, f):
        f.seek(0)
        self.pb.load_state(f)

    # -- game state -----------------------------------------------------------
    def boot_to_overworld(self, target, max_frames=60 * 120):
        """Mash through the title and intro until the player stands in `target`."""
        frames, i = 0, 0
        seq = ['a', 'start', 'a', 'a', 'down', 'a']
        while frames < max_frames:
            if self.cur_map() == target:
                self.wait(120)
                for _ in range(4):
                    self.press('b', after=20)
                return True
            btn = seq[i % len(seq)] if frames > 60 * 4 else 'start'
            self.press(btn, hold=3, after=12)
            frames += 15
            i += 1
        return False

    def warp(self, group, number, x, y, frames=240):
        """Enter a map the way the `warp` script command does."""
        self['wMapGroup'] = group
        self['wMapNumber'] = number
        self['wXCoord'] = x
        self['wYCoord'] = y
        self['wDefaultSpawnpoint'] = 0xff
        self['hMapEntryMethod'] = MAPSETUP_WARP
        self['wMapStatus'] = MAPSTATUS_ENTER
        self.wait(frames)

    def farcall(self, label, at='HandleMap', regs=None, frames=30):
        """Call `label` (any bank) once, from the next time the game runs `at`
        (an overworld-loop address), then return there."""
        bank, addr = self.sym[label]
        at_bank, at_addr = self.sym[at]
        done = []

        def hook(_):
            if done:
                return
            done.append(1)
            rf = self.pb.register_file
            rf.SP = (rf.SP - 2) & 0xffff
            self.m[rf.SP] = at_addr & 0xff
            self.m[rf.SP + 1] = at_addr >> 8
            for k, v in (regs or {}).items():
                setattr(rf, k, v)
            rf.A = bank
            rf.HL = addr
            rf.PC = self.sym['FarCall_hl'][1]
        self.pb.hook_register(at_bank, at_addr, hook, None)
        for _ in range(600):
            self.wait(1)
            if done:
                break
        self.pb.hook_deregister(at_bank, at_addr)
        self.wait(frames)
        return bool(done)

    def give_mon(self, species, level):
        """Add a Pokémon (species id < 256) to the party via TryAddMonToParty."""
        self['wCurPartySpecies'] = species
        self['wCurForm'] = 0
        self['wCurPartyLevel'] = level
        self['wMonType'] = 0
        self['wBattleMode'] = 0
        self['wCurItem'] = 0
        return self.farcall('TryAddMonToParty')

    def player_sprite_visible(self):
        """Any OAM entry near the player's fixed screen position."""
        for i in range(40):
            y, x = self.m[0xfe00 + 4 * i], self.m[0xfe01 + 4 * i]
            if 76 <= y <= 100 and 64 <= x <= 96:
                return True
        return False

    def bg_tiles(self):
        """Distinct (tile, attr) pairs on the visible background."""
        m = self.m
        lcdc, scx, scy = m[0xff40], m[0xff43], m[0xff42]
        base = 0x9c00 if lcdc & 0x08 else 0x9800
        seen = set()
        for r in range(18):
            for c in range(20):
                a = base + ((scy // 8 + r) % 32) * 32 + (scx // 8 + c) % 32
                seen.add((m[0, a], m[1, a]))
        return seen

    def walk(self, direction, steps, stop=None):
        for _ in range(steps):
            self.pb.button(direction, 16)
            self.wait(18)
            if stop and stop():
                return True
        return bool(stop and stop())
