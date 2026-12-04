#!/usr/bin/env python3
"""Convert Pokémon Yellow (Gen 1 engine) music scripts to Polished Crystal's
audio macro set.

Usage:
    python3 utils/yellow/convert_music.py              # convert every song in SONGS
    python3 utils/yellow/convert_music.py SSAnne ...   # only these (Yellow labels)
    python3 utils/yellow/convert_music.py --check      # also print frame timings

The output goes to audio/music/yellow/<file>.asm and is re-generated from
pokeyellow every run (do not hand-edit those files).

Gen 1 -> PC translation (both engines share most of their design):
  * notes, rests, octave, note_type, duty_cycle, duty_cycle_pattern, volume,
    vibrato, pitch_sweep, sound_call, sound_ret: same meaning and syntax.
    Note names map 1:1 (Gen 1 C_ = 0, PC C_ = 1, but both index the same
    frequency table entry), octaves are numbered the same, and channel 3's
    note_type volume/wave byte is applied to NR32 identically.  Waves 0-4 are
    identical in both engines; Gen 1 wave 5 (Lavender/Pokemon Tower) maps to
    PC's wave $a.
  * tempo: PC stores tempo - TEMPO_OFFSET in one byte (50-305).  Gen 1 allows
    16 bits.  Out-of-range tempos are only used for ritardando rests; they are
    rewritten by dividing the tempo by k and multiplying the lengths of the
    rests started under that tempo (on every channel) by k, which keeps the
    timing frame-exact.
  * toggle_perfect_pitch: Gen 1 adds 1 to the frequency while the flag is set;
    PC's pitch_offset 1 / pitch_offset 0 do the same.  The flag is tracked
    linearly through each channel and reset at entry-point labels.
  * sound_loop 0 -> sound_jump.  PC's sound_loop uses a one-byte backwards
    distance; a loop that cannot be encoded is unrolled.
  * pitch_slide: same encoding, except Gen 1 B_ (pitch 11) which PC's macro
    folds to 0; it is emitted as raw bytes with pitch 12 (= PC B_).
  * noise channel: Gen 1 plays one of 19 fixed noise instruments
    (SFX_Noise_Instrument01-19).  PC's drum kits 0-2 contain those exact
    instruments (kit 0 = 1-12, kit 1 = 8-19, kit 2 = 1, 17-19, 5-12), so each
    noise channel starts with `toggle_noise <kit>` for the kit that covers all
    its instruments; if no single kit does, kit switches are inserted as
    `db noisesampleset_cmd, <kit>` (a second toggle_noise would turn noise
    off).  None of the converted songs currently need a switch.
  * Alternate entry points (Yellow's audio/alternate_tempo.asm, e.g. the
    rival theme without its first measure) become extra song headers
    (VARIANTS); each is a separate PC music ID.
  * stereo_panning / execute_music / unknownmusic0xef: not used by Gen 1
    music; dropped with a warning.
"""

import argparse
import os
import re
import sys
from collections import OrderedDict

HERE = os.path.dirname(os.path.abspath(__file__))
REPO = os.path.abspath(os.path.join(HERE, '..', '..'))
YELLOW = '/home/user/pokeyellow'
OUT_DIR = os.path.join(REPO, 'audio', 'music', 'yellow')

# Yellow song label -> (PC label, output file, title)
SONGS = OrderedDict([
	('SSAnne', ('SSAnneRBY', 'ssanne', 'S.S. Anne')),
	('MeetRival', ('LookRivalRBY', 'meetrival', 'Rival Appears')),
	('MuseumGuy', ('MuseumGuyRBY', 'museumguy', 'Museum Guy')),
	('SafariZone', ('SafariZoneRBY', 'safarizone', 'Safari Zone')),
	('FinalBattle', ('FinalBattleRBY', 'finalbattle', 'Final Battle')),
	('TitleScreen', ('TitleScreenRBY', 'titlescreen', 'Title Screen')),
	('Credits', ('CreditsRBY', 'credits', 'Ending')),
	('OaksLab', ('OaksLabRBY', 'oakslab', "Oak's Lab")),
	('JigglypuffSong', ('JigglypuffSong', 'jigglypuffsong', "Jigglypuff's Song")),
	('YellowIntro', ('YellowIntro', 'yellowintro', 'Opening')),
	('Dungeon3', ('MtMoonRBY', 'dungeon3', 'Mt. Moon')),
	('SilphCo', ('SilphCoRBY', 'silphco', 'Silph Co.')),
	('MeetEvilTrainer', ('LookEvilTrainerRBY', 'meeteviltrainer', 'Trainer Appears (Evil)')),
	('MeetFemaleTrainer', ('LookFemaleTrainerRBY', 'meetfemaletrainer', 'Trainer Appears (Girl)')),
	('MeetMaleTrainer', ('LookMaleTrainerRBY', 'meetmaletrainer', 'Trainer Appears (Boy)')),
])

