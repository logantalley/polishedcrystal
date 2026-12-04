#!/usr/bin/env python3
"""Convert Yellow's 396 trainer parties to Polished Crystal's format.

    python3 utils/yellow/convert_parties.py

Writes (STAGED, not wired into the build):

  utils/yellow/out/parties.asm            full replacement for data/trainers/parties.asm:
                                          the live file with every class Yellow uses
                                          rewritten with Yellow's parties
  utils/yellow/out/trainer_constants.asm  full replacement for constants/trainer_constants.asm
                                          (per-class trainer ID consts for those classes)
  utils/yellow/out/trainer_ids.asm        just the Yellow classes' const lists
  utils/yellow/out/trainer_index.json     (Yellow class, party index) -> PC class, ID, name

WIRED (wave 2): the output now lives in data/trainers/parties.asm and
constants/trainer_constants.asm (the staged copies were removed); only
out/trainer_index.json is still read (by import.py). This tool is frozen: it
reads PC's pre-port Kanto maps for trainer names, so it must be run against
the pre-wave-2 tree (commit b11b37b) and its output copied over by hand.
Hand edits to the live parties are fine.

Classes Yellow does not use keep PC's parties and consts. Species and levels
are Yellow's. Regular trainers get PC's default level-up moves; parties with
Yellow special movesets and boss parties get tr_moves (Yellow's moves through
move_map.json). Bosses also get held items. Names: Yellow trainers have none,
so a trainer on the same map and class as a PC Kanto trainer takes that PC
trainer's name; the rest get deterministic names from per-gender pools.
"""

import json
import re
import sys
from collections import defaultdict
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import yellow_data as yd  # noqa: E402
import make_maps  # noqa: E402

ROOT = yd.ROOT
OUT = yd.OUT

FEMALE_CLASSES = {'LASS', 'JR_TRAINER_F', 'BEAUTY', 'COOLTRAINERF', 'CHANNELER', 'SWIMMERF', 'GRUNTF'}
LEADERS = {'BROCK', 'MISTY', 'LT_SURGE', 'ERIKA', 'KOGA', 'BLAINE', 'SABRINA'}
ELITE = {'LORELEI', 'BRUNO', 'AGATHA', 'CHAMPION'}
# classes whose trainer IDs stay raw numbers (no per-trainer constant)
RAW_ID_CLASSES = LEADERS | ELITE | {'PROF_OAK'}
BOSS_CLASSES = LEADERS | ELITE | {'PROF_OAK', 'GIOVANNI', 'JESSIE_JAMES', 'BLUE_RIVAL1', 'BLUE_RIVAL2', 'BLUE_CHAMPION'}
BOSS_NAMES = {
    'BROCK': 'Brock', 'MISTY': 'Misty', 'LT_SURGE': 'Surge', 'ERIKA': 'Erika', 'KOGA': 'Koga',
    'BLAINE': 'Blaine', 'SABRINA': 'Sabrina', 'LORELEI': 'Lorelei', 'BRUNO': 'Bruno',
    'AGATHA': 'Agatha', 'CHAMPION': 'Lance', 'PROF_OAK': 'Oak', 'GIOVANNI': 'Giovanni',
    'JESSIE_JAMES': '& James', 'BLUE_RIVAL1': '<RIVAL>', 'BLUE_RIVAL2': '<RIVAL>',
    'BLUE_CHAMPION': '<RIVAL>',
}
# per-party ID constants for multi-party bosses, in Yellow's order. The rival
# variants keep Yellow's order, so `base + wRivalStarter` still picks the team
# (RIVAL_STARTER_JOLTEON = 1, FLAREON = 2, VAPOREON = 3).
BOSS_IDS = {
    'BLUE_RIVAL1': ['RIVAL1_OAKS_LAB', 'RIVAL1_ROUTE_22', 'RIVAL1_CERULEAN'],
    'BLUE_RIVAL2': ['RIVAL2_SS_ANNE',
                    'RIVAL2_TOWER_JOLTEON', 'RIVAL2_TOWER_FLAREON', 'RIVAL2_TOWER_VAPOREON',
                    'RIVAL2_SILPH_JOLTEON', 'RIVAL2_SILPH_FLAREON', 'RIVAL2_SILPH_VAPOREON',
                    'RIVAL2_ROUTE22_JOLTEON', 'RIVAL2_ROUTE22_FLAREON', 'RIVAL2_ROUTE22_VAPOREON'],
    'BLUE_CHAMPION': ['CHAMPION_JOLTEON', 'CHAMPION_FLAREON', 'CHAMPION_VAPOREON'],
    'GIOVANNI': ['GIOVANNI_HIDEOUT', 'GIOVANNI_SILPH', 'GIOVANNI_GYM'],
    'JESSIE_JAMES': ['JESSIE_JAMES_MT_MOON', 'JESSIE_JAMES_HIDEOUT', 'JESSIE_JAMES_TOWER', 'JESSIE_JAMES_SILPH'],
}

