"""Yellow trainers on PC's trainer engine.

Each Yellow class maps to one PC class (CLASSES); write() replaces that PC
group's parties with Yellow's, numbered as in Yellow. headers() gives each
map trainer's (class, id, event, sight, battle, end, after) text labels.
"""

import re, sys

from import_tilesets import fail, lines, num
from import_text import labels

CLASSES = {  # Yellow -> PC; leaders, E4, rival and Giovanni are scripted by hand
    'YOUNGSTER': 'YOUNGSTER', 'BUG_CATCHER': 'BUG_CATCHER', 'LASS': 'LASS', 'SAILOR': 'SAILOR',
    'JR_TRAINER_M': 'CAMPER', 'JR_TRAINER_F': 'PICNICKER', 'POKEMANIAC': 'POKEMANIAC',
    'SUPER_NERD': 'SUPER_NERD', 'HIKER': 'HIKER', 'BIKER': 'BIKER', 'BURGLAR': 'BURGLAR',
    'ENGINEER': 'ENGINEER', 'FISHER': 'FISHER', 'SWIMMER': 'SWIMMERM', 'CUE_BALL': 'ROUGHNECK',
    'GAMBLER': 'POKEFANM', 'BEAUTY': 'BEAUTY', 'PSYCHIC_TR': 'PSYCHIC_T', 'ROCKER': 'GUITARISTM',
    'JUGGLER': 'JUGGLER', 'TAMER': 'TAMER', 'BIRD_KEEPER': 'BIRD_KEEPER', 'BLACKBELT': 'BLACKBELT_T',
    'RIVAL1': 'RIVAL0', 'SCIENTIST': 'SCIENTIST', 'GIOVANNI': 'GIOVANNI', 'ROCKET': 'GRUNTM',
    'COOLTRAINER_M': 'COOLTRAINERM', 'COOLTRAINER_F': 'COOLTRAINERF', 'BRUNO': 'BRUNO',
    'BROCK': 'BROCK', 'MISTY': 'MISTY', 'LT_SURGE': 'LT_SURGE', 'ERIKA': 'ERIKA', 'KOGA': 'KOGA',
    'BLAINE': 'BLAINE', 'SABRINA': 'SABRINA', 'GENTLEMAN': 'GENTLEMAN', 'RIVAL2': 'RIVAL1',
    'RIVAL3': 'RIVAL2', 'LORELEI': 'LORELEI', 'CHANNELER': 'MEDIUM', 'AGATHA': 'AGATHA',
    'LANCE': 'CHAMPION',
}
GENERIC = set(CLASSES) - {'RIVAL1', 'RIVAL2', 'RIVAL3', 'GIOVANNI', 'BRUNO', 'BROCK', 'MISTY',
                          'LT_SURGE', 'ERIKA', 'KOGA', 'BLAINE', 'SABRINA', 'LORELEI', 'AGATHA',
                          'LANCE'}
OUT = 'data/trainers/yellow'
SPECIES = {'MR_MIME': 'MR__MIME', 'FARFETCHD': 'FARFETCH_D'}  # Yellow -> PC spelling
MOVES = {  # Gen 1 moves PC renamed or removed -> PC's nearest
    'BUBBLEBEAM': 'BUBBLE_BEAM', 'DOUBLESLAP': 'DOUBLE_SLAP', 'SOLARBEAM': 'SOLAR_BEAM',
    'SONICBOOM': 'SONIC_BOOM', 'BARRAGE': 'SEED_BOMB', 'BIDE': 'COUNTER', 'BIND': 'WRAP',
    'CLAMP': 'WHIRLPOOL', 'CONSTRICT': 'WRAP', 'FISSURE': 'MAGNITUDE', 'FURY_ATTACK': 'HORN_ATTACK',
    'FURY_SWIPES': 'SCRATCH', 'HARDEN': 'DEFENSE_CURL', 'HORN_DRILL': 'HORN_ATTACK', 'KINESIS': 'FLASH',
    'LOVELY_KISS': 'SING', 'MEGA_KICK': 'BODY_SLAM', 'MEGA_PUNCH': 'DIZZY_PUNCH', 'MIST': 'HAZE',
    'PSYWAVE': 'NIGHT_SHADE', 'SAND_ATTACK': 'MUD_SLAP', 'SLAM': 'BODY_SLAM', 'SPIKE_CANNON': 'PIN_MISSILE',
    'SUBMISSION': 'SEISMIC_TOSS', 'TAIL_WHIP': 'LEER', 'WITHDRAW': 'DEFENSE_CURL',
}


