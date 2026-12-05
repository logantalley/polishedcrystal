#!/usr/bin/env python3
"""Read-only parsers for pokeyellow data used by the Yellow -> Polished Crystal
port tools (tileset conversion, map rendering).

Everything here reads files from a pokeyellow checkout (default
/home/user/pokeyellow, override with the POKEYELLOW environment variable).
"""

import os
import re

YELLOW = os.environ.get('POKEYELLOW', '/home/user/pokeyellow')


def ypath(*parts):
	return os.path.join(YELLOW, *parts)


def read(*parts):
	with open(ypath(*parts), encoding='utf-8') as f:
		return f.read()


def strip_comment(line):
	return line.split(';', 1)[0].strip()


def parse_num(s):
	s = s.strip()
	if s.startswith('$'):
		return int(s[1:], 16)
	if s.startswith('%'):
		return int(s[1:], 2)
	return int(s, 0)


def labelled_incbins(text):
	"""Map each `Label::`/`Label:` to the next INCBIN path (labels fall through)."""
	result = {}
	pending = []
	for line in text.splitlines():
		code = strip_comment(line)
		m = re.match(r'(\w+)::?\s*(.*)$', code)
		if m and not code.startswith(('INCBIN', 'INCLUDE')):
			pending.append(m.group(1))
			code = m.group(2)
		m = re.match(r'INCBIN\s+"(.*?)"', code)
		if m:
			for p in pending:
				result[p] = m.group(1)
			pending = []
	return result


def tileset_consts():
	consts = []
	for line in read('constants/tileset_constants.asm').splitlines():
		m = re.match(r'\s*const\s+(\w+)', strip_comment(line))
		if m:
			consts.append(m.group(1))
	return consts


def tileset_headers():
	"""List of dicts in constant order: name, counters, grass, anim."""
	consts = tileset_consts()
	headers = []
	for line in read('data/tilesets/tileset_headers.asm').splitlines():
		code = strip_comment(line)
		m = re.match(r'tileset\s+(\w+),\s*(.*)$', code)
		if not m:
			continue
		args = [a.strip() for a in m.group(2).split(',')]
		counters = [parse_num(a) for a in args[0:3]]
		counters = [c for c in counters if c != -1]
		grass = parse_num(args[3])
		headers.append({
			'name': m.group(1),
			'counters': counters,
			'grass': None if grass == -1 else grass,
			'anim': args[4],
		})
	assert len(headers) == len(consts)
	for const, h in zip(consts, headers):
		h['const'] = const
	gfx = labelled_incbins(read('gfx/tilesets.asm'))
	for h in headers:
		h['gfx'] = gfx[h['name'] + '_GFX'].replace('.2bpp', '.png')
		h['bst'] = gfx[h['name'] + '_Block']
	return headers


def coll_lists():
	"""Name_Coll -> list of passable tile ids."""
	result = {}
	pending = []
	for line in read('data/tilesets/collision_tile_ids.asm').splitlines():
		code = strip_comment(line)
		m = re.match(r'(\w+)_Coll::', code)
		if m:
			pending.append(m.group(1))
			continue
		m = re.match(r'coll_tiles\s*(.*)$', code)
		if m and pending:
			args = [parse_num(a) for a in m.group(1).split(',') if a.strip()]
			for p in pending:
				result[p] = args
			pending = []
	return result


