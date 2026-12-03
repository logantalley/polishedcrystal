#!/usr/bin/env python3
"""Block patches for Yellow maps on the converted Gen 1 tilesets.

Some map squares need collision that differs from the block's normal
collision (directional "edge" warps, some elevation walls). The tileset
converter appends variant blocks for them and lists, per map, which blocks
to swap (tileset_info.json "block_patches"). Use pc_blocks() when turning a
Yellow .blk into a PC .ablk.

Usage: python3 utils/yellow/tileset_patches.py MapLabel in.blk out.ablk
"""

import json
import os
import sys

INFO = os.path.join(os.path.dirname(os.path.abspath(__file__)), 'tileset_info.json')


def patches(label):
	with open(INFO) as f:
		return json.load(f)['block_patches'].get(label, [])


def pc_blocks(label, blk, width):
	"""Return the Yellow block data `blk` (bytes) for map `label` with the
	variant blocks swapped in. `width` is the map width in blocks."""
	data = bytearray(blk)
	for bx, by, new in patches(label):
		data[by * width + bx] = new
	return bytes(data)


if __name__ == '__main__':
	label, src, dst = sys.argv[1:4]
	sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
	import gen1_tileset_data as Y
	m = next(m for m in Y.maps() if m['label'] == label)
	with open(src, 'rb') as f:
		blk = f.read()
	with open(dst, 'wb') as f:
		f.write(pc_blocks(label, blk, m['width']))