def snake(camel):
    return re.sub(r'(?<!^)([A-Z])', r'_\1', camel).upper()


def parties(Y):
    """{Yellow class: [[(level, species)] per party]}."""
    classes = [a.split()[1] for a in (l for l in lines(Y / 'constants/trainer_constants.asm'))
               if a.startswith('trainer_const ')][1:]  # skip NOBODY
    order, out, cur = [], {}, None
    for line in lines(Y / 'data/trainers/parties.asm'):
        op, _, args = line.partition(' ')
        if op == 'dw' and not out:
            order.append(args.strip())
        elif m := re.fullmatch(r'(\w+)Data:', line):
            cur = out.setdefault(classes[order.index(m[1] + 'Data')], [])
        elif op == 'db' and cur is not None:
            a = [s.strip() for s in args.split(',')]
            if a[-1] != '0':
                fail(f'party not 0-terminated: {line}')
            a = a[:-1]
            pairs = zip(a[1::2], a[2::2]) if a[0] == '$FF' else ((a[0], s) for s in a[1:])
            cur.append([(num(lv), s) for lv, s in pairs])
    return out


def learnsets(Y):
    """{species: (level-1 moves, [(level, move)])} from Yellow's data."""
    first = {}
    for p in (Y / 'data/pokemon/base_stats').glob('*.asm'):
        text = p.read_text()
        dex = re.search(r'db DEX_(\w+)', text)[1]
        row = re.search(r'^\s*db (.*?)\s*; level 1 learnset', text, re.M)[1]
        first[dex] = [m.strip() for m in row.split(',') if m.strip() != 'NO_MOVE']
    out = {}
    for lab, body in labels([Y / 'data/pokemon/evos_moves.asm']).items():
        if not lab.endswith('EvosMoves') or lab == 'EvosMovesPointerTable':
            continue
        sp = snake(lab.removesuffix('EvosMoves'))
        rows = [[s.strip() for s in l.removeprefix('db ').split(',')] for l in body if l.startswith('db ')]
        evo_end = next(i for i, r in enumerate(rows) if r == ['0'])
        learn = [(num(r[0]), r[1]) for r in rows[evo_end + 1:] if r != ['0']]
        out[sp] = (first.get(sp, []), learn)
    return out


def default_moves(sets, species, level):
    """Gen 1 WriteMonMoves: level-1 moves, then each learned move, keeping the last 4."""
    known, learn = sets[species]
    known = list(known)
    for lv, mv in learn:
        if lv > level:  # Gen 1 stops at the first later entry, even if out of order
            break
        if mv not in known:
            known = (known + [mv])[-4:]
    return known + ['NO_MOVE'] * (4 - len(known))


def special_moves(Y):
    """{(Yellow class, id): [(party slot, move slot, move)]}."""
    out, key = {}, None
    for line in lines(Y / 'data/trainers/special_moves.asm'):
        a = [s.strip() for s in line.removeprefix('db ').split(',')]
        if not line.startswith('db '):
            continue
        if key is None and len(a) == 2:
            key = (a[0], num(a[1]))
            out[key] = []
        elif a == ['0']:
            key = None
        elif key is not None:
            out[key].append((num(a[0]), num(a[1]), a[2]))
    return out