def _fallthrough_lists(text, macro, pointer_prefix='.'):
	"""Parse local-label byte lists that may fall through (db ... ; macro ...)."""
	entries = []  # (label or None, bytes, terminates)
	for line in text.splitlines():
		code = strip_comment(line)
		m = re.match(r'(\.\w+):', code)
		if m:
			entries.append(('label', m.group(1)))
			continue
		m = re.match(r'db\s+(.*)$', code)
		if m and entries:
			entries.append(('bytes', [parse_num(a) for a in m.group(1).split(',') if a.strip()]))
			continue
		m = re.match(macro + r'\b\s*(.*)$', code)
		if m and entries:
			args = [parse_num(a) for a in m.group(1).split(',') if a.strip()]
			entries.append(('end', args))
	result = {}
	for i, (kind, val) in enumerate(entries):
		if kind != 'label':
			continue
		acc = []
		for kind2, val2 in entries[i + 1:]:
			if kind2 == 'bytes':
				acc += val2
			elif kind2 == 'end':
				acc += val2
				break
		result[val] = acc
	return result


def door_tiles():
	"""Tileset const -> door tile ids."""
	text = read('data/tilesets/door_tile_ids.asm')
	lists = _fallthrough_lists(text, 'door_tiles')
	result = {}
	for m in re.finditer(r'dbw\s+(\w+),\s*(\.\w+)', text):
		result[m.group(1)] = lists[m.group(2)]
	return result


def warp_tiles():
	"""Tileset const -> warp tile ids."""
	text = read('data/tilesets/warp_tile_ids.asm')
	lists = _fallthrough_lists(text, 'warp_tiles')
	order = re.findall(r'dw\s+(\.\w+)', text)
	consts = tileset_consts()
	assert len(order) == len(consts)
	return {c: lists[l] for c, l in zip(consts, order)}


def ledge_tiles():
	"""List of (facing, standing tile, ledge tile, input)."""
	result = []
	for line in read('data/tilesets/ledge_tiles.asm').splitlines():
		code = strip_comment(line)
		m = re.match(r'db\s+(SPRITE_FACING_\w+),\s*(\$\w+),\s*(\$\w+),\s*(\w+)', code)
		if m:
			result.append((m.group(1).replace('SPRITE_FACING_', ''), parse_num(m.group(2)), parse_num(m.group(3)), m.group(4)))
	return result


def pair_collisions():
	"""{'land': [(tileset, t1, t2)], 'water': [...]}"""
	result = {}
	cur = None
	for line in read('data/tilesets/pair_collision_tile_ids.asm').splitlines():
		code = strip_comment(line)
		if code.startswith('TilePairCollisionsLand'):
			cur = result.setdefault('land', [])
		elif code.startswith('TilePairCollisionsWater'):
			cur = result.setdefault('water', [])
		m = re.match(r'db\s+([A-Z_]+),\s*(\$\w+),\s*(\$\w+)', code)
		if m and cur is not None:
			cur.append((m.group(1), parse_num(m.group(2)), parse_num(m.group(3))))
	return result


def warp_pads_holes():
	"""List of (tileset, tile, 1=warp pad / 2=hole)."""
	result = []
	for line in read('data/tilesets/warp_pad_hole_tile_ids.asm').splitlines():
		m = re.match(r'db\s+([A-Z_]+),\s*(\$\w+),\s*(\d)', strip_comment(line))
		if m:
			result.append((m.group(1), parse_num(m.group(2)), int(m.group(3))))
	return result


def warp_carpet_tiles():
	"""Facing direction -> tiles in front that make a facing-edge warp fire."""
	text = read('data/tilesets/warp_carpet_tile_ids.asm')
	result = {}
	for name, d in (('Down', 'DOWN'), ('Up', 'UP'), ('Left', 'LEFT'), ('Right', 'RIGHT')):
		m = re.search(r'\.Facing%sWarpTiles:\s*\n\s*warp_carpet_tiles\s+(.*)' % name, text)
		result[d] = [parse_num(a) for a in strip_comment(m.group(1)).split(',')]
	return result


