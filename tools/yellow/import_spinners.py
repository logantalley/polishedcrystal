"""Yellow's spinner (arrow) tiles: map_coord_movement tables as coord events that slide the player."""

import re

STEP = {'PAD_UP': 'up', 'PAD_DOWN': 'down', 'PAD_LEFT': 'left', 'PAD_RIGHT': 'right'}
DELTA = {'up': (0, -1), 'down': (0, 1), 'left': (-1, 0), 'right': (1, 0)}


def load(Y, name):
    """{(x, y): [(dir, n)]} from scripts/<name>.asm's arrow tables."""
    p = Y / f'scripts/{name}.asm'
    src = p.read_text() if p.is_file() else ''
    moves = {lab: [(STEP[d], int(n)) for d, n in re.findall(r'db (PAD_\w+), (\d+)', body)]
             for lab, body in re.findall(r'^(\w+):\n((?:\tdb PAD_\w+, \d+\n)+)', src, re.M)}
    return {(int(x), int(y)): moves[lab] for x, y, lab in re.findall(r'map_coord_movement +(\d+), +(\d+), (\w+)', src)}


def events(tiles):
    """(coord_events, {label: body}); a slide ending on another spinner chains into it."""
    coords, bodies = [], {}
    for n, ((x, y), path) in enumerate(sorted(tiles.items(), key=lambda t: (t[0][1], t[0][0])), 1):
        steps, at, seen = [], (x, y), set()
        while at in tiles and at not in seen:
            seen.add(at)
            for d, k in tiles[at]:
                steps += [f'slide_step_{d}'] * k
                at = (at[0] + DELTA[d][0] * k, at[1] + DELTA[d][1] * k)
        coords.append(f'coord_event {x:2}, {y:2}, SCENE_ALWAYS, .Spinner{n}')
        bodies[f'.Spinner{n}'] = ['playsound SFX_KINESIS', f'applymovement PLAYER, .Spinner{n}Steps', 'end']
        bodies[f'.Spinner{n}Steps'] = steps + ['step_end']
    return coords, bodies