# Extra song headers for Gen 1 alternate entry points (see pokeyellow's
# audio/alternate_tempo.asm): PC label suffix -> {channel: Yellow label}.
# Channels not listed use the normal channel label.
VARIANTS = {
	'MeetRival': OrderedDict([
		('AltStart', {1: 'Music_MeetRival_Ch1_AlternateStart',
			2: 'Music_MeetRival_Ch2_AlternateStart', 3: 'Music_MeetRival_Ch3_AlternateStart'}),
		('AltTempo', {1: 'Music_MeetRival_Ch1_AlternateTempo'}),
		('AltStartTempo', {1: 'Music_MeetRival_Ch1_AlternateStartAndTempo',
			2: 'Music_MeetRival_Ch2_AlternateStart', 3: 'Music_MeetRival_Ch3_AlternateStart'}),
	]),
}

# Songs converted only to validate the converter against PC's hand ports.
VALIDATION_SONGS = OrderedDict([
	('Dungeon1', ('CeruleanCaveRBY', 'dungeon1', 'Cerulean Cave')),
	('Dungeon2', ('DiglettsCaveRBY', 'dungeon2', "Diglett's Cave")),
	('CinnabarMansion', ('CinnabarMansionRBY', 'cinnabarmansion', 'Cinnabar Mansion')),
	('PokemonTower', ('PokemonTowerRBY', 'pokemontower', 'Pokemon Tower')),
	('BikeRiding', ('BicycleRB', 'bikeriding', 'Bicycle')),
	('Surfing', ('SurfingRBY', 'surfing', 'Surfing')),
	('SurfingPikachu', ('SurfingPikachu', 'surfingpikachu', 'Surfing Pikachu')),
	('MeetJessieJames', ('LookJessieJames', 'meetjessiejames', 'Jessie & James')),
	('IndigoPlateau', ('IndigoPlateauRBY', 'indigoplateau', 'Indigo Plateau')),
	('Lavender', ('LavenderTownRBY', 'lavender', 'Lavender Town')),
	('PkmnHealed', ('HealPokemonRBY', 'pkmnhealed', 'Heal')),
])

TEMPO_MIN, TEMPO_MAX = 50, 50 + 255

PITCHES = ['C_', 'C#', 'D_', 'D#', 'E_', 'F_', 'F#', 'G_', 'G#', 'A_', 'A#', 'B_']

# Gen 1 noise instrument -> PC drum note, per kit (see audio/drumkits.asm)
KITS = {
	0: {i: i for i in range(1, 13)},
	1: {i: i - 7 for i in range(8, 20)},
	2: {1: 1, 17: 2, 18: 3, 19: 4, 5: 5, 6: 6, 7: 7, 8: 8, 9: 9, 10: 10, 11: 11, 12: 12},
}
KIT_PREFERENCE = [0, 1, 2]

# Gen 1 wave -> PC wave
WAVES = {0: 0, 1: 1, 2: 2, 3: 3, 4: 4, 5: 0xa}


def warn(msg):
	print('warning: ' + msg, file=sys.stderr)


def parse_args_list(s):
	return [a.strip() for a in s.split(',')] if s.strip() else []


def parse_int(s):
	s = s.strip()
	if s.startswith('$'):
		return int(s[1:], 16)
	if s.startswith('%'):
		return int(s[1:], 2)
	return int(s)


class Line:
	"""One source line: label, or command with args, plus comment."""
	def __init__(self, label=None, local=False, cmd=None, args=None, comment='', text=''):
		self.label = label
		self.local = local
		self.cmd = cmd
		self.args = args or []
		self.comment = comment
		self.text = text

	def __repr__(self):
		return f'Line({self.label or self.cmd} {self.args})'