def water_tilesets():
	text = read('data/tilesets/water_tilesets.asm')
	block = text.split('WaterTilesets:')[1].split('db -1')[0]
	tilesets = re.findall(r'db\s+([A-Z_]+)', block)
	shore = [parse_num(a) for a in re.search(r'ShoreTiles:\s*\n\s*db\s+(.*)', text).group(1).split(',')]
	water = parse_num(re.search(r'WaterTile:\s*\n\s*db\s+(\$\w+)', text).group(1))
	# IsNextTileShoreOrWater skips the shore tiles for these tilesets
	text2 = read('engine/items/item_effects.asm')
	body = text2.split('IsNextTileShoreOrWater::')[1].split('\n.skipShoreTiles')[0]
	no_shore = re.findall(r'cp\s+([A-Z_]+)', body)
	return {'tilesets': tilesets, 'shore': shore, 'water': water, 'no_shore': no_shore}


def bookshelf_tiles():
	"""List of (tileset, tile, text label)."""
	result = []
	for line in read('data/tilesets/bookshelf_tile_ids.asm').splitlines():
		m = re.match(r'bookshelf_tile\s+([A-Z_0-9]+),\s*(\$\w+),\s*(\w+)', strip_comment(line))
		if m:
			result.append((m.group(1), parse_num(m.group(2)), m.group(3)))
	return result


def cut_tree_blocks():
	text = read('data/tilesets/cut_tree_blocks.asm')
	return [(parse_num(a), parse_num(b)) for a, b in re.findall(r'db\s+(\$\w+),\s*(\$\w+)', text)]


def edge_warp_rules():
	"""Return (maps that use IsPlayerFacingEdgeOfMap, maps/tilesets that use
	IsWarpTileInFrontOfPlayer) as parsed from ExtraWarpCheck."""
	text = read('home/overworld.asm')
	body = text.split('ExtraWarpCheck::')[1].split('.doBankswitch')[0]
	f1_maps, f2_maps, f2_tilesets = [], [], []
	section = 'map'
	lines = [strip_comment(l) for l in body.splitlines()]
	for i, code in enumerate(lines):
		if 'wCurMapTileset' in code:
			section = 'tileset'
		m = re.match(r'cp\s+([A-Z_0-9]+)', code)
		if m:
			nxt = lines[i + 1]
			if 'useFunction1' in nxt:
				f1_maps.append(m.group(1))
			elif section == 'map':
				f2_maps.append(m.group(1))
			else:
				f2_tilesets.append(m.group(1))
		if code == 'and a' and section == 'tileset':
			f2_tilesets.append('OVERWORLD')  # `and a` checks tileset 0
	return {'edge_maps': f1_maps, 'front_maps': f2_maps, 'front_tilesets': f2_tilesets}


# --- GBC colors (pokered-gbc data in pokeyellow) ---

PAL_SLOTS = ['GRAY', 'RED', 'GREEN', 'BLUE', 'YELLOW', 'BROWN', 'ROOF', 'TEXT']


def map_palettes():
	"""Palette name -> list of 4 (r, g, b) tuples (0-31)."""
	result = {}
	cur = None
	for line in read('data/gbc/map_palettes.asm').splitlines():
		m = re.match(r';\s*0x[0-9a-fA-F]+:\s*(\w+)', line.strip())
		if m:
			cur = m.group(1)
			result[cur] = []
			continue
		m = re.match(r'RGB\s+(\d+),\s*(\d+),\s*(\d+)', strip_comment(line))
		if m and cur:
			result[cur].append(tuple(int(x) for x in m.groups()))
	return result


def map_palette_sets():
	"""Tileset const -> list of 8 palette names."""
	consts = tileset_consts()
	names = []
	for line in read('data/gbc/map_palette_sets.asm').splitlines():
		m = re.match(r'db\s+(\w+)', strip_comment(line))
		if m:
			names.append(m.group(1))
	assert len(names) == 8 * len(consts)
	return {c: names[i * 8:i * 8 + 8] for i, c in enumerate(consts)}


