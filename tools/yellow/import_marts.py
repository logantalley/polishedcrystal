"""Yellow's marts: constants/yellow_mart_constants.asm and data/items/marts.asm.

Items keep PC's prices; a TM-only mart sells at Yellow's TM prices (MARTTYPE_TM).
"""

import re

import import_items
from import_tilesets import lines, num


def marts(Y):
    """{Yellow clerk text label: (MART_* constant, MARTTYPE_*, [Yellow items])}, Yellow's order."""
    out, lab = {}, ''
    for l in lines(Y / 'data/items/marts.asm'):
        if l.endswith('::'):
            lab = l.removesuffix('::')
        elif l.startswith('script_mart ') and not lab.startswith('Unused'):
            items = [a.strip() for a in l.split(None, 1)[1].split(',')]
            name = lab.removesuffix('Text').replace('Clerk', '').replace('Mart', '').replace('Lobby', '')
            const = 'MART_' + re.sub(r'(?<=[a-z])(?=[A-Z0-9])|(?<=F)(?=\d)', '_', name).upper()
            out[lab] = const, 'MARTTYPE_TM' if all(i.startswith('TM_') for i in items) else 'MARTTYPE_STANDARD', items
    return out


def tm_prices(Y):
    """{Yellow TM move: price}."""
    tms = [l.split()[1] for l in lines(Y / 'constants/item_constants.asm') if l.startswith('add_tm ')]
    prices = [num(l.split()[1]) * 1000 for l in lines(Y / 'data/items/tm_prices.asm') if l.startswith('nybble ')]
    return dict(zip(tms, prices))


def write(Y, pc, header):
    ms = marts(Y).values()
    price = tm_prices(Y)
    (pc / 'constants/yellow_mart_constants.asm').write_text(header + '\n'.join(
        ['; Marts indexes (see data/items/marts.asm)', '\tconst_def', *(f'\tconst {c}' for c, _, _ in ms),
         'DEF NUM_MARTS EQU const_value', '']))
    lab = lambda c: c.title().replace('_', '')  # MART_CELADON_2F_1 -> MartCeladon2F1
    body = [header.rstrip('\n'), 'Marts:', '\ttable_width 2', *(f'\tdw {lab(c)}' for c, _, _ in ms),
            '\tassert_table_length NUM_MARTS']
    for c, kind, items in ms:
        body += ['', f'{lab(c)}:', f'\tdb {len(items)} ; # items']
        for i in items:
            pc_item = import_items.pc_item(i)[1]
            body.append(f'\tdbw {pc_item}, {price[i[3:]]}' if kind == 'MARTTYPE_TM' else f'\tdb {pc_item}')
        body.append('\tdb -1')
    (pc / 'data/items/marts.asm').write_text('\n'.join(body + ['']))