def group_body(Y, yc, sets, special, name):
    out = []
    for i, party in enumerate(parties(Y)[yc], 1):
        patch = special.get((yc, i), [])
        out.append(f'\tdef_trainer {i}, "{name}"')
        for k, (lv, sp) in enumerate(party, 1):
            out.append(f'\ttr_mon {lv}, {SPECIES.get(sp, sp)}')
            if patch:  # one mon with moves means all need them
                moves = default_moves(sets, sp, lv)
                for p, ms, mv in patch:
                    if p == k:
                        moves[ms - 1] = mv
                moves = dict.fromkeys(MOVES.get(m, m) for m in moves if m != 'NO_MOVE')
                out.append('\ttr_moves ' + ', '.join(moves))
        out += ['\tend_trainer', '']
    return '\n'.join(out)


def write(Y, pc, header):
    """data/trainers/yellow/<Group>.asm, INCLUDEd from parties.asm in place of PC's parties."""
    path = pc / 'data/trainers/parties.asm'
    src = path.read_text()
    sets, special = learnsets(Y), special_moves(Y)
    (pc / OUT).mkdir(exist_ok=True)
    for yc, pcc in CLASSES.items():
        start = src.index(f'\tdef_trainer_class {pcc}\n')
        end = src.find('\nSECTION ', start)
        end = len(src) if end < 0 else end + 1
        group = re.findall(r'^SECTION "(\w+)Group", ROMX$', src[:start], re.M)[-1]
        inc = f'{OUT}/{group}.asm'
        body = (pc / inc).read_text() if 'INCLUDE' in src[start:end] else src[start:end]
        names = set(re.findall(r'def_trainer \w+, "([^"]*)"', body))
        # leaders keep PC's one name; Yellow's other trainers are unnamed
        name = names.pop() if len(names) == 1 and yc not in GENERIC else ''
        (pc / inc).write_text(header + group_body(Y, yc, sets, special, name))
        src = src[:start] + f'\tdef_trainer_class {pcc}\nINCLUDE "{inc}"\n\n' + src[end:]
    path.write_text(src)
    balance(Y, pc)


def headers(Y, name):
    """{TEXT id: (Yellow class or species, id or level, event, sight, battle, end, after labels)} for one map."""
    p = Y / f'scripts/{name}.asm'
    if not p.exists():
        return {}
    body = labels([p])
    heads = {lab: [s.strip() for s in b[0].removeprefix('trainer ').split(',')]
             for lab, b in body.items() if b and b[0].startswith('trainer ')}
    objs = {}
    for o in lines(Y / f'data/maps/objects/{name}.asm'):
        a = [s.strip() for s in o.removeprefix('object_event ').split(',')]
        if o.startswith('object_event ') and len(a) == 8:  # trainer, or static Pokémon and level
            objs[a[5]] = (a[6].removeprefix('OPP_'), num(a[7]))
    impls = {}
    for line in lines(p):
        if m := re.match(r'dw_const (\w+),\s*(TEXT_\w+)', line):
            impls[m[2]] = m[1]
    out = {}
    for tid, (yc, i) in objs.items():
        hl = [l.split(', ')[1] for l in body.get(impls.get(tid, ''), []) if l.startswith('ld hl, ')]
        if len(hl) == 1 and hl[0] in heads:
            ev, sight, b, e, a = heads[hl[0]]
            out[tid] = (yc, i, ev, num(sight), b, e, a)
    return out