def map_palette_assignments():
	"""Tileset const -> list of 96 slot numbers (0-7)."""
	consts = tileset_consts()
	vals = []
	for line in read('data/gbc/map_palette_assignments.asm').splitlines():
		m = re.match(r'db\s+(.*)$', strip_comment(line))
		if m:
			vals += [PAL_SLOTS.index(a.strip()) for a in m.group(1).split(',')]
	assert len(vals) == 0x60 * len(consts), len(vals)
	return {c: vals[i * 0x60:(i + 1) * 0x60] for i, c in enumerate(consts)}


def roof_palettes():
	"""Map const (town/route) -> (roof label, [(r,g,b), (r,g,b)])."""
	text = read('data/gbc/roof_palettes.asm')
	colors = {}
	for m in re.finditer(r'(\w+Roof):\s*\n\s*RGB\s+(\d+),\s*(\d+),\s*(\d+)\s*\n\s*RGB\s+(\d+),\s*(\d+),\s*(\d+)', text):
		v = [int(x) for x in m.groups()[1:]]
		colors[m.group(1)] = [tuple(v[0:3]), tuple(v[3:6])]
	order = []
	for line in text.split('RoofPalettes:')[1].splitlines():
		m = re.match(r'\s*dw\s+(\w+)\s*(?:;\s*(.*))?$', line)
		if m:
			order.append((m.group(1), (m.group(2) or '').strip()))
		elif line.strip() and not line.strip().startswith(';') and order:
			break
	return order, colors


# --- maps ---

def map_dims():
	dims = {}
	for m in re.finditer(r'map_const\s+(\w+),\s*(\d+),\s*(\d+)', read('constants/map_constants.asm')):
		dims[m.group(1)] = (int(m.group(2)), int(m.group(3)))
	return dims


def maps():
	"""List of dicts: label, const, tileset, width, height, blk (path), border, warps."""
	blks = labelled_incbins(read('maps.asm'))
	dims = map_dims()
	result = []
	hdir = ypath('data/maps/headers')
	for fn in sorted(os.listdir(hdir)):
		text = read('data/maps/headers', fn)
		m = re.search(r'map_header\s+(\w+),\s*(\w+),\s*(\w+)', text)
		if not m:
			continue
		label, const, tileset = m.groups()
		w, h = dims[const]
		obj = read('data/maps/objects', label + '.asm')
		border = parse_num(re.search(r'db\s+(\$\w+)\s*;\s*border block', obj).group(1))
		warps = []
		for wm in re.finditer(r'warp_event\s+(\d+),\s*(\d+),\s*(\w+),\s*(\d+)', obj):
			warps.append((int(wm.group(1)), int(wm.group(2)), wm.group(3), int(wm.group(4))))
		result.append({
			'label': label, 'const': const, 'tileset': tileset,
			'width': w, 'height': h, 'blk': blks[label + '_Blocks'],
			'border': border, 'warps': warps,
		})
	return result


def read_blocks(m):
	with open(ypath(m['blk']), 'rb') as f:
		data = f.read()
	need = m['width'] * m['height']
	if len(data) < need:
		# e.g. UndergroundPathNorthSouth.blk is 4x23 for a 4x24 map; the game
		# reads past the end. Pad with the border block.
		data += bytes([m['border']]) * (need - len(data))
	return data[:need]


def read_bst(path):
	with open(ypath(path), 'rb') as f:
		data = f.read()
	return [data[i:i + 16] for i in range(0, len(data), 16)]


def read_tiles_png(path):
	"""Return list of tiles, each a list of 64 color indices (0 = white .. 3 = black)."""
	from PIL import Image
	im = Image.open(ypath(path) if not os.path.isabs(path) else path).convert('L')
	w, h = im.size
	px = im.load()
	tiles = []
	for ty in range(h // 8):
		for tx in range(w // 8):
			t = []
			for y in range(8):
				for x in range(8):
					v = px[tx * 8 + x, ty * 8 + y]
					t.append(3 - (v * 3 + 127) // 255)
			tiles.append(t)
	return tiles
