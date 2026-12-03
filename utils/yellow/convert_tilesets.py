#!/usr/bin/env python3
"""Convert pokeyellow's tilesets into Polished Crystal tilesets.

Re-runnable: reads /home/user/pokeyellow (or $POKEYELLOW) and regenerates

  gfx/tilesets/gen1/*.png                      tile graphics (Yellow tiles $00-$5f -> VRAM0 $00-$5f)
  gfx/tilesets/animations/{water,flower}_gen1.png  animation frames
  data/tilesets/gen1/*_metatiles.bin           blocksets (.bst, unchanged layout)
  data/tilesets/gen1/*_attributes.bin          palette slot per tile from data/gbc/map_palette_assignments.asm
  data/tilesets/gen1/*_collision.asm           tilecoll quadrants from Yellow's collision data
  data/tilesets/gen1/tilesets.asm              ROM sections (INCLUDEd by data/tilesets.asm)
  data/tilesets/gen1/tileset_table.asm         `tileset` table entries (INCLUDEd by data/tilesets.asm)
  data/tilesets/gen1/tileset_anims.asm         tile animation tables (INCLUDEd by data/tileset_anims.asm)
  constants/gen1_tileset_constants.asm         TILESET_GEN1_* (INCLUDEd by constants/tileset_constants.asm)
  data/maps/gen1_special_bg_pals.asm           special_bg_pal entries (INCLUDEd by data/maps/palettes.asm)
  data/maps/gen1_palettes.asm                  palette data (INCLUDEd by data/maps/palettes.asm)
  utils/yellow/tileset_map.json                Yellow tileset const -> PC tileset const
  utils/yellow/tileset_info.json               extra data for the map importer (see docs/yellow/tilesets.md)

Usage: python3 utils/yellow/convert_tilesets.py [-v]
"""

import json
import os
import shutil
import sys
from collections import Counter, defaultdict

import numpy as np

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import gen1_tileset_data as Y  # noqa: E402

