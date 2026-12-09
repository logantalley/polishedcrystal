"""Silph Co's Card Key doors: Yellow's gate callbacks as PC tile callbacks and bg events."""

import re

from import_tilesets import fail

DOOR_TILES = {0x18, 0x24, 0x5e}  # PrintCardKeyText's door tiles
GATE = re.compile(r'ld a, \$(\w+)\n\tld \[wNewTileBlockID\], a\n\tlb bc, (\d+), (\d+)')


def load(Y, name):
    """[(event, block x, block y, locked block)] from scripts/<name>.asm's gate callback."""
    p = Y / f'scripts/{name}.asm'
    m = p.is_file() and re.search(r'GateCallbackScript:\n(.*?)\n\.?\w*GateCoord\w*:', p.read_text(), re.S)
    if not m:
        return []
    evs = re.findall(r'CheckEvent(?:AfterBranchReuseA)? (EVENT_\w+)', m.group(1))
    gates = GATE.findall(m.group(1))
    if len(evs) != len(gates):
        fail(f'{name}: {len(evs)} door events, {len(gates)} gates')
    return [(e, int(x), int(y), int(b, 16)) for e, (b, y, x) in zip(evs, gates)]


def events(doors, m, tsb):
    """(callbacks, bg_events, {label: body}) for map m's doors; tsb: its Yellow blocks."""
    if not doors:
        return [], [], {}
    lock, bgs, bodies = [], [], {}
    for n, (ev, bx, by, shut) in enumerate(doors, 1):
        x, y, lab = 2 * bx, 2 * by, f'.CardKeyDoor{n}'
        lock.append(f'card_key_lock {ev}, {x}, {y}, ${shut:02x}')
        bodies[lab] = [f'card_key_door {ev}, {x}, {y}, ${m.blocks[by * m.w + bx]:02x}']
        # a step is a door if its bottom-left tile is (Gen 1's tile in front of the player)
        bgs += [f'bg_event {x + qx:2}, {y + qy:2}, BGEVENT_IFNOTSET, {lab}'
                for qy in (0, 1) for qx in (0, 1) if tsb[shut][(2 * qy + 1) * 4 + 2 * qx] in DOOR_TILES]
    bodies['.CardKeyDoors'] = lock + ['endcallback']
    return ['callback MAPCALLBACK_TILES, .CardKeyDoors'], bgs, bodies
