"""Yellow event flags and toggleable objects.

PC hides an object while its event flag is set, so each Yellow TOGGLE_X becomes
EVENT_HIDE_X (set at new game when Yellow starts it OFF).
"""

from import_tilesets import fail, lines


def blocks(path, head, item):
    """[(map, [args of `item` lines])] for each `head MAP` block in path."""
    out = []
    for line in lines(path):
        op, _, args = line.partition(' ')
        a = [s.strip() for s in args.split(',')]
        if op == head:
            out.append((a[0], []))
        elif op == item and out:
            out[-1][1].append(a)
    return out


def toggles(Y):
    """{(map const, object const): (EVENT_ name, starts hidden)} in Yellow order."""
    names = blocks(Y / 'constants/toggle_constants.asm', 'toggle_consts_for', 'const')
    states = blocks(Y / 'data/maps/toggleable_objects.asm', 'toggleable_objects_for', 'toggle_object_state')
    out = {}
    for i, ((m, ns), (m2, ss)) in enumerate(zip(names, states, strict=True)):
        if m != m2 or len(ns) != len(ss) and (i < len(names) - 1 or len(ns) < len(ss)):
            # only the last block may have extra names: Yellow's unreferenced copies
            fail(f'toggles: {m} does not match {m2}')
        for (n, *_), (obj, state) in zip(ns, ss):
            out[m, obj] = ('EVENT_HIDE_' + n.removeprefix('TOGGLE_'), state == 'OFF')
    return out


def object_consts(Y, name):
    """Object constants of data/maps/objects/<name>.asm, in object order."""
    return [a.split()[0] for op, _, a in (l.partition(' ') for l in lines(Y / f'data/maps/objects/{name}.asm'))
            if op == 'const_export']


def events(Y):
    """Yellow's EVENT_ names, in order, skips dropped."""
    return [a for op, _, a in (l.partition(' ') for l in lines(Y / 'constants/event_constants.asm'))
            if op == 'const' and a.startswith('EVENT_')]


def write(Y, pc, header, extra=()):
    """constants/yellow_event_flags.asm (plus extra flags) and the flags new games start with."""
    hide = toggles(Y).values()
    flags = events(Y) + [e for e, _ in hide] + list(extra)
    (pc / 'constants/yellow_event_flags.asm').write_text(
        header + '\n; Yellow story events\n' + ''.join(f'\tconst {e}\n' for e in events(Y))
        + '\n; Yellow toggleable objects: set while hidden\n' + ''.join(f'\tconst {e}\n' for e, _ in hide)
        + '\n; Yellow hidden items\n' + ''.join(f'\tconst {e}\n' for e in extra))
    (pc / 'data/events/yellow_initial_events.asm').write_text(
        header + ''.join(f'\tdw {e}\n' for e, off in hide if off))
    return flags
