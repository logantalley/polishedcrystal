#!/usr/bin/env python3
"""Render pokeyellow maps two ways, for checking the converted tilesets:

  <out>/<Map>.yellow.png  from pokeyellow's own data (.bst, tileset .png,
                          map_palette_assignments + map_palettes, roof colors)
  <out>/<Map>.pc.png      from the converted Polished Crystal data
                          (data/tilesets/gen1/*, gfx/tilesets/gen1/*, and the
                          day palettes the game would load)
  <out>/<Map>.coll.png    the PC render with the PC collision overlaid
  <out>/<Map>.diff.png    pixels that differ between the two renders (red)

Usage: python3 utils/yellow/render_maps.py OUTDIR Map [Map ...]
       python3 utils/yellow/render_maps.py OUTDIR --all
"""

import os
import re
import sys

from PIL import Image, ImageDraw

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import gen1_tileset_data as Y  # noqa: E402
import convert_tilesets as C  # noqa: E402
import tileset_patches as P  # noqa: E402

ROOT = C.ROOT


def c5(c):
	return tuple((v * 255 + 15) // 31 for v in c)


def yellow_roof(m):
	"""Roof colors (slot 6, colors 1-2) for an overworld map, as Yellow picks them."""
	order, colors = Y.roof_palettes()
	consts = []
	for line in Y.read('constants/map_constants.asm').splitlines():
		mm = re.match(r'\s*map_const\s+(\w+)', line)
		if mm:
			consts.append(mm.group(1))
	idx = consts.index(m['const'])
	if idx < len(order):
		return colors[order[idx][0]]
	return None


def tile_pixels(tiles, t):
	return tiles[t] if t < len(tiles) else [0] * 64


def render(m, blocks_data, bst, tiles, attr_of, pal_of, scale=1):
	w, h = m['width'], m['height']
	im = Image.new('RGB', (w * 32, h * 32))
	px = im.load()
	for by in range(h):
		for bx in range(w):
			b = blocks_data[by * w + bx]
			for i in range(16):
				t = bst[b][i]
				pal = pal_of(attr_of(b, i, t))
				pix = tile_pixels(tiles, t)
				ox, oy = bx * 32 + (i % 4) * 8, by * 32 + (i // 4) * 8
				for y in range(8):
					for x in range(8):
						px[ox + x, oy + y] = c5(pal[pix[y * 8 + x]])
	return im


def yellow_render(m):
	h = next(hh for hh in Y.tileset_headers() if hh['const'] == m['tileset'])
	bst = Y.read_bst(h['bst'])
	tiles = Y.read_tiles_png(h['gfx'])
	assign = Y.map_palette_assignments()[m['tileset']]
	pals = Y.map_palettes()
	names = Y.map_palette_sets()[m['tileset']]
	roof = yellow_roof(m) if m['tileset'] == 'OVERWORLD' else None

	def pal_of(slot):
		p = list(pals[names[slot]])
		if slot == 6 and roof:
			p[1], p[2] = roof
		return p
	return render(m, Y.read_blocks(m), bst, tiles, lambda b, i, t: assign[t] if t < 0x60 else 7, pal_of)


def pc_day_palettes(const, roof=None):
	"""The 8 BG palettes PC would load for this tileset at day (indoor or outdoor
	environment chosen like Yellow: outdoor for the overworld tilesets)."""
	pc = C.read_pc_bg_pals()
	base = list(pc['day'])
	text = open(os.path.join(ROOT, 'data/maps/gen1_special_bg_pals.asm')).read()
	mm = re.search(r'TILESET_GEN1_%s,\s*(\w+),\s*GRAY,\s*7,\s*(\w+)' % const, text)
	if mm:
		kind, label = mm.groups()
		data = open(os.path.join(ROOT, 'data/maps/gen1_palettes.asm')).read()
		body = data.split(label + ':')[1].split('else')[0]
		pals = []
		for line in body.splitlines():
			r = re.match(r'\s*RGB\s+(.*)', line)
			if r:
				v = [int(x) for x in r.group(1).replace(' ', '').split(',')]
				pals.append([tuple(v[i:i + 3]) for i in range(0, 12, 3)])
		day = pals[0:7] if kind == 'SINGLE' else pals[7:14]
		base[0:7] = day
	if roof:
		base[6] = [base[6][0], roof[0], roof[1], base[6][3]]
	return base


def pc_render(m, collision=False):
	const = m['tileset']
	gfx = os.path.join(ROOT, 'gfx/tilesets/gen1', os.path.basename(
		next(hh for hh in Y.tileset_headers() if hh['const'] == const)['gfx']))
	tiles = Y.read_tiles_png(gfx)
	import json
	tinfo = json.load(open(os.path.join(ROOT, 'utils/yellow/tileset_info.json')))['tilesets'][const]
	files = tinfo['files']
	meta = open(os.path.join(ROOT, files['metatiles']), 'rb').read()
	attr = open(os.path.join(ROOT, files['attributes']), 'rb').read()
	bst = [meta[i:i + 16] for i in range(0, len(meta), 16)]
	pals = pc_day_palettes(const, yellow_roof(m) if const == 'OVERWORLD' else None)
	blocks = P.pc_blocks(m['label'], Y.read_blocks(m), m['width'])
	im = render(m, blocks, bst, tiles, lambda b, i, t: attr[b * 16 + i] & 7, lambda s: pals[s])
	if collision:
		colls = []
		for line in open(os.path.join(ROOT, files['collision'])).read().splitlines():
			r = re.match(r'\s*tilecoll\s+([^;]*)', line)
			if r:
				colls.append([x.strip() for x in r.group(1).split(',')])
		im = overlay_collision(im, m, colls, blocks)
	return im


COLL_COLORS = {
	'WALL': (0, 0, 0, 170), 'WATER': (0, 80, 255, 90), 'TALL_GRASS': (0, 200, 0, 90),
	'DOOR': (255, 0, 255, 160), 'LADDER': (255, 128, 0, 160), 'HOLE': (128, 0, 0, 180),
	'WARP_PANEL': (255, 255, 0, 160), 'COUNTER': (160, 80, 0, 120), 'BOOKSHELF': (100, 60, 0, 120),
	'MART_SHELF': (100, 60, 0, 120), 'TOWN_MAP': (100, 60, 0, 120),
}


def overlay_collision(im, m, colls, blocks):
	over = Image.new('RGBA', im.size, (0, 0, 0, 0))
	d = ImageDraw.Draw(over)
	w, h = m['width'], m['height']
	for by in range(h):
		for bx in range(w):
			c = colls[blocks[by * w + bx]]
			for q in range(4):
				x0, y0 = bx * 32 + (q % 2) * 16, by * 32 + (q // 2) * 16
				name = c[q]
				if name in COLL_COLORS:
					d.rectangle([x0, y0, x0 + 15, y0 + 15], fill=COLL_COLORS[name])
				elif name.startswith('LEDGE_') or name.startswith('WARP_CARPET_'):
					col = (255, 0, 0, 220) if name.startswith('LEDGE') else (0, 255, 255, 220)
					dirn = name.split('_')[-1]
					cx, cy = x0 + 8, y0 + 8
					dx, dy = C.DIRS[dirn]
					d.line([cx - dx * 6, cy - dy * 6, cx + dx * 6, cy + dy * 6], fill=col, width=3)
					d.ellipse([cx + dx * 6 - 2, cy + dy * 6 - 2, cx + dx * 6 + 2, cy + dy * 6 + 2], fill=col)
				elif name.endswith('_WALL'):
					sides = name[:-5].split('_')
					col = (255, 0, 0, 255)
					if 'RIGHT' in sides:
						d.line([x0 + 15, y0, x0 + 15, y0 + 15], fill=col, width=2)
					if 'LEFT' in sides:
						d.line([x0, y0, x0, y0 + 15], fill=col, width=2)
					if 'TOP' in sides:
						d.line([x0, y0, x0 + 15, y0], fill=col, width=2)
					if 'BOTTOM' in sides:
						d.line([x0, y0 + 15, x0 + 15, y0 + 15], fill=col, width=2)
	return Image.alpha_composite(im.convert('RGBA'), over).convert('RGB')


def diff(a, b):
	out = a.copy()
	pa, pb, po = a.load(), b.load(), out.load()
	n = 0
	for y in range(a.height):
		for x in range(a.width):
			if pa[x, y] != pb[x, y]:
				po[x, y] = (255, 0, 0)
				n += 1
			else:
				v = sum(pa[x, y]) // 6
				po[x, y] = (v, v, v)
	return out, n


def main():
	out = sys.argv[1]
	os.makedirs(out, exist_ok=True)
	allmaps = {m['label']: m for m in Y.maps()}
	names = sorted(allmaps) if '--all' in sys.argv else sys.argv[2:]
	for name in names:
		m = allmaps[name]
		y = yellow_render(m)
		p = pc_render(m)
		y.save(os.path.join(out, name + '.yellow.png'))
		p.save(os.path.join(out, name + '.pc.png'))
		pc_render(m, collision=True).resize((p.width * 2, p.height * 2), Image.NEAREST).save(
			os.path.join(out, name + '.coll.png'))
		dimg, n = diff(y, p)
		dimg.save(os.path.join(out, name + '.diff.png'))
		print('%-28s %-12s %5d differing pixels of %d' % (name, m['tileset'], n, y.width * y.height))


if __name__ == '__main__':
	main()
