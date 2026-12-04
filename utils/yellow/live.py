"""Install the importer's output into the live tree (`import.py --apply`).

Rules (see README.md, "Live build"):

- Data tables and constants listed in APPLY_FILES are always overwritten:
  they are pure importer output. Hand changes belong in the importer, its
  templates (`templates/`), `live_config.json`, or in hand-written files that
  include them.
- `maps/*.ablk` are always overwritten.
- `maps/<Name>.asm` is written only if it does not exist or still carries an
  untouched generated marker (first line `; yellow-import: generated sha1 ...`
  whose hash matches the rest of the file). Any edit to the file (or deleting
  the marker line) makes it hand-written: re-runs keep it and only refresh the
  staged copy in `utils/yellow/out/maps/`.
- Yellow event flags are merged into constants/event_flags.asm: existing
  definitions keep their slot, new ones fill free `const_skip` slots (after
  the 8 per-map temporary flags) and are tagged `; yellow`; Yellow-tagged
  flags the importer no longer emits become `const_skip` again.
"""

import hashlib
import re
from pathlib import Path

MARKER = '; yellow-import: generated sha1 '

APPLY_FILES = [
    'constants/map_constants.asm',
    'constants/landmark_constants.asm',
    'constants/yellow_fish_constants.asm',
    'constants/yellow_mart_constants.asm',
    'data/maps/maps.asm',
    'data/maps/attributes.asm',
    'data/maps/blocks.asm',
    'data/maps/scripts.asm',
    'data/maps/roofs.asm',
    'data/maps/scenes.asm',
    'data/maps/landmarks.asm',
    'data/maps/spawn_points.asm',
    'data/maps/flypoints.asm',
    'data/wild/yellow_grass.asm',
    'data/wild/yellow_water.asm',
    'data/wild/fishmon_maps.asm',
    'data/wild/yellow_fish_groups.asm',
    'data/wild/yellow_fish.asm',
    'data/items/yellow_mart_pointers.asm',
    'data/items/yellow_marts.asm',
    'data/events/yellow_initial_events.asm',
    'ram/map_scenes.asm',
    'gfx/tilesets/roofs.pal',
    'gfx/tilesets/roofs_overcast.pal',
]

NUM_TEMPORARY_FLAGS = 8


def _hash(body):
    return hashlib.sha1(body.encode('utf-8')).hexdigest()


def mark_generated(text):
    return f'{MARKER}{_hash(text)} (edit freely; any edit keeps --apply from overwriting it)\n{text}'


def is_untouched(text):
    first, _, rest = text.partition('\n')
    if not first.startswith(MARKER):
        return False
    return first[len(MARKER):].split()[0] == _hash(rest)


def _write_if_changed(path, data):
    path.parent.mkdir(parents=True, exist_ok=True)
    if isinstance(data, str):
        data = data.encode('utf-8')
    if path.exists() and path.read_bytes() == data:
        return False
    path.write_bytes(data)
    return True


def merge_event_flags(text, flags):
    """Return (new text, stats). `flags`: Yellow flag names in order."""
    lines = text.split('\n')
    want = list(dict.fromkeys(flags))
    wanted = set(want)
    defined = set()
    const_idx = -1   # index of each const/const_skip line in flag order
    free = []        # line numbers of usable const_skip slots
    stats = {'kept': 0, 'freed': 0, 'added': 0, 'shared_with_pc': 0}
    for i, line in enumerate(lines):
        m = re.match(r'\tconst (\w+)(.*)$', line)
        if m:
            const_idx += 1
            name, rest = m.groups()
            if '; yellow' in rest:
                if name in wanted:
                    defined.add(name)
                    stats['kept'] += 1
                else:
                    lines[i] = f'\tconst_skip ; was {name} (yellow)'
                    free.append(i)
                    stats['freed'] += 1
            else:
                defined.add(name)
                if name in wanted:
                    stats['shared_with_pc'] += 1
            continue
        if re.match(r'\tconst_skip\b', line):
            const_idx += 1
            if const_idx >= NUM_TEMPORARY_FLAGS:
                free.append(i)
            continue
    todo = [f for f in want if f not in defined]
    free.sort()
    if len(todo) > len(free):
        raise SystemExit(f'event flags: {len(todo)} Yellow flags need slots, only {len(free)} const_skip free')
    for f, i in zip(todo, free):
        lines[i] = f'\tconst {f} ; yellow'
        stats['added'] += 1
    stats['free_after'] = len(free) - len(todo)
    return '\n'.join(lines), stats


def referenced_names(root, prefix='EVENT_'):
    names = set()
    pat = re.compile(r'\b' + prefix + r'\w+')
    for p in root.rglob('*.asm'):
        rel = p.relative_to(root).as_posix()
        if rel.startswith(('utils/', 'tests/')) or rel == 'constants/event_flags.asm':
            continue
        names |= set(pat.findall(p.read_text(encoding='utf-8', errors='replace')))
    return names


def prune_pc_flags(text, root):
    """Turn PC flags (untagged `const`) that nothing references into const_skip."""
    refs = referenced_names(root)
    out, n = [], 0
    for line in text.split('\n'):
        m = re.match(r'\tconst (EVENT_\w+)(.*)$', line)
        if m and '; yellow' not in m.group(2) and m.group(1) not in refs:
            out.append(f'\tconst_skip ; was {m.group(1)}')
            n += 1
        else:
            out.append(line)
    return '\n'.join(out), n


def apply(imp, out, root, prune_flags=False):
    root = Path(root)
    changed = []
    for rel in APPLY_FILES:
        if _write_if_changed(root / rel, (out / rel).read_bytes()):
            changed.append(rel)
    for name in imp.ablk_files:
        if _write_if_changed(root / 'maps' / f'{name}.ablk', (out / 'maps' / f'{name}.ablk').read_bytes()):
            changed.append(f'maps/{name}.ablk')
    kept, written = [], 0
    generated = set()
    for src in sorted((out / 'maps').glob('*.asm')):
        generated.add(src.name)
        dst = root / 'maps' / src.name
        new = src.read_text(encoding='utf-8')
        if dst.exists():
            old = dst.read_text(encoding='utf-8')
            if not is_untouched(old):
                kept.append(src.name)
                continue
            if old == new:
                continue
        dst.write_text(new, encoding='utf-8')
        written += 1
    removed = []
    for dst in sorted((root / 'maps').glob('*.asm')):
        if dst.name not in generated and is_untouched(dst.read_text(encoding='utf-8')):
            dst.unlink()
            removed.append(dst.name)
    ef = root / 'constants/event_flags.asm'
    text, stats = merge_event_flags(ef.read_text(encoding='utf-8'), imp.yellow_flags)
    if prune_flags:
        text, stats['pruned_pc'] = prune_pc_flags(text, root)
    _write_if_changed(ef, text)
    print(f'apply: {len(changed)} table/data files changed, {written} map scripts written, '
          f'{len(kept)} hand-edited map scripts kept, {len(removed)} stale removed; event flags {stats}')
    if kept:
        print('  hand-edited (kept): ' + ', '.join(kept))
    return {'changed': changed, 'written': written, 'kept': kept, 'removed': removed, 'flags': stats}
