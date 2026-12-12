#!/usr/bin/env python3
"""Compose Yellow's title Pikachu (BG tiles, tail column, eye sprites) into
gfx/title/pikachu.png, outlined in white for PC's black title backdrop."""
import sys
from PIL import Image

W, H = 13, 9  # tiles; Yellow's 12x9 box plus the tail column
TAIL = {2: 0x96, 3: 0x9d, 4: 0xa7, 5: 0xb1}  # row: tile, at column 12
EYES = [(0x40, 0xf1, 1), (0x48, 0xf0, 1), (0x60, 0xf0, 0), (0x68, 0xf1, 0)]  # x, top tile, xflip

def write(y, pc):
    bg = Image.open(f'{y}/gfx/title/pikachu_bg.png').convert('L')
    ob = Image.open(f'{y}/gfx/title/pikachu_ob.png').convert('L')
    tm = open(f'{y}/gfx/title/pikachu.tilemap', 'rb').read()
    tile = lambda img, t: img.crop((t % 16 * 8, t // 16 * 8, t % 16 * 8 + 8, t // 16 * 8 + 8))
    im = Image.new('L', (W * 8, H * 8), 255)
    for i, t in enumerate(tm):
        if t:  # 0 is Yellow's blank
            im.paste(tile(bg, t - 0x80), (i % 12 * 8, i // 12 * 8))
    for r, t in TAIL.items():
        im.paste(tile(bg, t - 0x80), (12 * 8, r * 8))
    for x, t, flip in EYES:  # OAM (x-8, y-16) less the box origin (32, 64)
        for dy, d in ((0, 0), (8, 2)):
            e = tile(ob, t - 0xf0 + d)
            e = e.transpose(Image.FLIP_LEFT_RIGHT) if flip else e
            mask = e.point(lambda v: 255 * (v < 255))  # colour 0 is clear
            im.paste(e.point(lambda v: 255 if v == 170 else v), (x - 8 - 32, 0x60 + dy - 16 - 64), mask)  # OBP0 shows colour 1 white
    px = im.load()
    out, todo = set(), [(x, y) for x in range(W * 8) for y in (0, H * 8 - 1)] + \
        [(x, y) for y in range(H * 8) for x in (0, W * 8 - 1)]
    while todo:  # white surrounding Pikachu: the backdrop
        x, y = p = todo.pop()
        if p not in out and 0 <= x < W * 8 and 0 <= y < H * 8 and px[p] == 255:
            out.add(p)
            todo += [(x + 1, y), (x - 1, y), (x, y + 1), (x, y - 1)]
    edge = lambda x, y: x + 1 == W * 8 or any((x + i, y + j) in out for i in (-1, 0, 1) for j in (-1, 0, 1))  # Yellow's backdrop goes on past the tail
    for p in [(x, y) for x in range(W * 8) for y in range(H * 8)]:
        px[p] = 0 if p in out else 255 if px[p] == 0 and edge(*p) else px[p]
    im.save(f'{pc}/gfx/title/pikachu.png')

if __name__ == '__main__':
    write(*sys.argv[1:3])