TYPE_ITEMS = {
    'NORMAL': 'SILK_SCARF', 'FIRE': 'CHARCOAL', 'WATER': 'MYSTIC_WATER', 'ELECTRIC': 'MAGNET',
    'GRASS': 'MIRACLE_SEED', 'ICE': 'NEVERMELTICE', 'FIGHTING': 'BLACK_BELT', 'POISON': 'POISON_BARB',
    'GROUND': 'SOFT_SAND', 'FLYING': 'SHARP_BEAK', 'PSYCHIC_TYPE': 'TWISTEDSPOON', 'BUG': 'SILVERPOWDER',
    'ROCK': 'HARD_STONE', 'GHOST': 'SPELL_TAG', 'DRAGON': 'DRAGON_FANG',
}

MALE_NAMES = """Ben Calvin Dan Joey Dillon Eddie Greg Josh Kent Rick Doug Sammy Robby Gene Andy
Brent Chad Corey Dale Derek Drew Earl Floyd Glen Hank Ira Jack Jeff Kirk Lane Lou
Marco Milo Ned Nolan Otto Paul Quinn Ray Reed Rod Ross Russ Seth Shane Stan Ted
Tim Tony Vance Walt Wes Zack Alan Brad Cliff Dave Ernie Fred Gil Hal Ivan Jay Ken
Leon Mark Nate Oscar Pete Rex Sid Tom Vic Will Abe Burt Clay Dean Eli Fritz Gus
Herb Jake Karl Lyle Mitch Neil Orson Phil Roy Sam Tad Ugo Van Wade Yuri Zeke Aaron
Bryce Carl Dirk Ethan Frank Garth Hugo Ike Jude Kyle Lloyd Max Noel Owen Pat Rudy
Saul Troy Vern Wyatt""".split()
FEMALE_NAMES = """Janice Sally Robin Crissy Haley Ann Dana Iris Reli Ali Ellen Kay Lea Mia Nina
Olive Pam Rita Sue Tina Una Vera Wendy Yoko Zoe Amy Beth Cara Dee Eve Faye Gail Hope
Ivy Jill Kim Lola Mae Nell Opal Peg Rae Sara Tess Val Bree Cleo Dot Edie Fern Gwen
Holly Ida Joy Kate Lily Mona Nora Ora Pia Rose Sky Tara Uma Viv Willa Abby Bonnie
Celia Daisy Elsa Flora Grace Hazel Irene June Kara Lara Maya Nadia Paige Ruth Stella
Thea Vicky Wren""".split()

MAP_ALIASES = {'MountMoon': 'MtMoon', 'SafariZoneHub': 'SafariZoneCenter'}


def yellow_map_of_pc(name):
    for a, b in MAP_ALIASES.items():
        if name.startswith(a):
            name = b + name[len(a):]
    m = re.match(r'(Route\d+)(North|South|East|West)$', name)
    return m.group(1) if m else name


def pc_trainer_names():
    """{(pc class, id token): name} from the live parties"""
    out, cls = {}, None
    for line in (ROOT / 'data/trainers/parties.asm').read_text().splitlines():
        m = re.match(r'\tdef_trainer_class (\w+)', line)
        if m:
            cls = m.group(1)
        m = re.match(r'\tdef_trainer (\w+), "(.*)"', line)
        if m:
            out[(cls, m.group(1))] = m.group(2)
    return out


def pc_map_trainers():
    """{(yellow-style map label, pc class): [names in file order]}"""
    names = pc_trainer_names()
    out = defaultdict(list)
    for f in sorted((ROOT / 'maps').glob('*.asm')):
        for m in re.finditer(r'^\s*(?:generictrainer|trainer|loadtrainer)\s+(\w+),\s*(\w+)', f.read_text(), re.M):
            n = names.get((m.group(1), m.group(2)))
            if n and n not in out[(yellow_map_of_pc(f.stem), m.group(1))]:
                out[(yellow_map_of_pc(f.stem), m.group(1))].append(n)
    return out