def parse_asm(text):
	lines = []
	for raw in text.splitlines():
		code, _, comment = raw.partition(';')
		comment = comment.strip()
		code = code.rstrip()
		if not code.strip():
			lines.append(Line(comment=comment, text=raw))
			continue
		m = re.match(r'^(\.?[A-Za-z_][A-Za-z0-9_.]*)(::?)\s*$', code)
		if m:
			name = m.group(1)
			lines.append(Line(label=name, local=name.startswith('.'), comment=comment, text=raw))
			continue
		m = re.match(r'^\s+([a-z_0-9]+)\s*(.*)$', code)
		if not m:
			raise ValueError('cannot parse line: ' + raw)
		lines.append(Line(cmd=m.group(1), args=parse_args_list(m.group(2)), comment=comment, text=raw))
	return lines


def find_header(label):
	"""Return [(channel number, channel label)] from pokeyellow's headers."""
	hdir = os.path.join(YELLOW, 'audio', 'headers')
	for fn in sorted(os.listdir(hdir)):
		if not fn.startswith('musicheaders'):
			continue
		lines = parse_asm(open(os.path.join(hdir, fn)).read())
		for i, l in enumerate(lines):
			if l.label == 'Music_' + label:
				chans = []
				for l2 in lines[i + 1:]:
					if l2.cmd == 'channel_count':
						continue
					if l2.cmd == 'channel':
						chans.append((int(l2.args[0]), l2.args[1]))
						continue
					if l2.cmd or l2.label:
						break
				return chans
	raise KeyError('no header for Music_' + label)


def find_source(label):
	mdir = os.path.join(YELLOW, 'audio', 'music')
	for fn in sorted(os.listdir(mdir)):
		text = open(os.path.join(mdir, fn)).read()
		if re.search(r'^Music_%s_Ch1::' % label, text, re.M):
			return os.path.join(mdir, fn), text
	raise KeyError('no source for Music_' + label)


# ---------------------------------------------------------------------------
# Song model: channels as lists of Lines with resolved label scopes

class Song:
	def __init__(self, label):
		self.label = label
		self.header = find_header(label)
		self.path, text = find_source(label)
		self.lines = parse_asm(text)
		# qualify labels: global scope tracking
		scope = None
		self.label_index = {}  # full label -> index in lines
		for i, l in enumerate(self.lines):
			if l.label:
				if l.local:
					full = scope + l.label
				else:
					scope = l.label
					full = l.label
				l.full = full
				self.label_index[full] = i
			l.scope = scope
		self.channel_start = {}
		for num, lab in self.header:
			self.channel_start[num] = self.label_index[lab]

	def resolve(self, line, target):
		if target.startswith('.'):
			return line.scope + target
		return target

	def channel_of_line(self):
		"""Map line index -> channel number (by textual region)."""
		starts = sorted((idx, num) for num, idx in self.channel_start.items())
		owner = {}
		for k, (idx, num) in enumerate(starts):
			end = starts[k + 1][0] if k + 1 < len(starts) else len(self.lines)
			for i in range(idx, end):
				owner[i] = num
		return owner


# ---------------------------------------------------------------------------
# Timing simulator (Gen 1 and PC have the same note timing model)

class ChanState:
	def __init__(self, num, pc):
		self.num = num
		self.pc = pc
		self.ret = None
		self.loop = 1
		self.speed = 12
		self.frac = 0
		self.delay = 0
		self.done = False
		self.jumps = []  # (frame, target index) of sound_loop 0 / sound_jump


