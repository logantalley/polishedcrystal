"""Pokémon Mansion's secret switches: Yellow's switch door blocks as a PC tile callback."""

import re

SWITCH = re.compile(r'Mansion\w*Script_Switches')


def load(Y, name):
    """([(block x, block y, off block, on block)]) from scripts/<name>.asm's CheckReplaceSwitchDoorBlocks."""
    p = Y / f'scripts/{name}.asm'
    m = p.is_file() and re.search(r'CheckReplaceSwitchDoorBlocks:\n(.*?)\n\w+Script_Switches::', p.read_text(), re.S)
    if not m:
        return []
    src = m.group(1)
    loads = dict(re.findall(r'^(\w+Load\w*Block):\n\tld a, \$(\w+)', src, re.M))  # 1F's helpers
    off, on = src.split('\n.switchTurnedOn')
    def blocks(part):
        a, out = None, []
        for line in part.splitlines():
            if mm := re.match(r'\tld a, \$(\w+)', line):
                a = int(mm.group(1), 16)
            elif mm := re.match(r'\tlb bc, (\d+), (\d+)', line):
                out.append([int(mm.group(2)), int(mm.group(1)), a])
            elif (mm := re.match(r'\t(?:call|jp) (\w+)', line)) and mm.group(1) in loads:
                out[-1][2] = int(loads[mm.group(1)], 16)
        return out
    return [(x, y, a, b) for (x, y, a), (_, _, b) in zip(blocks(off), blocks(on.split('\nMansion')[0]), strict=True)]


def events(blocks, hidden):
    """(callbacks, bg_events, {label: body}); hidden: the map's [(x, y, function, arg)]."""
    if not blocks:
        return [], [], {}
    bgs = [f'bg_event {x:2}, {y:2}, BGEVENT_UP, .Switch' for x, y, f, _ in hidden if SWITCH.fullmatch(f)]
    return (['callback MAPCALLBACK_TILES, .SwitchBlocksCallback'], bgs, {
        '.SwitchBlocksCallback': ['scall .SwitchBlocks', 'endcallback'],
        '.SwitchBlocks': ['checkevent EVENT_MANSION_SWITCH_ON', 'iftruefwd .SwitchBlocksOn']
                         + [f'changeblock {2 * x}, {2 * y}, ${a:02x}' for x, y, a, _ in blocks] + ['end'],
        '.SwitchBlocksOn': [f'changeblock {2 * x}, {2 * y}, ${b:02x}' for x, y, _, b in blocks] + ['end'],
        '.Switch': ['mansion_switch']})