ROOT = os.path.abspath(os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..'))
VERBOSE = '-v' in sys.argv

NUM_YELLOW_TILES = 0x60

DIRS = {'DOWN': (0, 1), 'UP': (0, -1), 'LEFT': (-1, 0), 'RIGHT': (1, 0)}
OPPOSITE = {'DOWN': 'UP', 'UP': 'DOWN', 'LEFT': 'RIGHT', 'RIGHT': 'LEFT'}

# Side-wall combinations PC can express (constants/collision_constants.asm).
SIDE_WALLS = {
	frozenset(['RIGHT']): 'RIGHT_WALL',
	frozenset(['LEFT']): 'LEFT_WALL',
	frozenset(['UP']): 'TOP_WALL',
	frozenset(['DOWN']): 'BOTTOM_WALL',
	frozenset(['DOWN', 'RIGHT']): 'BOTTOM_RIGHT_WALL',
	frozenset(['DOWN', 'LEFT']): 'BOTTOM_LEFT_WALL',
	frozenset(['UP', 'RIGHT']): 'TOP_RIGHT_WALL',
	frozenset(['UP', 'LEFT']): 'TOP_LEFT_WALL',
}

# Gen 1 collision for a 16x16 square is decided by its bottom-left 8x8 tile.
QUAD_TILE = [4, 6, 12, 14]  # index into the 4x4 block for quadrants TL, TR, BL, BR

BOOKSHELF_COLL = {
	'BookOrSculptureText': 'BOOKSHELF',
	'TownMapText': 'TOWN_MAP',
	'PokemonStuffText': 'MART_SHELF',
	# ElevatorText and IndigoPlateauStatues need map-specific text: plain walls.
}

STD_PAL_ORDER = {
	'OUTDOOR': ['GRAY', 'RED', 'GREEN', 'BLUE', 'YELLOW', 'BROWN', 'ROOF'],
	'INDOOR': ['GRAY', 'RED', 'GREEN', 'BLUE', 'YELLOW', 'BROWN', 'LIGHT_BLUE'],
	'CAVE': ['GRAY', 'RED', 'GREEN', 'BLUE', 'YELLOW', 'BROWN', 'LIGHT_BLUE'],
}

TIMES = ['morn', 'day', 'nite', 'eve']

# Yellow's caves always use the dark CAVE_* palettes: no time of day.
SINGLE_PAL_TILESETS = {'CAVERN'}


def camel(const):
	return ''.join(w.capitalize() for w in const.lower().split('_'))


def pc_const(const):
	return 'TILESET_GEN1_' + const


def pc_label(const):
	return 'TilesetGen1' + camel(const)


def rel(path):
	return os.path.relpath(path, ROOT)


def write(path, data, mode='w'):
	full = os.path.join(ROOT, path)
	os.makedirs(os.path.dirname(full), exist_ok=True)
	if 'b' in mode:
		with open(full, mode) as f:
			f.write(data)
	else:
		with open(full, mode, encoding='utf-8', newline='\n') as f:
			f.write(data)


def log(*args):
	if VERBOSE:
		print(*args)


# ---------------------------------------------------------------- palettes

def read_pc_bg_pals():
	"""Return {time: [8 palettes of 4 (r,g,b)]} for morn/day/nite/eve/indoor."""
	import re
	text = open(os.path.join(ROOT, 'gfx/tilesets/bg_tiles.pal')).read()
	text = text.split('else')[0]
	result = {}
	cur = None
	for line in text.splitlines():
		m = re.match(r';\s*(morn|day|nite|eve|indoor)\s*$', line.strip())
		if m:
			cur = result.setdefault(m.group(1), [])
			continue
		m = re.match(r'RGB\s+(.*?)(;.*)?$', line.strip())
		if m and cur is not None:
			v = [int(x) for x in m.group(1).replace(' ', '').split(',') if x]
			cur.append([tuple(v[i:i + 3]) for i in range(0, 12, 3)])
	return result


def fit_time_transforms(pc):
	"""Least-squares affine RGB transforms day -> morn/nite/eve from PC's own
	outdoor palettes (gray, red, green, water, brown, roof; yellow is a lamp
	color at night and text is fixed, so they are left out)."""
	transforms = {}
	slots = [0, 1, 2, 3, 5, 6]
	for t in ('morn', 'nite', 'eve'):
		src, dst = [], []
		for s in slots:
			for c in range(4):
				src.append(list(pc['day'][s][c]) + [1])
				dst.append(pc[t][s][c])
		a, *_ = np.linalg.lstsq(np.array(src, float), np.array(dst, float), rcond=None)
		transforms[t] = a
	return transforms


def apply_transform(a, color):
	v = np.array(list(color) + [1], float) @ a
	return tuple(int(min(31, max(0, round(x)))) for x in v)


# ---------------------------------------------------------------- main conversion

class Converter:
	def __init__(self):
		self.headers = Y.tileset_headers()
		self.consts = [h['const'] for h in self.headers]
		self.coll = Y.coll_lists()
		self.doors = Y.door_tiles()
		self.warps = Y.warp_tiles()
		self.ledges = Y.ledge_tiles()
		self.pairs = Y.pair_collisions()
		self.pads = Y.warp_pads_holes()
		self.carpets = Y.warp_carpet_tiles()
		self.water = Y.water_tilesets()
		self.books = Y.bookshelf_tiles()
		self.edge_rules = Y.edge_warp_rules()
		self.pals = Y.map_palettes()
		self.pal_sets = Y.map_palette_sets()
		self.assign = Y.map_palette_assignments()
		self.maps = Y.maps()
		self.blocksets = {h['bst']: Y.read_bst(h['bst']) for h in self.headers}
		self.report = defaultdict(list)

	# --- helpers

	def header(self, const):
		return self.headers[self.consts.index(const)]

	def blocks(self, const):
		return self.blocksets[self.header(const)['bst']]

	def stem(self, path):
		return os.path.splitext(os.path.basename(path))[0]

	def walkable(self, const, tile):
		h = self.header(const)
		return tile in self.coll[h['name']] or self.is_water(const, tile)

	def is_water(self, const, tile):
		if const not in self.water['tilesets']:
			return False
		if tile == self.water['water']:
			return True
		return const not in self.water['no_shore'] and tile in self.water['shore']

	# --- graphics

	def convert_graphics(self):
		self.gfx_stems = {}
		for h in self.headers:
			stem = self.stem(h['gfx'])
			self.gfx_stems[h['const']] = stem
			dst = os.path.join(ROOT, 'gfx/tilesets/gen1', stem + '.png')
			os.makedirs(os.path.dirname(dst), exist_ok=True)
			shutil.copyfile(Y.ypath(h['gfx']), dst)
		self.convert_animations()

	def convert_animations(self):
		from PIL import Image
		water_src = None
		for h in self.headers:
			if h['const'] == 'OVERWORLD':
				water_src = Y.read_tiles_png(h['gfx'])[self.water['water']]
		# hMovingBGTilesCounter2 = 0..7: each update rotates the water tile's
		# pixels right (counter & 4 == 0) or left; the resulting offsets from
		# the base tile per counter value are:
		offsets = [0, 1, 2, 3, 2, 1, 0, -1]
		frames = []
		for off in offsets:
			t = []
			for y in range(8):
				row = water_src[y * 8:y * 8 + 8]
				t += [row[(x - off) % 8] for x in range(8)]
			frames.append(t)
		self.save_frames(frames, 'gfx/tilesets/animations/water_gen1.png')
		# Flower: counter2 & 3 = 0, 1 -> flower1, 2 -> flower2, 3 -> flower3
		fl = [Y.read_tiles_png('gfx/tilesets/flower/flower%d.png' % i)[0] for i in (1, 2, 3)]
		self.save_frames([fl[0], fl[0], fl[1], fl[2]], 'gfx/tilesets/animations/flower_gen1.png')

	def save_frames(self, frames, path):
		from PIL import Image
		im = Image.new('L', (8, 8 * len(frames)))
		px = im.load()
		shades = [255, 170, 85, 0]
		for i, t in enumerate(frames):
			for y in range(8):
				for x in range(8):
					px[x, i * 8 + y] = shades[t[y * 8 + x]]
		full = os.path.join(ROOT, path)
		im.save(full)

	# --- metatiles

	def all_blocks(self, const):
		"""The Yellow blockset plus the variant blocks appended by build_variants."""
		bst = self.blocks(const)
		stem = self.stem(self.header(const)['bst'])
		return bst + [bst[block] for _c, block, _q in self.variants.get(stem, [])]

	def metatiles(self, const):
		out = bytearray()
		bad = 0
		for b in self.all_blocks(const):
			for t in b:
				if t >= NUM_YELLOW_TILES:
					bad += 1
					t = 0
				out.append(t)
		return bytes(out), bad

	# --- palettes / attributes

	def used_tiles(self, const):
		return {t for b in self.blocks(const) for t in b if t < NUM_YELLOW_TILES}

	def palette_plan(self, const):
		"""Return (slot map Yellow slot -> PC slot, [7 palette names or color lists])."""
		assign = self.assign[const]
		names = list(self.pal_sets[const])
		used = Counter(assign[t] for t in self.used_tiles(const))
		slot_map = {s: s for s in range(7)}
		pc_pals = [names[s] for s in range(7)]
		if used[7]:
			free = [s for s in range(7) if not used[s]]
			if free:
				slot_map[7] = free[0]
				pc_pals[free[0]] = names[7]
			else:
				target = self.pals[names[7]]
				best = min(range(7), key=lambda s: sum(
					sum((a - b) ** 2 for a, b in zip(c1, c2)) for c1, c2 in zip(self.pals[names[s]], target)))
				slot_map[7] = best
				self.report['palette'].append(
					'%s: no free BG slot for Yellow palette 7 (%s); its %d tiles use slot %d (%s)' %
					(const, names[7], used[7], best, names[best]))
		return slot_map, pc_pals

	def attributes(self, const):
		slot_map, _ = self.palette_plan(const)
		assign = self.assign[const]
		out = bytearray()
		for b in self.all_blocks(const):
			for t in b:
				out.append(slot_map[assign[t]] if t < NUM_YELLOW_TILES else 0)
		return bytes(out)

	def time_palettes(self, const, pc, transforms):
		"""Return {time: [7 palettes]} for a TIMEOFDAY special palette."""
		_, names = self.palette_plan(const)
		indoor = self.pal_sets[const][0].startswith('INDOOR')
		result = {t: [] for t in TIMES}
		for slot, name in enumerate(names):
			day = self.pals[name]
			if name == 'INDOOR_' + STD_PAL_ORDER['INDOOR'][slot]:
				# like PC's own indoor maps: indoor colors by day, the
				# outdoor nite/eve palettes of the same slot at night
				std = {'morn': day, 'day': day, 'nite': pc['nite'][slot], 'eve': pc['eve'][slot]}
			elif name == 'OUTDOOR_' + STD_PAL_ORDER['OUTDOOR'][slot] and [tuple(c) for c in day] == pc['day'][slot]:
				std = {t: pc[t][slot] for t in TIMES}
			else:
				std = None
			for t in TIMES:
				if std is not None:
					pal = std[t]
				elif t == 'day' or (t == 'morn' and indoor):
					pal = day
				else:
					pal = [apply_transform(transforms[t], c) for c in day]
				result[t].append(pal)
		return result

	# --- collision

	def base_collision(self, const, tile):
		h = self.header(const)
		name = h['name']
		pad = {t: kind for ts, t, kind in self.pads if ts == const}
		if tile in self.doors.get(const, []):
			return 'DOOR'
		if tile in pad:
			return 'WARP_PANEL' if pad[tile] == 1 else 'HOLE'
		if tile in self.warps[const]:
			return 'LADDER'
		if const == 'OVERWORLD':  # LedgeTiles only apply to the overworld tileset
			for facing, _stand, ledge, _ in self.ledges:
				if tile == ledge:
					return 'LEDGE_' + facing
		if self.is_water(const, tile):
			return 'WATER'
		if h['grass'] is not None and tile == h['grass']:
			return 'TALL_GRASS'
		if tile in h['counters']:
			return 'COUNTER'
		for ts, t, text in self.books:
			if ts == const and t == tile and text in BOOKSHELF_COLL:
				return BOOKSHELF_COLL[text]
		if tile in self.coll[name]:
			return 'FLOOR'
		return 'WALL'

	def map_square_tile(self, m, blocks, bst, x, y):
		"""Bottom-left tile of 16x16 square (x, y); outside the map -> border block."""
		w, h = m['width'], m['height']
		if 0 <= x < 2 * w and 0 <= y < 2 * h:
			block = blocks[(y // 2) * w + x // 2]
		else:
			block = m['border']
		q = (y % 2) * 2 + (x % 2)
		return bst[block][QUAD_TILE[q]], block, q

	def warp_direction(self, m, blocks, bst, x, y):
		"""Directions in which the player must face to take a non-tile warp at (x, y)."""
		dirs = []
		w, h = m['width'], m['height']
		const = m['tileset']
		if m['const'] not in set(self.edge_rules['edge_maps']) and (
				m['const'] in set(self.edge_rules['front_maps']) or const in set(self.edge_rules['front_tilesets'])):
			# IsWarpTileInFrontOfPlayer
			for d, (dx, dy) in DIRS.items():
				t2, _, _ = self.map_square_tile(m, blocks, bst, x + dx, y + dy)
				if t2 in self.carpets[d]:
					dirs.append(d)
		else:
			# IsPlayerFacingEdgeOfMap
			if y == 2 * h - 1:
				dirs.append('DOWN')
			if y == 0:
				dirs.append('UP')
			if x == 0:
				dirs.append('LEFT')
			if x == 2 * w - 1:
				dirs.append('RIGHT')
		if len(dirs) > 1:
			# PC carpets take one direction: prefer the one the player walks
			# in from a walkable square behind it
			def from_floor(d):
				dx, dy = DIRS[OPPOSITE[d]]
				nx, ny = x + dx, y + dy
				if not (0 <= nx < 2 * w and 0 <= ny < 2 * h):
					return False
				return self.walkable(const, self.map_square_tile(m, blocks, bst, nx, ny)[0])
			dirs.sort(key=lambda d: not from_floor(d))
		return dirs

	def reachable(self, m, blocks, bst, pairs):
		"""Squares the player can reach in a map from its warps and connections,
		obeying Gen 1 tile-pair (elevation) collisions."""
		const = m['tileset']
		w, h = 2 * m['width'], 2 * m['height']
		seeds = [(x, y) for x, y, _, _ in m['warps'] if 0 <= x < w and 0 <= y < h]
		if Y.read('data/maps/headers', m['label'] + '.asm').count('connection'):
			seeds += [(x, y) for x in range(w) for y in range(h) if x in (0, w - 1) or y in (0, h - 1)]
		seen = set()
		stack = [s for s in seeds if self.walkable(const, self.map_square_tile(m, blocks, bst, *s)[0])]
		while stack:
			x, y = stack.pop()
			if (x, y) in seen:
				continue
			seen.add((x, y))
			t = self.map_square_tile(m, blocks, bst, x, y)[0]
			for dx, dy in DIRS.values():
				nx, ny = x + dx, y + dy
				if not (0 <= nx < w and 0 <= ny < h) or (nx, ny) in seen:
					continue
				t2 = self.map_square_tile(m, blocks, bst, nx, ny)[0]
				if self.walkable(const, t2) and (t, t2) not in pairs:
					stack.append((nx, ny))
		return seen

	def analyze_maps(self):
		"""Collect, per map, the collision Yellow's engine effectively gives each
		square beyond the per-tile rules: directional (edge) warps and elevation
		(tile pair) boundaries."""
		self.block_use = defaultdict(set)  # const -> blocks used by maps
		self.overrides = {}  # map label -> {(bx, by): {q: coll or ('SIDES', set)}}
		self.pair_reach = defaultdict(bool)  # (const, block, q) -> ever reachable
		self.pair_seen = set()
		self.wall_instances = []  # (map, (x, y), side, (x2, y2), side2)
		self.wall_harm = defaultdict(Counter)  # (const, block, q) -> Counter(side)
		pairs_all = defaultdict(set)
		self.pair_tiles = defaultdict(set)
		for kind in ('land', 'water'):
			for ts, a, b in self.pairs.get(kind, []):
				pairs_all[ts] |= {(a, b), (b, a)}
				if kind == 'land':
					self.pair_tiles[ts] |= {a, b}
		for m in self.maps:
			const = m['tileset']
			bst = self.blocks(const)
			blocks = Y.read_blocks(m)
			self.block_use[const].update(blocks)
			w, h = m['width'], m['height']
			ov = self.overrides.setdefault(m['label'], {})
			for x, y, dest, _n in m['warps']:
				t, block, q = self.map_square_tile(m, blocks, bst, x, y)
				base = self.base_collision(const, t)
				if base in ('DOOR', 'LADDER', 'HOLE', 'WARP_PANEL'):
					continue
				dirs = self.warp_direction(m, blocks, bst, x, y)
				if not dirs:
					self.report['warps'].append(
						'%s warp (%d,%d) -> %s on tile $%02x (%s): not a warp tile and no facing direction '
						'triggers it in Yellow' % (m['label'], x, y, dest, t, base))
					continue
				if len(dirs) > 1:
					self.report['warps'].append('%s warp (%d,%d): directions %s, using %s' % (m['label'], x, y, dirs, dirs[0]))
				if base != 'FLOOR':
					self.report['warps'].append('%s warp (%d,%d) %s on a %s square: kept %s' % (
						m['label'], x, y, dirs[0], base, base))
					continue
				ov.setdefault((x // 2, y // 2), {})[q] = 'WARP_CARPET_' + dirs[0]
			if const not in pairs_all:
				continue
			pairs = pairs_all[const]
			reach = self.reachable(m, blocks, bst, pairs)
			W, H = 2 * w, 2 * h
			for y in range(H):
				for x in range(W):
					t, block, q = self.map_square_tile(m, blocks, bst, x, y)
					key = (const, block, q)
					if t in self.pair_tiles[const]:
						self.pair_seen.add(key)
						if (x, y) in reach:
							self.pair_reach[key] = True
					if (x, y) not in reach:
						continue
					for d, (dx, dy) in DIRS.items():
						nx, ny = x + dx, y + dy
						if not (0 <= nx < W and 0 <= ny < H) or (nx, ny) not in reach:
							continue
						t2 = self.map_square_tile(m, blocks, bst, nx, ny)[0]
						if (t, t2) in pairs:
							if d in ('RIGHT', 'DOWN') and self.walkable(const, t2):
								self.wall_instances.append((m, (x, y), d, (nx, ny), OPPOSITE[d]))
						elif self.walkable(const, t2):
							self.wall_harm[key][d] += 1

	def choose_walls(self):
		"""Elevation boundaries -> side walls. A side wall goes on a block
		quadrant itself when that never blocks a legal Yellow move; otherwise only
		on the map squares that need it (a variant block, see build_variants).
		Pair tiles never reachable in any Yellow map become plain walls."""
		self.generic_walls = defaultdict(set)  # (const, block, q) -> sides
		pending = []
		for m, a, da, b, db in self.wall_instances:
			const = m['tileset']
			bst = self.blocks(const)
			blocks = Y.read_blocks(m)
			ka = (const,) + self.map_square_tile(m, blocks, bst, *a)[1:]
			kb = (const,) + self.map_square_tile(m, blocks, bst, *b)[1:]
			if da in self.generic_walls[ka] or db in self.generic_walls[kb]:
				continue
			for k, d in ((ka, da), (kb, db)):
				t = bst[k[1]][QUAD_TILE[k[2]]]
				if (not self.wall_harm[k][d] and self.base_collision(const, t) == 'FLOOR'
						and frozenset(self.generic_walls[k] | {d}) in SIDE_WALLS):
					self.generic_walls[k].add(d)
					break
			else:
				pending.append((m, a, da, b, db, ka, kb))
		# per-square walls for the rest
		bad = Counter()
		for m, a, da, b, db, ka, kb in pending:
			if da in self.generic_walls[ka] or db in self.generic_walls[kb]:
				continue
			const = m['tileset']
			ov = self.overrides[m['label']]
			done = False
			for (x, y), d, k in ((a, da, ka), (b, db, kb)):
				t = self.blocks(const)[k[1]][QUAD_TILE[k[2]]]
				if self.base_collision(const, t) not in ('FLOOR', 'TALL_GRASS'):
					continue
				cur = ov.setdefault((x // 2, y // 2), {}).get(k[2])
				if isinstance(cur, str):
					continue  # a carpet
				sides = set(cur[1]) if cur else set(self.generic_walls[k])
				if frozenset(sides | {d}) in SIDE_WALLS:
					ov[(x // 2, y // 2)][k[2]] = ('SIDES', sides | {d})
					if self.base_collision(const, t) == 'TALL_GRASS':
						self.report['elevation'].append('%s (%d,%d): tall grass square became a side wall' % (
							m['label'], x, y))
					done = True
					break
			if not done:
				bad[m['label']] += 1
		for label, n in sorted(bad.items()):
			self.report['elevation'].append(
				'%s: %d elevation boundaries need walls on opposite sides of one square; left open' % (label, n))

	def generic_collision(self, const, block):
		b = self.blocks(const)[block]
		quads = []
		for q in range(4):
			t = b[QUAD_TILE[q]] if b[QUAD_TILE[q]] < NUM_YELLOW_TILES else 0
			c = self.base_collision(const, t)
			key = (const, block, q)
			if key in self.pair_seen and not self.pair_reach[key] and c == 'FLOOR':
				c = 'WALL'  # elevated ground the player can never reach in Yellow
			elif self.generic_walls.get(key) and c == 'FLOOR':
				c = SIDE_WALLS[frozenset(self.generic_walls[key])]
			quads.append(c)
		return quads

	def build_variants(self):
		"""Blocks whose collision must differ per map square (directional warps,
		some elevation walls) get copies appended to the blockset; maps using
		them are patched (tileset_info.json block_patches)."""
		self.variants = defaultdict(list)  # bst stem -> [(const, orig block, quads)]
		self.patches = defaultdict(list)  # map label -> [(bx, by, new block)]
		index = {}
		for m in self.maps:
			const = m['tileset']
			stem = self.stem(self.header(const)['bst'])
			blocks = Y.read_blocks(m)
			for (bx, by), qs in sorted(self.overrides.get(m['label'], {}).items()):
				if not qs:
					continue
				block = blocks[by * m['width'] + bx]
				quads = self.generic_collision(const, block)
				for q, c in qs.items():
					quads[q] = c if isinstance(c, str) else SIDE_WALLS[frozenset(c[1])]
				if quads == self.generic_collision(const, block):
					continue
				key = (const, block, tuple(quads))
				if key not in index:
					index[key] = len(self.blocks(const)) + len(self.variants[stem])
					self.variants[stem].append(key)
				self.patches[m['label']].append((bx, by, index[key]))
		for stem, vs in self.variants.items():
			n = len(self.blocksets[[h['bst'] for h in self.headers if self.stem(h['bst']) == stem][0]]) + len(vs)
			assert n <= 256, (stem, n)

	def collision(self, const):
		stem = self.stem(self.header(const)['bst'])
		lines = []
		n = len(self.blocks(const))
		for i in range(n):
			lines.append('\ttilecoll %s ; %02x\n' % (', '.join(self.generic_collision(const, i)), i))
		for j, (vconst, block, quads) in enumerate(self.variants.get(stem, [])):
			if vconst != const:
				quads = self.generic_collision(const, block)
			lines.append('\ttilecoll %s ; %02x (variant of $%02x)\n' % (', '.join(quads), n + j, block))
		return ''.join(lines)

	# --- output

	def run(self):
		self.convert_graphics()
		self.analyze_maps()
		self.choose_walls()
		self.build_variants()
		pc = read_pc_bg_pals()
		transforms = fit_time_transforms(pc)

		consts_asm = ['; Generated by utils/yellow/convert_tilesets.py from pokeyellow; do not edit.\n',
			'; Gen 1 (Pokemon Yellow) tilesets, one per pokeyellow tileset constant.\n']
		table_asm = ['; Generated by utils/yellow/convert_tilesets.py; do not edit.\n']
		sections = ['; Generated by utils/yellow/convert_tilesets.py from pokeyellow; do not edit.\n\n']
		special_entries = ['; Generated by utils/yellow/convert_tilesets.py; do not edit.\n']
		pal_data = ['; Generated by utils/yellow/convert_tilesets.py from pokeyellow\'s\n',
			'; data/gbc/map_palettes.asm and map_palette_sets.asm; do not edit.\n']
		anims = ['; Generated by utils/yellow/convert_tilesets.py; do not edit.\n\n']

		# graphics sections: one per Yellow graphics file
		by_gfx = defaultdict(list)
		for c in self.consts:
			by_gfx[self.gfx_stems[c]].append(c)
		for stem, cs in by_gfx.items():
			sections.append('SECTION "Tileset Graphics - gen1 %s", ROMX\n\n' % stem.replace('_', ' '))
			for c in cs[:-1]:
				sections.append('%sGFX0::\n' % pc_label(c))
			sections.append('%sGFX0:: INCBIN "gfx/tilesets/gen1/%s.2bpp.lzp"\n\n\n' % (pc_label(cs[-1]), stem))

		# data sections: one per blockset, holding metatiles + distinct attrs/colls
		by_bst = defaultdict(list)
		for c in self.consts:
			by_bst[self.stem(self.header(c)['bst'])].append(c)
		self.file_map = {}
		for stem, cs in by_bst.items():
			meta, bad = self.metatiles(cs[0])
			if bad:
				unused = [i for i, b in enumerate(self.blocks(cs[0])) if max(b) >= NUM_YELLOW_TILES]
				self.report['metatiles'].append(
					'%s.bst: %d tile ids >= $60 (font tiles) in blocks %s, replaced by $00; '
					'no Yellow map uses these blocks' % (stem, bad, ' '.join('$%02x' % i for i in unused)))
				for c in cs:
					assert not (set(unused) & self.block_use[c]), (c, unused)
			write('data/tilesets/gen1/%s_metatiles.bin' % stem, meta, 'wb')
			lines = ['SECTION "Tileset Data - gen1 %s", ROMX\n\n' % stem.replace('_', ' ')]
			for c in cs[:-1]:
				lines.append('%sMeta::\n' % pc_label(c))
			lines.append('%sMeta:: INCBIN "data/tilesets/gen1/%s_metatiles.bin.lzp"\n' % (pc_label(cs[-1]), stem))
			attrs = {}
			colls = {}
			for c in cs:
				attrs.setdefault(self.attributes(c), []).append(c)
				colls.setdefault(self.collision(c), []).append(c)
			for kind, ext, groups in (('Attr', 'attributes', attrs), ('Coll', 'collision', colls)):
				for data, group in groups.items():
					fname = '%s_%s' % (stem if len(groups) == 1 else group[0].lower(), ext)
					if kind == 'Attr':
						write('data/tilesets/gen1/%s.bin' % fname, data, 'wb')
					else:
						write('data/tilesets/gen1/%s.asm' % fname, data)
					for c in group:
						self.file_map.setdefault(c, {})[ext] = 'data/tilesets/gen1/%s.%s' % (fname, 'bin' if kind == 'Attr' else 'asm')
					for c in group[:-1]:
						lines.append('%s%s::\n' % (pc_label(c), kind))
					lines.append('%s%s:: INCBIN "data/tilesets/gen1/%s.bin.lzp"\n' % (pc_label(group[-1]), kind, fname))
			sections.append(''.join(lines) + '\n\n')
			for c in cs:
				self.file_map[c]['metatiles'] = 'data/tilesets/gen1/%s_metatiles.bin' % stem
				self.file_map[c]['gfx'] = 'gfx/tilesets/gen1/%s.png' % self.gfx_stems[c]

		sections.append('SECTION "Tileset Graphics - gen1 empty", ROMX\n\n')
		for c in self.consts:
			sections.append('%sGFX1::\n%sGFX2::\n' % (pc_label(c), pc_label(c)))
		sections.append('\tdb $ff ; empty compressed data: nothing is loaded\n')

		# constants and table
		for c in self.consts:
			consts_asm.append('\tconst %s\n' % pc_const(c))
			table_asm.append('\ttileset %s\n' % pc_label(c))

		# animations
		anim_groups = defaultdict(list)
		for h in self.headers:
			anim_groups[h['anim']].append(h['const'])
		anim_frames = {
			'TILEANIM_WATER_FLOWER': ['AnimateGen1WaterTile,             $0:14', 'DoNothing', 'DoNothing', 'DoNothing',
				'DoNothing', 'AnimateGen1FlowerTile,            $0:03', 'DoNothing', 'DoNothing',
				'StandingTileFrame8', 'DoneTileAnimation'],
			'TILEANIM_WATER': ['AnimateGen1WaterTile,             $0:14', 'DoNothing', 'DoNothing', 'DoNothing',
				'DoNothing', 'DoNothing', 'DoNothing', 'DoNothing', 'StandingTileFrame8', 'DoneTileAnimation'],
			'TILEANIM_NONE': ['DoNothing', 'DoneTileAnimation'],
		}
		for kind in ('TILEANIM_WATER_FLOWER', 'TILEANIM_WATER', 'TILEANIM_NONE'):
			for c in anim_groups[kind]:
				anims.append('%sAnim::\n' % pc_label(c))
			for f in anim_frames[kind]:
				anims.append('\ttileframe %s\n' % f)
			anims.append('\n')

		# palettes
		pal_labels = {}
		self.pal_choice = {}
		for c in self.consts:
			if c in SINGLE_PAL_TILESETS:
				_, names = self.palette_plan(c)
				pals = {'single': [self.pals[n] for n in names]}
				kind = 'SINGLE'
			else:
				pals = self.time_palettes(c, pc, transforms)
				kind = 'TIMEOFDAY'
			key = json.dumps(pals)
			if key not in pal_labels:
				label = 'Gen1%sPalette' % camel(c)
				pal_labels[key] = label
				pal_data.append('\n%s:\nif !DEF(MONOCHROME)\n' % label)
				for t, ps in pals.items():
					pal_data.append('; %s\n' % t)
					for p in ps:
						pal_data.append('\tRGB %s\n' % ', '.join('%02d,%02d,%02d' % col for col in p))
				pal_data.append('else\n')
				for t in pals:
					mono = {'nite': 'MONOCHROME_RGB_FOUR_NIGHT', 'eve': 'MONOCHROME_RGB_FOUR_EVE'}.get(t, 'MONOCHROME_RGB_FOUR')
					pal_data.append('rept 7\n\t%s\nendr\n' % mono)
				pal_data.append('endc\n')
			label = pal_labels[key]
			self.pal_choice[c] = '%s (%s)' % (label, kind)
			special_entries.append('\tspecial_bg_pal tileset,  %-32s %-12s GRAY,   7, %s\n' %
				(pc_const(c) + ',', kind + ',', label))

		write('constants/gen1_tileset_constants.asm', ''.join(consts_asm))
		write('data/tilesets/gen1/tileset_table.asm', ''.join(table_asm))
		write('data/tilesets/gen1/tilesets.asm', ''.join(sections).rstrip('\n') + '\n')
		write('data/tilesets/gen1/tileset_anims.asm', ''.join(anims).rstrip('\n') + '\n')
		write('data/maps/gen1_special_bg_pals.asm', ''.join(special_entries))
		write('data/maps/gen1_palettes.asm', ''.join(pal_data))

		mapping = {c: pc_const(c) for c in self.consts}
		write('utils/yellow/tileset_map.json', json.dumps(mapping, indent=2) + '\n')
		self.write_info()
		self.print_report()

	def write_info(self):
		roof_order, roof_colors = Y.roof_palettes()
		info = {
			'_comment': 'Generated by utils/yellow/convert_tilesets.py. Extra tileset facts for the map importer; '
				'see docs/yellow/tilesets.md.',
			'tilesets': {},
			'cut_tree_blocks': {
				'tilesets': ['OVERWORLD', 'GYM'],
				'swaps': [['$%02x' % a, '$%02x' % b] for a, b in Y.cut_tree_blocks()],
			},
			'roof_colors': {name: cols for name, cols in roof_colors.items()},
			'roof_palette_by_yellow_map_index': [name for name, _ in roof_order],
		}
		for h in self.headers:
			c = h['const']
			_, names = self.palette_plan(c)
			slot_map, _ = self.palette_plan(c)
			info['tilesets'][c] = {
				'pc_const': pc_const(c),
				'files': self.file_map[c],
				'num_yellow_blocks': len(self.blocks(c)),
				'num_blocks': len(self.all_blocks(c)),
				'palette': self.pal_choice[c],
				'yellow_palette_set': self.pal_sets[c],
				'text_slot_moved_to': slot_map.get(7) if slot_map.get(7) != 7 else None,
				'animation': h['anim'],
				'variant_blocks': {'$%02x' % (len(self.blocks(c)) + j): '$%02x' % block
					for j, (vc, block, _q) in enumerate(self.variants.get(self.stem(h['bst']), []))},
			}
		info['block_patches'] = {
			label: [[bx, by, nb] for bx, by, nb in ps] for label, ps in sorted(self.patches.items())}
		info['_block_patches'] = ('Map label -> [block x, block y, new block id]: apply to the Yellow .blk '
			'when writing the .ablk (utils/yellow/tileset_patches.py does it). The new blocks are copies of '
			'the original with per-square collision: directional (edge) warps and elevation walls.')
		write('utils/yellow/tileset_info.json', json.dumps(info, indent=1) + '\n')

	def print_report(self):
		for kind, lines in self.report.items():
			print('== %s (%d)' % (kind, len(lines)))
			for l in lines if VERBOSE else lines[:15]:
				print('  ' + l)
			if not VERBOSE and len(lines) > 15:
				print('  ... (%d more, use -v)' % (len(lines) - 15))


if __name__ == '__main__':
	Converter().run()