def simulate(song, max_frames=60 * 60 * 6, tempo_override=None, record=None):
	"""Simulate the Gen 1 engine's timing.

	Returns a dict with the frame each channel first takes its infinite loop
	jump and the loop period; `record`, if a dict, receives
	line index -> list of (frame, channel, tempo) for each note/rest start.
	"""
	chans = [ChanState(num, song.channel_start[num]) for num, _ in song.header]
	tempo = 0x100
	lines = song.lines
	frame = 0
	visits = {}
	while frame < max_frames and not all(c.done for c in chans):
		for c in chans:
			if c.done:
				continue
			if c.delay > 1:
				c.delay -= 1
				continue
			# parse until a note or rest
			steps = 0
			while True:
				steps += 1
				if steps > 100000:
					raise RuntimeError('channel %d stuck' % c.num)
				l = lines[c.pc]
				if l.cmd is None:
					c.pc += 1
					continue
				cmd, a = l.cmd, l.args
				if cmd in ('note', 'drum_note', 'rest'):
					length = parse_int(a[-1])
					if record is not None:
						record.setdefault(c.pc, []).append((frame, c.num, tempo))
					t = tempo if tempo_override is None else tempo_override(c.pc, tempo)
					total = c.frac + (length * c.speed & 0xff) * t
					c.delay = (total >> 8) & 0xff
					c.frac = total & 0xff
					if c.delay == 0:
						c.delay = 256  # Gen 1 counter wraps
					c.pc += 1
					break
				elif cmd in ('note_type', 'drum_speed'):
					c.speed = parse_int(a[0])
				elif cmd == 'tempo':
					tempo = parse_int(a[0])
					for c2 in chans:
						c2.frac = 0
				elif cmd == 'sound_call':
					c.ret = c.pc + 1
					c.pc = song.label_index[song.resolve(l, a[0])]
					continue
				elif cmd == 'sound_ret':
					if c.ret is None:
						c.done = True
						c.delay = 0
						break
					c.pc, c.ret = c.ret, None
					continue
				elif cmd == 'sound_loop':
					n = parse_int(a[0])
					target = song.label_index[song.resolve(l, a[1])]
					if n == 0:
						c.jumps.append((frame, target))
						if len(c.jumps) >= 2:
							c.done = True
							break
						c.pc = target
						continue
					if c.loop < n:
						c.loop += 1
						c.pc = target
						continue
					c.loop = 1
				c.pc += 1
			if c.done:
				continue
		frame += 1
	res = {}
	for c in chans:
		if len(c.jumps) >= 2:
			res[c.num] = (c.jumps[0][0], c.jumps[1][0] - c.jumps[0][0])
		elif c.jumps:
			res[c.num] = (c.jumps[0][0], None)
		else:
			res[c.num] = (None, None)  # song ends
	res['frames'] = frame
	return res


# ---------------------------------------------------------------------------
# Conversion

def drum_plan(song, owner, chan):
	"""Choose drum kits for the noise channel. Returns (initial kit, needs_switching)."""
	used = set()
	for i, l in enumerate(song.lines):
		if owner.get(i) == chan and l.cmd == 'drum_note':
			used.add(parse_int(l.args[0]))
	for k in KIT_PREFERENCE:
		if used <= set(KITS[k]):
			return k, False, used
	return 0, True, used


def kit_for(instr, current):
	if current is not None and instr in KITS[current]:
		return current
	for k in KIT_PREFERENCE:
		if instr in KITS[k]:
			return k
	raise ValueError('no drum kit has Gen 1 instrument %d' % instr)


def tempo_rewrites(song):
	"""Find rests started under out-of-range tempos and the factor to apply."""
	record = {}
	simulate(song, record=record)
	scale = {}  # line index -> k
	for idx, starts in record.items():
		ks = set()
		for frame, chan, tempo in starts:
			if TEMPO_MIN <= tempo <= TEMPO_MAX:
				ks.add(1)
			else:
				ks.add(tempo_factor(tempo))
		if ks != {1}:
			if len(ks) != 1:
				raise ValueError('line %d plays under different tempos %s' % (idx, ks))
			scale[idx] = ks.pop()
	return scale


def called_regions(song):
	"""Line indices inside subroutines."""
	rep = set()
	for j, l in enumerate(song.lines):
		if l.cmd == 'sound_call':
			t = song.label_index[song.resolve(l, l.args[0])]
			k = t
			while k < len(song.lines) and song.lines[k].cmd != 'sound_ret':
				k += 1
			rep.update(range(t, k + 1))
	return rep


def tempo_factor(tempo):
	for k in range(2, 64):
		if tempo % k == 0 and TEMPO_MIN <= tempo // k <= TEMPO_MAX:
			return k
	raise ValueError('cannot rescale tempo %d' % tempo)