def balance(Y, pc):
    """Gen 1 class stats in PC's attribute and DV tables: Yellow's prize money (PC pays 4x base x level),
    AI items (once per Yellow use, up to 2), move choices as AI flags, its 9/8/8/8 DVs and no EVs."""
    ycls = [a.split()[1] for a in lines(Y / 'constants/trainer_constants.asm') if a.startswith('trainer_const ')][1:]
    money = [num(l.split(',')[1]) for l in lines(Y / 'data/trainers/pic_pointers_money.asm') if l.startswith('pic_money ')]
    choices = [l.split(';')[0].replace(',', ' ').split()[1:] for l in lines(Y / 'data/trainers/move_choices.asm')
               if l.startswith('move_choices')]
    ais = [l.split(';')[0].removeprefix('dbw ').replace(' ', '').split(',') for l in lines(Y / 'data/trainers/ai_pointers.asm')
           if l.startswith('dbw ')]
    body, cur = {}, None
    for l in lines(Y / 'engine/battle/trainer_ai.asm'):
        if re.fullmatch(r'\w+:', l):  # a routine ends at the next top-level label
            cur = body.setdefault(l[:-1], []) if l.endswith('AI:') else None
        elif cur is not None:
            cur.append(l)
    assert len(ycls) == len(money) == len(choices) == len(ais)
    pcls = [l.split()[1] for l in lines(pc / 'constants/trainer_constants.asm') if l.startswith('trainerclass ')][1:]
    flags = {'1': 'AI_BASIC', '2': 'AI_SETUP', '3': 'AI_TYPES'}
    attrs, dvs = (pc / 'data/trainers/attributes.asm'), (pc / 'data/trainers/dvs.asm')
    a_src, d_src = attrs.read_text(), dvs.read_text()
    a_ent = list(re.finditer(r'\tdb [^\n]*; items\n\tdb [^\n]*; base reward\n\tdw [^\n]*\n\tdw [^\n]*\n', a_src))
    d_ent = list(re.finditer(r'^\tdb +\d+, (?:PERFECT_DVS|\$\w\w, \$\w\w, \$\w\w), +(\w+)', d_src, re.M))
    a_new, d_new = {}, {}
    for yc, cash, ch, (uses, ai) in zip(ycls, money, choices, ais):
        if yc not in CLASSES:
            continue
        i = pcls.index(CLASSES[yc])
        code = body.get(ai, [])
        item = next((snake(m[1]) for l in code if (m := re.fullmatch(r'jp (?:c, )?AIUse(\w+)', l))), '0')
        items = f'{item}, {item if item != "0" and num(uses) > 1 else 0}'
        use = ' + '.join([*(['CONTEXT_USE'] if item != '0' else []),
                          *(['SWITCH_SOMETIMES'] if any('AISwitchIfEnoughMons' in l for l in code) else [])]) or '0'
        ai_flags = ' + '.join(flags[c] for c in ch) or 'NO_AI'
        a_new[i] = (f'\tdb {items} ; items\n\tdb {max(1, int(cash / 400 + .5))} ; base reward\n'
                    f'\tdw {ai_flags}\n\tdw {use}\n')
        d_new[i] = f'\tdb   0, $89, $88, $88, {d_ent[i][1]}'
    for ents, new, path, src in ((a_ent, a_new, attrs, a_src), (d_ent, d_new, dvs, d_src)):
        for i in sorted(new, reverse=True):
            src = src[:ents[i].start()] + new[i] + src[ents[i].end():]
        path.write_text(src)
    encounter_music(Y, pc, pcls)


def encounter_music(Y, pc, pcls):
    """Yellow's three trainer-sighting themes (evil, female, else male) as PC's
    closest: Rocket, Lass and Youngster encounters."""
    kinds, cur = {}, None
    for l in lines(Y / 'data/trainers/encounter_types.asm'):
        if l.endswith('::'):
            cur = {'FemaleTrainerList::': 'LASS', 'EvilTrainerList::': 'ROCKET'}[l]
        elif l.startswith('db OPP_'):
            kinds[l.split()[1].removeprefix('OPP_')] = cur
    path = pc / 'data/trainers/encounter_music.asm'
    src = path.read_text().split('\n')
    rows = [i for i, l in enumerate(src) if l.startswith('\tdb MUSIC_')]
    if unknown := set(kinds) - set(CLASSES) - {'UNUSED_JUGGLER', 'CHIEF'}:
        sys.exit(f'import_trainers: unknown encounter classes {unknown}')
    for yc in sorted(GENERIC):  # all before ARIANA, the table's end (it has no bound check)
        row = rows[pcls.index(CLASSES[yc]) + 1]
        music = f'MUSIC_{kinds.get(yc, "YOUNGSTER")}_ENCOUNTER'
        src[row] = re.sub(r'MUSIC_\w+', music, src[row], count=1)
    path.write_text('\n'.join(src))
