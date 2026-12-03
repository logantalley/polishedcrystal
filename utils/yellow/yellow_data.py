"""Shared parsers for pokeyellow (read-only source) and this repo.

Used by make_maps.py, convert_parties.py and tests/test_yellow_parties.py.
"""

import os
import re
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
YELLOW = Path(os.environ.get('POKEYELLOW', '/home/user/pokeyellow'))
OUT = ROOT / 'utils/yellow/out'


def consts(path, stop=None):
    """`const X` names in order (const_skip and const_def ignored)"""
    text = Path(path).read_text()
    if stop:
        text = text.split(stop, 1)[0]
    return re.findall(r'^\s*(?:const|trainer_const)\s+(\w+)', text, re.M)


# --- Yellow ---------------------------------------------------------------

def yellow_species():
    """species consts, internal-index order, without NO_MON"""
    names = consts(YELLOW / 'constants/pokemon_constants.asm')
    return [n for n in names if n != 'NO_MON' and not n.startswith('RIVAL_STARTER')]


def yellow_moves():
    names = consts(YELLOW / 'constants/move_constants.asm')
    return names[1:names.index('STRUGGLE') + 1]


def yellow_items():
    """item consts in id order: regular items, then HM_*, then TM_*"""
    text = (YELLOW / 'constants/item_constants.asm').read_text()
    out = []
    for m in re.finditer(r'^\s*(const|add_hm|add_tm)\s+(\w+)', text, re.M):
        kind, name = m.groups()
        if kind == 'const':
            if name.startswith(('HM_', 'TM_')) and name in ('HM_', 'TM_'):
                continue
            out.append(name)
        elif kind == 'add_hm':
            out.append('HM_' + name)
        else:
            out.append('TM_' + name)
    return out


def yellow_tmhm_moves():
    """{'TM_MEGA_PUNCH': ('TM01', 'MEGA_PUNCH'), 'HM_CUT': ('HM01', 'CUT'), ...}"""
    text = (YELLOW / 'constants/item_constants.asm').read_text()
    out = {}
    hms = re.findall(r'^\s*add_hm\s+(\w+)', text, re.M)
    tms = re.findall(r'^\s*add_tm\s+(\w+)', text, re.M)
    for i, m in enumerate(hms, 1):
        out['HM_' + m] = (f'HM{i:02d}', m)
    for i, m in enumerate(tms, 1):
        out['TM_' + m] = (f'TM{i:02d}', m)
    return out


def yellow_classes():
    """trainer class consts by id (index 0 = NOBODY)"""
    return consts(YELLOW / 'constants/trainer_constants.asm')


DATA_LABEL_CLASS = {}  # filled lazily


def yellow_parties():
    """[{'class', 'index' (1-based), 'location', 'mons': [(level, species)]}]

    Follows TrainerDataPointers: each class's parties run from its label to
    the next class label in the file (labels with nothing before the next
    label have no parties, e.g. UnusedJugglerData, ChiefData)."""
    text = (YELLOW / 'data/trainers/parties.asm').read_text()
    classes = yellow_classes()[1:]
    labels = re.findall(r'^\tdw (\w+)', text.split('assert_table_length')[0], re.M)
    assert len(labels) == len(classes)
    label_class = dict(zip(labels, classes))
    parties, cur, loc, idx = [], None, None, 0
    for line in text.split('assert_table_length NUM_TRAINERS', 1)[1].splitlines():
        m = re.match(r'^(\w+):', line)
        if m:
            cur, loc, idx = label_class[m.group(1)], None, 0
            continue
        m = re.match(r'^; (.*)', line)
        if m and cur:
            loc = m.group(1).strip()
            continue
        m = re.match(r'^\tdb ([^;]*?)(?:\s*;\s*(.*))?$', line)
        if not m or not cur:
            continue
        vals = [v.strip() for v in m.group(1).split(',')]
        assert vals[-1] == '0', line
        vals = vals[:-1]
        if vals[0] == '$FF':
            mons = [(int(vals[i]), vals[i + 1]) for i in range(1, len(vals), 2)]
        else:
            mons = [(int(vals[0]), s) for s in vals[1:]]
        idx += 1
        parties.append({'class': cur, 'index': idx, 'location': m.group(2) or loc or '', 'mons': mons})
    return parties


def yellow_special_moves():
    """{(class, index): {(mon slot 1-based, move slot 1-based): move}}"""
    text = (YELLOW / 'data/trainers/special_moves.asm').read_text().split('SpecialTrainerMoves:', 1)[1]
    out, key = {}, None
    for line in text.splitlines():
        m = re.match(r'^\tdb (.*)', line)
        if not m:
            continue
        vals = [v.strip() for v in m.group(1).split(';')[0].split(',')]
        if key is None:
            if vals[0] == '-1':
                break
            key = (vals[0], int(vals[1]))
            out[key] = {}
        elif vals == ['0']:
            key = None
        else:
            out[key][(int(vals[0]), int(vals[1]))] = vals[2]
    return out


