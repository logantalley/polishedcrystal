"""Yellow's wild Pokémon (grass and water) as PC's Kanto tables.

Yellow indexes WildDataPointers by map; each map's data holds a grass and a
water list of 10 (level, species), each with an encounter rate (0: none).
"""

import re

from import_tilesets import lines, num
from import_trainers import SPECIES


def tables(Y):
    """{'grass'|'water': [(map, rate, [(level, species)])]} in Yellow's map order."""
    maps = [l.split()[1].rstrip(',') for l in lines(Y / 'constants/map_constants.asm')
            if l.startswith('map_const ')]
    ptrs = [l.split()[1] for l in lines(Y / 'data/wild/grass_water.asm')
            if l.startswith('dw ') and l.split()[1] != '-1']
    data, cur = {}, None
    for path in sorted((Y / 'data/wild/maps').glob('*.asm')):
        for line in lines(path):
            if m := re.fullmatch(r'(\w+):', line):
                label = m[1]
            elif m := re.fullmatch(r'def_(grass|water)_wildmons (\w+)', line):
                cur = data.setdefault(label, {})[m[1]] = [num(m[2]), []]
            elif line.startswith('db '):
                lv, sp = (s.strip() for s in line[3:].split(','))
                cur[1].append((num(lv), SPECIES.get(sp, sp)))
    assert len(maps) == len(ptrs), (len(maps), len(ptrs))
    out = {'grass': [], 'water': []}
    for mp, ptr in zip(maps, ptrs):
        for kind, (rate, mons) in data.get(ptr, {}).items():
            if rate:
                assert len(mons) == 10, (ptr, kind)
                out[kind].append((mp, rate, mons))
    return out


def write(Y, pc, header):
    """data/wild/kanto_grass.asm, kanto_water.asm and the fishing data."""
    write_fish(Y, pc, header)
    for kind, maps in tables(Y).items():
        body = [header.rstrip('\n'), f'; Kanto Pokémon in {kind}: Yellow\'s, rate out of 256', '']
        for mp, rate, mons in maps:
            body += [f'\tdef_{kind}_wildmons {mp}', f'\tdb {rate} ; encounter rate',
                     *(f'\twildmon {lv}, {sp}' for lv, sp in mons), f'\tend_{kind}_wildmons', '']
        (pc / f'data/wild/kanto_{kind}.asm').write_text('\n'.join(body + ['\tdb -1 ; end', '']))


def super_rod(Y):
    """[(map, [(species, level)] * 4)]: Yellow's Super Rod maps, 40/30/20/10% slots."""
    out = []
    for line in lines(Y / 'data/wild/super_rod.asm'):
        a = [s.strip() for s in line[3:].split(',')] if line.startswith('db ') else []
        if len(a) == 9:
            out.append((a[0], [(SPECIES.get(s, s), num(l)) for s, l in zip(a[1::2], a[2::2])]))
    return out


def good_rod(Y):
    """[(species, level)]: Yellow's Good Rod, half each."""
    return [(SPECIES.get(s, s), num(l)) for l, s in
            (map(str.strip, l[3:].split(',')) for l in lines(Y / 'data/wild/good_rod.asm') if l.startswith('db '))]


def write_fish(Y, pc, header):
    """Fish groups: FISHGROUP_NONE (Old and Good Rods only) and one per Super Rod map."""
    maps = super_rod(Y)
    good = good_rod(Y)
    assert len(good) == 2
    (pc / 'constants/yellow_fishgroup_constants.asm').write_text(header + '\n'.join(
        ['; FishGroup indexes (see data/wild/fish.asm)', '\tconst_def', '\tconst FISHGROUP_NONE ; no Super Rod fish',
         *(f'\tconst FISHGROUP_{mp}' for mp, _ in maps), 'DEF NUM_FISHGROUPS EQU const_value', '']))
    (pc / 'data/wild/fishmon_maps.asm').write_text(header + '\n'.join(
        ['MACRO fishmon_map', '\tmap_id \\1', '\tdb \\2 ; fish group', 'ENDM', '', 'FishMonMaps:',
         *(f'\tfishmon_map {mp}, FISHGROUP_{mp}' for mp, _ in maps), '\tdb -1', '']))
    entry = lambda pct, sp, lv: f'\tfishentry {pct} percent{" - 1" if pct < 100 else ""}, {sp}, {lv}'
    body = [header.rstrip('\n'),
            "; Yellow's fishing: the Old Rod always bites; the Good and Super Rods bite half the time.",
            'MACRO fishgroup', '; Good Rod chance, Super Rod chance, old rod, good rod, super rod',
            '\tdb \\1, \\2', '\tdw \\3, \\4, \\5', 'ENDM', '', 'FishGroups:',
            '; entries correspond to FISHGROUP_* constants', '\ttable_width FISHGROUP_DATA_LENGTH',
            '\tfishgroup 50 percent + 1, 0, .Old, .Good, .Good ; FISHGROUP_NONE',
            *(f'\tfishgroup 50 percent + 1, 50 percent + 1, .Old, .Good, .{mp}' for mp, _ in maps),
            '\tassert_table_length NUM_FISHGROUPS', '',
            'MACRO fishentry', '; highest roll (cumulative chance - 1), species, level',
            '\tdb \\1', '\tdp \\2', '\tdb \\3', 'ENDM', '',
            '.Old: ; one Magikarp, thrice: the Pokédex reads 3 Old Rod entries',
            *(entry(100, 'MAGIKARP', 5) for _ in range(3)),
            '.Good: ; exactly half each; 4 entries for the Pokédex',
            *(f'\tfishentry {64 * i + 63}, {sp}, {lv}' for i, (sp, lv) in enumerate([good[0]] * 2 + [good[1]] * 2))]
    for mp, mons in maps:
        body += [f'.{mp}:', *(entry(pct, sp, lv) for pct, (sp, lv) in zip((40, 70, 90, 100), mons))]
    (pc / 'data/wild/fish.asm').write_text('\n'.join(body + ['']))
