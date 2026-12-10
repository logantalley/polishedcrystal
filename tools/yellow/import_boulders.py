"""Yellow's holes (dungeon warps) and boulder switches, from its map scripts.

A hole is a PC HOLE cell warping to an inert landing warp on the map below; boulders
fall through it too (PC's stone table). A switch is a STONE_WARP cell, which only
boulders trigger, with an inert warp for the stone table to find."""

import re

COORDS = re.compile(r'^(\.?\w+):\n((?:\tdbmapcoord +\d+, +\d+.*\n)+)', re.M)


def coord_lists(s):
    """{label: [(x, y)]} of a script's dbmapcoord lists."""
    return {lab: [tuple(map(int, c)) for c in re.findall(r'dbmapcoord +(\d+), +(\d+)', body)]
            for lab, body in COORDS.findall(s)}


def load(Y):
    """(holes {map name: [(x, y, dest map const, (landing x, y))]}, switches {map name: [(x, y)]})."""
    src = (Y / 'data/maps/special_warps.asm').read_text()
    lst = re.findall(r'db (\w+), +(\d+)', src.split('DungeonWarpList:')[1].split('db -1')[0])
    land = re.findall(r'fly_warp \w+, +(\d+), +(\d+)', src.split('DungeonWarpData:')[1].split('\n\n\n')[0])
    landing = {(d, int(k)): (int(x), int(y)) for (d, k), (x, y) in zip(lst, land, strict=True)}
    holes, switches = {}, {}
    for p in sorted((Y / 'scripts').glob('*.asm')):
        s = p.read_text()
        lists = coord_lists(s)
        hole = set()
        if m := re.search(r'ld a, (\w+)\n\tld \[wDungeonWarpDestinationMap\], a\n\tld hl, (\.?\w+)', s):
            dest, coords = m[1], lists[m[2]]
            holes[p.stem] = [(*c, dest, landing[dest, k]) for k, c in enumerate(coords, 1) if (dest, k) in landing]
            hole = {(x, y) for x, y, *_ in holes[p.stem]}
        for lab in re.findall(r'ld hl, (\.?\w+)\n\tcall CheckBoulderCoords', s):
            if sw := [c for c in lists[lab] if c not in hole]:
                switches[p.stem] = sw
    return holes, switches