def default_moves(species, level, base, learnsets):
    """Gen 1 trainer moveset: level-1 moves, then each learnset move up to
    `level`, shifting the oldest out when full"""
    moves = list(base[species][0])
    for lv, mv in learnsets.get(species, []):
        if lv > level:
            break
        if mv in moves:
            continue
        if len(moves) == 4:
            moves.pop(0)
        moves.append(mv)
    return moves


def ident(name):
    return re.sub(r'[^A-Z0-9]', '', name.upper())


def main():
    species_map = make_maps.species_map()
    move_map = make_maps.move_map()
    class_map, missing = make_maps.class_map()
    assert not missing, missing
    parties = yd.yellow_parties()
    assert len(parties) == 396, len(parties)
    special = yd.yellow_special_moves()
    base = yd.yellow_base_moves_and_types()
    learnsets = yd.yellow_learnsets()
    objects = yd.yellow_trainer_objects()
    pc_classes = yd.pc_classes()

    # where each Yellow party is used on a map
    used_on = defaultdict(list)
    for mapname, ycls, idx in objects:
        used_on[(ycls, idx)].append(mapname)

    # PC class per party; bosses have no location comment: use their maps
    for p in parties:
        if not p['location']:
            p['location'] = ', '.join(used_on.get((p['class'], p['index']), [])) or 'Unused'
        pcc = class_map[p['class']]
        if p['class'] == 'ROCKET' and p['section'] == 'Jessie & James':
            pcc = 'JESSIE_JAMES'
        p['pc_class'] = pcc
    by_class = defaultdict(list)
    for p in parties:
        by_class[p['pc_class']].append(p)
    order = [c for c in pc_classes if c in by_class]
    assert len(order) == len(by_class)

    # names: reuse PC Kanto trainers on the same map and class
    pc_map = pc_map_trainers()
    taken = defaultdict(set)
    for mapname, ycls, idx in objects:
        p = next(q for q in parties if q['class'] == ycls and q['index'] == idx)
        if p.get('name') or p['pc_class'] in BOSS_CLASSES:
            continue
        pool = pc_map.get((mapname, p['pc_class']), [])
        while pool:
            n = pool.pop(0)
            if n not in taken[p['pc_class']] and len(n) <= 10 and '&' not in n:
                p['name'], p['name_source'] = n, 'pc'
                taken[p['pc_class']].add(n)
                break
    # the rest: deterministic pools, cycling from an offset per class
    for cls in order:
        pool = FEMALE_NAMES if cls in FEMALE_CLASSES else MALE_NAMES
        k = sum(map(ord, cls)) % len(pool)
        for p in by_class[cls]:
            if cls in BOSS_CLASSES:
                p['name'], p['name_source'] = BOSS_NAMES[cls], 'boss'
                continue
            if p.get('name'):
                continue
            while pool[k % len(pool)] in taken[cls]:
                k += 1
            p['name'], p['name_source'] = pool[k % len(pool)], 'generated'
            taken[cls].add(p['name'])
            k += 1

    # trainer IDs
    live_consts = (ROOT / 'constants/trainer_constants.asm').read_text()
    replaced = set(order)
    removed = set()
    for cls, body in re.findall(r'^\ttrainerclass (\w+)\n((?:\tconst .*\n)*)', live_consts, re.M):
        if cls in replaced:
            removed |= set(re.findall(r'const (\w+)', body))
    reserved = (yd.pc_symbols() - removed) | set(pc_classes)
    ids_used = set()
    for cls in order:
        ps = by_class[cls]
        if cls in BOSS_IDS:
            assert len(BOSS_IDS[cls]) == len(ps), cls
        for i, p in enumerate(ps, 1):
            p['pc_index'] = i
            if cls in RAW_ID_CLASSES:
                p['pc_id'] = str(i)
                continue
            if cls in BOSS_IDS:
                c = BOSS_IDS[cls][i - 1]
            else:
                c = ident(p['name'])
                if c in reserved or c in ids_used:
                    c = f'{cls}_{c}'
                n = 2
                while c in reserved or c in ids_used:
                    c = f'{cls}_{ident(p["name"])}{n}'
                    n += 1
            assert c not in reserved and c not in ids_used, c
            ids_used.add(c)
            p['pc_id'] = c

    # moves and items
    def moves_for(p):
        key = (p['class'], p['index'])
        if key not in special and p['pc_class'] not in BOSS_CLASSES:
            return None
        out = []
        for slot, (lv, sp) in enumerate(p['mons'], 1):
            mv = default_moves(sp, lv, base, learnsets) + [None] * 4
            mv = mv[:4]
            for (s, ms), m in special.get(key, {}).items():
                if s == slot:
                    mv[ms - 1] = m
            pcm = []
            for m in mv:
                if m and move_map[m] not in pcm:
                    pcm.append(move_map[m])
            out.append(pcm)
        return out

    def items_for(p):
        cls = p['pc_class']
        if cls not in BOSS_CLASSES:
            return None
        n = len(p['mons'])
        ace = max(range(n), key=lambda i: (p['mons'][i][0], i))
        all_items = cls in ELITE or cls == 'BLUE_CHAMPION' or p.get('pc_id') == 'GIOVANNI_GYM'
        early = p['mons'][ace][0] < 20
        out = []
        for i, (lv, sp) in enumerate(p['mons']):
            t = base[sp][1][0]
            if i == ace:
                out.append('ORAN_BERRY' if early else 'LEFTOVERS' if all_items else 'SITRUS_BERRY')
            elif all_items:
                out.append(TYPE_ITEMS.get(t, 'SITRUS_BERRY'))
            else:
                out.append(None)
        return out

    # emit groups
    groups = {}
    for cls in order:
        lines = []
        for p in by_class[cls]:
            lines.append(f'\n\t; Yellow {p["class"]} #{p["index"]}: {p["location"]}')
            lines.append(f'\tdef_trainer {p["pc_id"]}, "{p["name"]}"')
            mv = moves_for(p)
            it = items_for(p)
            for i, (lv, sp) in enumerate(p['mons']):
                s = species_map[sp]
                if it and it[i]:
                    s += f' @ {it[i]}'
                lines.append(f'\ttr_mon {lv}, {s}')
                if mv:
                    assert mv[i], (p['class'], p['index'], sp)
                    lines.append('\t\ttr_moves ' + ', '.join(mv[i]))
            lines.append('\tend_trainer')
            p['has_moves'] = bool(mv)
        groups[cls] = '\n'.join(lines) + '\n'

    live = (ROOT / 'data/trainers/parties.asm').read_text()
    for cls in order:
        m = re.search(rf'^\tdef_trainer_class {cls}\n', live, re.M)
        assert m, cls
        start = m.end()
        nxt = re.compile(r'\n+(?=SECTION |ENDSECTION|; )').search(live, start)
        end = nxt.start() if nxt else len(live.rstrip('\n'))
        live = live[:start] + groups[cls] + live[end:]
    head = '; STAGED by utils/yellow/convert_parties.py: Yellow parties. Do not edit by hand.\n'
    OUT.mkdir(parents=True, exist_ok=True)
    live = live[len(head):] if live.startswith(head) else live
    (OUT / 'parties.asm').write_text(head + live.rstrip('\n') + '\n')

    # constants
    frag = []
    consts = live_consts
    for cls in order:
        ids = [p['pc_id'] for p in by_class[cls] if cls not in RAW_ID_CLASSES]
        body = ''.join(f'\tconst {c}\n' for c in ids)
        frag.append(f'\ttrainerclass {cls}\n{body}')
        consts, n = re.subn(rf'^\ttrainerclass {cls}\n(?:\tconst .*\n)*', f'\ttrainerclass {cls}\n{body}', consts, flags=re.M)
        assert n == 1, cls
    (OUT / 'trainer_constants.asm').write_text(consts)
    (OUT / 'trainer_ids.asm').write_text(
        '; STAGED by utils/yellow/convert_parties.py: trainer ID consts of the classes Yellow uses.\n\n'
        + '\n'.join(frag))
    (OUT / 'removed_trainer_ids.txt').write_text(''.join(f'{c}\n' for c in sorted(removed - ids_used)))

    # index
    index = {}
    for p in parties:
        index[f'{p["class"]},{p["index"]}'] = {
            'yellow_class': p['class'], 'yellow_index': p['index'],
            'pc_class': p['pc_class'], 'pc_id': p['pc_id'], 'pc_index': p['pc_index'],
            'name': p['name'], 'name_source': p['name_source'],
            'location': p['location'], 'unused': p['location'] == 'Unused', 'maps': used_on.get((p['class'], p['index']), []),
            'tr_moves': p['has_moves'],
        }
    (OUT / 'trainer_index.json').write_text(json.dumps(index, indent=1, ensure_ascii=False) + '\n')
    print(f'{len(parties)} parties in {len(order)} PC classes -> {OUT}')


if __name__ == '__main__':
    main()
