#!/usr/bin/env python3
"""Assemble each generated map file (and the data fragments) with rgbasm in
isolation, against PC's macros/constants with the generated constant
files swapped in. Symbols that only exist at link time (labels, RAM,
trainer ids) are left for the linker, so this checks syntax, macro arguments
and every constant that macros test with `if`/`assert`.

    python3 utils/yellow/check_asm.py [--out utils/yellow/out] [-j N]

Exit status is non-zero if any file fails.
"""

import argparse
import os
import re
import shutil
import subprocess
import sys
import tempfile
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

HERE = Path(__file__).resolve().parent
PC_ROOT = HERE.parent.parent


def build_tree(out, tmp):
    """PC's constants/macros with the generated (complete) files swapped in.
    Event flags: the live file, which --apply keeps merged with Yellow's."""
    for d in ('constants', 'macros'):
        shutil.copytree(PC_ROOT / d, tmp / d)
    (tmp / 'data/text').mkdir(parents=True)
    shutil.copy(PC_ROOT / 'data/text/huffman_model.inc', tmp / 'data/text/huffman_model.inc')
    shutil.copy(PC_ROOT / 'includes.asm', tmp / 'includes.asm')
    for p in (out / 'constants').glob('*.asm'):
        shutil.copy(p, tmp / 'constants' / p.name)
    ev = (tmp / 'constants/event_flags.asm').read_text()
    missing = [f for f in re.findall(r'^\tconst (\w+)', (out / 'yellow_event_flags.asm').read_text(), re.M)
               if not re.search(rf'^\tconst {f}\b', ev, re.M)]
    if missing:   # not applied yet: append so the map files still check
        ev = ev.replace('\tconst_next', ''.join(f'\tconst {f}\n' for f in missing) + '\tconst_next', 1)
        ev = re.sub(r'\tconst_next \$\w+\n', '', ev)
        (tmp / 'constants/event_flags.asm').write_text(ev)
    shutil.copytree(out / 'maps', tmp / 'maps', ignore=shutil.ignore_patterns('*.ablk'))
    for p in (PC_ROOT / 'maps').glob('*.asm'):   # PC's own maps (link rooms)
        if not (tmp / 'maps' / p.name).exists():
            shutil.copy(p, tmp / 'maps' / p.name)
    shutil.copytree(out / 'data', tmp / 'gen_data')


def assemble(tmp, rel, body):
    src = tmp / f'check_{re.sub(r"[^A-Za-z0-9]", "_", rel)}.asm'
    src.write_text('INCLUDE "includes.asm"\n' + body)
    r = subprocess.run(['rgbasm', '-I', str(tmp), '-o', os.devnull, str(src)],
                       capture_output=True, text=True, cwd=tmp)
    return rel, r.returncode, (r.stderr or '').strip()


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--out', default=str(HERE / 'out'))
    ap.add_argument('-j', type=int, default=os.cpu_count() or 4)
    ap.add_argument('maps', nargs='*', help='only these map names')
    args = ap.parse_args()
    out = Path(args.out)
    with tempfile.TemporaryDirectory() as t:
        tmp = Path(t)
        build_tree(out, tmp)
        jobs = []
        names = args.maps or sorted(p.stem for p in (out / 'maps').glob('*.asm'))
        for n in names:
            jobs.append((f'maps/{n}.asm', f'SECTION "m", ROMX\nINCLUDE "maps/{n}.asm"\n'))
        if not args.maps:
            jobs.append(('data/maps/attributes.asm',
                         'SECTION "a", ROMX\nINCLUDE "gen_data/maps/attributes.asm"\n'))
            jobs.append(('data/maps/scripts.asm (all maps, section sizes)',
                         'INCLUDE "gen_data/maps/scripts.asm"\n'))
            jobs.append(('data/maps/maps.asm', 'SECTION "a", ROMX\nINCLUDE "gen_data/maps/maps.asm"\n'))
            jobs.append(('data/wild/yellow_grass.asm',
                         'SECTION "a", ROMX\nG:\nINCLUDE "gen_data/wild/yellow_grass.asm"\n'))
            jobs.append(('data/wild/yellow_water.asm',
                         'SECTION "a", ROMX\nW:\nINCLUDE "gen_data/wild/yellow_water.asm"\n'))
        fails = 0
        with ThreadPoolExecutor(args.j) as ex:
            for rel, rc, err in ex.map(lambda j: assemble(tmp, *j), jobs):
                if rc:
                    fails += 1
                    print(f'FAIL {rel}\n{err}\n')
        print(f'{len(jobs) - fails}/{len(jobs)} assembled')
        sys.exit(1 if fails else 0)


if __name__ == '__main__':
    main()