def convert(ylabel, pclabel, title, fname):
	song = Song(ylabel)
	owner = song.channel_of_line()
	scale = tempo_rewrites(song)
	old_prefix = 'Music_' + ylabel
	new_prefix = 'Music_' + pclabel

	def rename(s):
		return re.sub(r'\b%s(?=_|\b)' % re.escape(old_prefix), new_prefix, s)

	out = []
	out.append('; Pokémon Yellow - %s' % title)
	out.append('; Converted from pokeyellow %s' % os.path.relpath(song.path, YELLOW))
	out.append('; by utils/yellow/convert_music.py (generated; do not edit)')
	out.append('')
	out.append(new_prefix + ':')
	out.append('\tchannel_count %d' % len(song.header))
	for num, lab in song.header:
		out.append('\tchannel %d, %s' % (num, rename(lab)))
	for suffix, chans in VARIANTS.get(ylabel, {}).items():
		out.append('')
		out.append('%s%s:' % (new_prefix, suffix))
		out.append('\tchannel_count %d' % len(song.header))
		for num, lab in song.header:
			out.append('\tchannel %d, %s' % (num, rename(chans.get(num, lab))))

	# per-channel state for linear translations
	perfect = {}
	cur_note_type = {}
	repeated_calls = called_regions(song)
	label_perfect = {}
	kit_state = {}
	drum_info = {}
	for num, _ in song.header:
		if num == 4:
			drum_info[num] = drum_plan(song, owner, num)
	prev_blank = False

	# the noise flag is toggled once at the start of channel 4: a jump back
	# to that label would toggle it off again
	if 4 in song.channel_start:
		start4 = song.lines[song.channel_start[4]].full
		for l in song.lines:
			if l.cmd in ('sound_loop', 'sound_call') and song.resolve(l, l.args[-1]) == start4:
				raise ValueError('%s: jump to the start of channel 4' % ylabel)

	prev_cmd = None
	for i, l in enumerate(song.lines):
		chan = owner.get(i)
		if l.label:
			# a global label not reached by fall-through is an entry point:
			# channels start with perfect pitch off
			if not l.local and (prev_cmd is None or prev_cmd.cmd == 'sound_ret' or
					(prev_cmd.cmd == 'sound_loop' and parse_int(prev_cmd.args[0]) == 0)):
				perfect[chan] = False
			label_perfect[l.full] = perfect.get(chan, False)
			if not l.local:
				out.append('')
				out.append(rename(l.label) + ':')
				if chan == 4 and song.channel_start.get(4) == i:
					kit, switching, used = drum_info[4]
					out.append('\ttoggle_noise %d' % kit)
					kit_state[4] = kit
			else:
				out.append(l.label + ':')
				if chan == 4 and drum_info[4][1]:
					kit_state[4] = None  # unknown on entry
			continue
		if l.cmd is None:
			if l.comment:
				out.append('\t; ' + l.comment)
			continue
		cmd, a = l.cmd, l.args
		prev_cmd = l
		res = []
		if cmd == 'tempo':
			t = parse_int(a[0])
			if not TEMPO_MIN <= t <= TEMPO_MAX:
				k = tempo_factor(t)
				res.append('tempo %d ; Gen 1 tempo %d, rests scaled by %d' % (t // k, t, k))
			else:
				res.append('tempo %d' % t)
		elif cmd == 'rest':
			k = scale.get(i, 1)
			n = parse_int(a[0]) * k
			piece = 16
			if k > 1:
				speed = parse_int(cur_note_type[chan][0])
				piece = min(16, 255 // speed)
			while n > 0:
				res.append('rest %d' % min(n, piece))
				n -= piece
		elif cmd in ('note', 'drum_note') and scale.get(i, 1) > 1:
			# played under an out-of-range tempo: scale the note speed instead
			k = scale[i]
			nt = cur_note_type.get(chan)
			if nt is None:
				raise ValueError('%s: scaled note without known note_type (line %d)' % (ylabel, i + 1))
			speed = parse_int(nt[0])
			if parse_int(a[-1]) * speed * k > 255:
				raise ValueError('%s: cannot scale note at line %d' % (ylabel, i + 1))
			if chan == 4:
				res.append('drum_speed %d ; tempo scaled' % (speed * k))
			else:
				res.append('note_type %s ; tempo scaled' % ', '.join([str(speed * k)] + nt[1:]))
			if cmd == 'drum_note':
				raise ValueError('scaled drum notes not supported')
			res.append('note %s' % ', '.join(a))
			if chan == 4:
				res.append('drum_speed %d' % speed)
			else:
				res.append('note_type %s' % ', '.join(nt))
		elif cmd == 'drum_speed':
			cur_note_type[chan] = list(a)
			res.append('drum_speed %s' % a[0])
		elif cmd in ('note', 'octave', 'duty_cycle', 'duty_cycle_pattern', 'volume',
				'vibrato', 'pitch_sweep', 'sound_ret'):
			res.append('%s %s' % (cmd, ', '.join(a)) if a else cmd)
		elif cmd == 'note_type':
			cur_note_type[chan] = list(a)
			if chan == 3 and len(a) == 3:
				w = parse_int(a[2])
				if w not in WAVES:
					raise ValueError('unknown wave %d' % w)
				res.append('note_type %s, %s, %d' % (a[0], a[1], WAVES[w]))
			elif chan == 4:
				res.append('drum_speed %s' % a[0])
			else:
				res.append('note_type %s' % ', '.join(a))
		elif cmd == 'toggle_perfect_pitch':
			if i in repeated_calls:
				warn('%s: toggle_perfect_pitch in a subroutine (line %d); translated linearly' % (ylabel, i + 1))
			perfect[chan] = not perfect.get(chan, False)
			res.append('pitch_offset %d' % (1 if perfect[chan] else 0))
		elif cmd == 'drum_note':
			instr = parse_int(a[0])
			kit = kit_state.get(4)
			need = kit_for(instr, kit)
			if need != kit:
				# switch kits without toggling noise off (= PC's noisesampleset)
				res.append('db noisesampleset_cmd, %d ; drum kit' % need)
				kit_state[4] = need
			res.append('drum_note %d, %s' % (KITS[need][instr], a[1]))
		elif cmd == 'pitch_slide':
			length, octv, pitch = a
			if pitch == 'B_':
				res.append('db pitch_slide_cmd, %s - 1, (8 - %s) << 4 | B_ ; pitch_slide %s' %
					(length, octv, ', '.join(a)))
			else:
				res.append('pitch_slide %s' % ', '.join(a))
		elif cmd == 'sound_call':
			res.append('sound_call %s' % rename(a[0]))
		elif cmd == 'sound_loop':
			n = parse_int(a[0])
			tgt = song.resolve(l, a[1])
			if label_perfect.get(tgt, perfect.get(chan, False)) != perfect.get(chan, False):
				warn('%s: perfect pitch differs across loop to %s (line %d)' % (ylabel, a[1], i + 1))
			if n == 0:
				res.append('sound_jump %s' % rename(a[1]))
			else:
				res.append('sound_loop %d, %s' % (n, rename(a[1])))
		elif cmd in ('stereo_panning', 'execute_music', 'unknownmusic0xef'):
			warn('%s: dropped %s' % (ylabel, cmd))
			res.append('; %s %s (dropped)' % (cmd, ', '.join(a)))
		else:
			raise ValueError('%s: unhandled command %s' % (ylabel, cmd))
		for r in res:
			out.append('\t' + r + (' ; ' + l.comment if l.comment else ''))

	text = '\n'.join(out) + '\n'
	text = re.sub(r'\n\n\n+', '\n\n', text)
	return song, text


def main():
	global OUT_DIR
	ap = argparse.ArgumentParser(description=__doc__.split('\n\n')[0])
	ap.add_argument('songs', nargs='*', help='Yellow song labels (default: all in SONGS)')
	ap.add_argument('--validate', action='store_true',
		help='also convert VALIDATION_SONGS (to a scratch dir) for diffing against hand ports')
	ap.add_argument('--out', default=OUT_DIR)
	ap.add_argument('--check', action='store_true', help='print simulated loop timings')
	args = ap.parse_args()
	table = OrderedDict(SONGS)
	if args.validate:
		table.update(VALIDATION_SONGS)
	names = args.songs or list(table)
	os.makedirs(args.out, exist_ok=True)
	for name in names:
		pclabel, fname, title = table[name]
		song, text = convert(name, pclabel, title, fname)
		path = os.path.join(args.out, fname + '.asm')
		with open(path, 'w') as f:
			f.write(text)
		if args.check:
			r = simulate(song)
			print('%-18s %s' % (name, {k: v for k, v in r.items()}))
		else:
			print('wrote', os.path.relpath(path, REPO))


if __name__ == '__main__':
	main()