def yellow_base_moves_and_types():
    """{species: ([level-1 moves], (type1, type2))} from base_stats/*.asm"""
    out = {}
    dex = {}
    for name in (YELLOW / 'constants/pokedex_constants.asm').read_text().split('\n'):
        pass
    for f in sorted((YELLOW / 'data/pokemon/base_stats').glob('*.asm')):
        t = f.read_text()
        d = re.search(r'db DEX_(\w+)', t).group(1)
        types = re.search(r'^\tdb (\w+), (\w+) ; type', t, re.M).groups()
        moves = re.search(r'^\tdb ([\w, ]+) ; level 1 learnset', t, re.M).group(1)
        out[d] = ([x.strip() for x in moves.split(',') if x.strip() != 'NO_MOVE'], types)
    return out


def yellow_learnsets():
    """{species: [(level, move)]}"""
    text = (YELLOW / 'data/pokemon/evos_moves.asm').read_text()
    ptrs = re.findall(r'^\tdw (\w+)', text.split('assert_table_length')[0], re.M)
    species = yellow_species()
    # pointer table includes MISSINGNO slots: align by const value
    allnames = consts(YELLOW / 'constants/pokemon_constants.asm')
    out = {}
    blocks = {}
    for m in re.finditer(r'^(\w+EvosMoves):\n((?:(?!^\w+:).*\n)*)', text, re.M):
        blocks[m.group(1)] = m.group(2)
    # const order (with const_skip) -> read value numbers from comments
    vals = re.findall(r'^\s*const (\w+)\s*; \$(\w+)', (YELLOW / 'constants/pokemon_constants.asm').read_text(), re.M)
    for name, hexv in vals:
        v = int(hexv, 16)
        if name == 'NO_MON' or v == 0 or v > len(ptrs):
            continue
        body = blocks.get(ptrs[v - 1])
        if body is None:
            continue
        rows = [l.split(';')[0].strip() for l in body.splitlines()]
        rows = [r[3:] for r in rows if r.startswith('db ')]
        # evolutions until '0', then moves until '0'
        i = 0
        while rows[i] != '0':
            i += 1
        moves = []
        for r in rows[i + 1:]:
            if r == '0':
                break
            lv, mv = [x.strip() for x in r.split(',')]
            moves.append((int(lv), mv))
        out[name] = moves
    return out


def yellow_trainer_objects():
    """[(map label, yellow class, party index)] from map object files, file order"""
    out = []
    for f in sorted((YELLOW / 'data/maps/objects').glob('*.asm')):
        for m in re.finditer(r'object_event .*, OPP_(\w+), (\d+)', f.read_text()):
            out.append((f.stem, m.group(1), int(m.group(2))))
    return out


# --- Polished Crystal -------------------------------------------------------

def pc_species():
    text = (ROOT / 'constants/pokemon_constants.asm').read_text()
    return re.findall(r'^\tconst (\w+)', text.split('DEF NUM_SPECIES')[0], re.M)


def pc_moves():
    names = consts(ROOT / 'constants/move_constants.asm')
    return names[:names.index('STRUGGLE') + 1]


def pc_items():
    """(regular items, key items, tm/hm consts)"""
    text = (ROOT / 'constants/item_constants.asm').read_text()
    items = re.findall(r'^\tconst (\w+)', text.split('DEF NUM_ITEMS')[0], re.M)
    key = re.findall(r'^\tconst (\w+)', text.split('; key item ids')[1].split('DEF NUM_KEY_ITEMS')[0], re.M)
    tm = re.findall(r'^\s*add_(?:tm|hm)\s+(\w+)', (ROOT / 'constants/tmhm_constants.asm').read_text(), re.M)
    tmhm = []
    t = (ROOT / 'constants/tmhm_constants.asm').read_text()
    tmhm += ['TM_' + x for x in re.findall(r'^\s*add_tm\s+(\w+)', t, re.M)]
    tmhm += ['HM_' + x for x in re.findall(r'^\s*add_hm\s+(\w+)', t, re.M)]
    return items, key, tmhm


def pc_classes():
    text = (ROOT / 'constants/trainer_constants.asm').read_text()
    return re.findall(r'^\ttrainerclass (\w+)', text.split('DEF NUM_TRAINER_CLASSES')[0], re.M)


def pc_symbols():
    """every const/DEF name in constants/ (to avoid collisions)"""
    names = set()
    for f in (ROOT / 'constants').glob('*.asm'):
        t = f.read_text()
        names |= set(re.findall(r'^\s*(?:const|trainerclass|ext_const)\s+(\w+)', t, re.M))
        names |= set(re.findall(r'^\s*DEF (\w+)', t, re.M))
    return names
