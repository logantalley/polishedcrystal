"""Music test: the tracks converted from Pokémon Yellow play in PC's engine.

Run from the repo root after `make`:  python3 -m pytest tests/test_music.py
(or `python3 tests/test_music.py` for a timing table).

Each song is started by injecting a `call PlayMusic` at DelayFrame, then the
emulator runs for a while.  The test checks that the APU outputs non-silent
audio and, for looping songs, that the loop period of every channel (frames
between the first two `sound_jump`s) matches the period that
utils/yellow/convert_music.py's Gen 1 timing simulator computes from the
pokeyellow source.
"""

import os
import sys
from pathlib import Path

import pytest

pyboy_mod = pytest.importorskip('pyboy')
np = pytest.importorskip('numpy')

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / 'utils' / 'yellow'))
import convert_music  # noqa: E402

BOOT_FRAMES = 240
MAX_FRAMES = 60 * 60 * 3


def find_rom():
	if os.environ.get('ROM'):
		return Path(os.environ['ROM'])
	roms = sorted(ROOT.glob('polishedcrystal-*.gbc'), key=lambda p: p.stat().st_mtime)
	roms = [r for r in roms if 'debug' not in r.name] or roms
	if not roms:
		pytest.skip('no ROM built; run make first')
	return roms[-1]


def music_ids():
	ids, n = {}, 0
	for line in open(ROOT / 'constants/music_constants.asm'):
		line = line.split(';')[0].strip()
		if line.startswith('const_def'):
			n = 0
			if line != 'const_def':
				break
		elif line.startswith('const '):
			ids[line.split()[1]] = n
			n += 1
	return ids


def pc_label_to_const():
	"""Converted songs: Yellow label -> PC music const, from music_additions.json."""
	import json
	data = json.load(open(ROOT / 'utils/yellow/music_additions.json'))
	return {v['yellow_label']: k for k, v in data['added'].items() if v.get('yellow_label')}


def play(rom, music_id, frames, expect_channels=4):
	"""Play a song; return (audio samples, {channel: [sound engine updates at each sound_jump]})."""
	pb = pyboy_mod.PyBoy(str(rom), window='null', sound_emulated=True)
	pb.set_emulation_speed(0)
	pb.tick(BOOT_FRAMES, False)
	syms = pb.symbol_lookup
	_, play_music = syms('PlayMusic')
	jump_bank, jump_addr = syms('Music_JumpChannel')
	_, cur_channel = syms('wCurChannel')
	state = {'frame': 0, 'started': None, 'jumps': {}, 'updates': 0}

	_, delay_frame = syms('DelayFrame')

	def inject(_):
		rf = pb.register_file
		if state['started'] is not None:
			# freeze the game: DelayFrame returns to DelayFrame, so only the
			# VBlank handler (and with it the sound engine) keeps running
			sp = (rf.SP - 2) & 0xffff
			pb.memory[sp] = delay_frame & 0xff
			pb.memory[sp + 1] = delay_frame >> 8
			rf.SP = sp
			return
		sp = (rf.SP - 2) & 0xffff
		pb.memory[sp] = rf.PC & 0xff
		pb.memory[sp + 1] = rf.PC >> 8
		rf.SP = sp
		rf.E = music_id
		rf.PC = play_music
		state['started'] = state['frame']

	def on_jump(_):
		ch = pb.memory[cur_channel]
		state['jumps'].setdefault(ch + 1, []).append(state['updates'])

	def on_update(_):
		state['updates'] += 1

	pb.hook_register(0, delay_frame, inject, None)
	pb.hook_register(*syms('_UpdateSound'), on_update, None)
	pb.hook_register(jump_bank, jump_addr, on_jump, None)
	samples = []
	for f in range(frames):
		state['frame'] = f
		pb.tick(1, False)
		if state['started'] is not None:
			samples.append(np.array(pb.sound.ndarray, copy=True))
		jumps = state['jumps']
		if expect_channels and len(jumps) >= expect_channels and all(len(v) >= 2 for v in jumps.values()):
			break
	pb.stop(save=False)
	audio = np.concatenate(samples) if samples else np.zeros((0, 2))
	return audio, state['jumps']


def gen1_periods(ylabel):
	song = convert_music.Song(ylabel)
	res = convert_music.simulate(song, max_frames=MAX_FRAMES)
	return {ch: v[1] for ch, v in res.items() if ch != 'frames'}


SONGS = list(convert_music.SONGS)


@pytest.mark.parametrize('ylabel', SONGS)
def test_song_plays(ylabel):
	rom = find_rom()
	const = pc_label_to_const()[ylabel]
	mid = music_ids()[const]
	periods = gen1_periods(ylabel)
	looping = any(p is not None for p in periods.values())
	frames = 60 * 20 if not looping else min(MAX_FRAMES, 2 * max(p for p in periods.values() if p) + 900)
	audio, jumps = play(rom, mid, frames, sum(1 for p in periods.values() if p))
	assert audio.size and np.abs(audio.astype(int) - int(np.median(audio))).max() > 0, 'silent'
	if looping:
		for ch, period in periods.items():
			if period is None:
				continue
			pc = jumps.get(ch, [])
			assert len(pc) >= 2, 'channel %d never looped twice' % ch
			assert pc[1] - pc[0] == period, 'channel %d: loop %d frames, Gen 1 %d' % (ch, pc[1] - pc[0], period)


if __name__ == '__main__':
	rom = find_rom()
	ids = music_ids()
	for ylabel, const in pc_label_to_const().items():
		periods = gen1_periods(ylabel)
		looping = any(p is not None for p in periods.values())
		frames = 60 * 20 if not looping else min(MAX_FRAMES, 2 * max(p for p in periods.values() if p) + 900)
		audio, jumps = play(rom, ids[const], frames, sum(1 for p in periods.values() if p))
		peak = int(np.abs(audio.astype(int) - int(np.median(audio))).max()) if audio.size else 0
		pcp = {ch: (v[1] - v[0] if len(v) > 1 else None) for ch, v in sorted(jumps.items())}
		print('%-18s %-30s peak %3d  gen1 loop %s  pc loop %s' % (ylabel, const, peak, periods, pcp))
