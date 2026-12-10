"""Yellow's elevators: their floor lists as a PC elevator script (macro yellow_elevator)."""

import re


def load(Y, name):
    """(text id, [(floor, PC warp, map)], key item, key text label) or None, from scripts/<name>.asm.

    Yellow counts its WarpMaps warps from 0, PC from 1."""
    p = Y / f'scripts/{name}.asm'
    s = p.read_text() if p.is_file() else ''
    floors = re.search(r'ElevatorFloors:\n\tdb \d+ ; #\n((?:\tdb FLOOR_\w+\n)+)', s)
    warps = re.search(r'ElevatorWarpMaps:\n(?:\t;.*\n)?((?:\tdb \d+, \w+\n)+)', s)
    if not (floors and warps):
        return None
    key = re.search(r'\tld b, (\w+)\n\tcall IsItemInBag', s)
    return (re.search(r'dw_const \w+, (TEXT_\w+)', s)[1],
            [(f, int(n) + 1, m) for f, (n, m) in zip(re.findall(r'db (FLOOR_\w+)', floors[1]),
                                                 re.findall(r'db (\d+), (\w+)', warps[1]), strict=True)],
            key and key[1], key and re.search(r'text_far (_\w+KeyText)', s)[1])


def text(e, far):
    """{text id: ('read', {label: body}, script first)} for import_maps; far: import_text.far_text."""
    tid, floors, key, need = e
    ride = [f'yellow_elevator {", ".join(f"{f}, {n}, {m}" for f, n, m in floors)}']
    if not key:
        return {tid: ('read', {'.ElevatorScript': ride})}
    return {tid: ('read', {'.ElevatorScript': [f'checkkeyitem {key}', 'iffalse_jumptext .NeedKeyText'] + ride,
                           '.NeedKeyText': far(need)})}
