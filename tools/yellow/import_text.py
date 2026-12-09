"""Yellow map text in PC form.

texts(Y, chars)[TEXT_ID] is ('text', body) for a plain `text_far` NPC/sign
text that no script shows, ('nurse', None) for a Pokémon Center nurse,
('std', script) for a sign PC has a standard script for, else
absent (scripted: M4 by hand). body is PC text macro lines ending in `done`;
chars is the set of valid PC charmap tokens.
"""

import re
from collections import namedtuple

from import_tilesets import lines

CMDS = {'text', 'line', 'cont', 'para', 'done', 'prompt', 'text_start', 'text_end'}
TOKENS = {'#': 'POKé', '<PKMN>': '<PK><MN>', '<COLON>': ':', '<DOT>': '.', ';': ':'}  # PC has no ';'
STD = {'MartSignText': 'martsign', 'PokeCenterSignText': 'pokecentersign'}  # shared signs
LABEL = re.compile(r'^(\w+)::?$')


def labels(paths):
    """label -> body lines, for every top-level label in paths."""
    out, cur = {}, None
    for p in paths:
        for line in lines(p):
            m = LABEL.match(line)
            if m:
                cur = out.setdefault(m[1], [])
            elif cur is not None and line.strip():
                cur.append(line.strip())
    return out


def convert(body, chars):
    """PC macro lines for a Yellow text body, or None if it needs a script."""
    out = []
    for line in body:
        op, _, arg = line.partition(' ')
        if op not in CMDS:
            return None
        if op == 'text_end' or (op == 'text_start' and not out):
            continue
        if op == 'text_start':
            return None
        s = arg.strip()
        if s:
            s = s.removeprefix('"').removesuffix('"')
            end = s.endswith('@')
            s = re.sub('|'.join(map(re.escape, TOKENS)), lambda m: TOKENS[m[0]], s.removesuffix('@')).rstrip()
            if '@' in s or any(c not in chars for c in re.findall(r'<[^>]*>|.', s)):
                return None
            out.append(f'{op} "{s}"')
            if end:  # "...@" stops the text; a jumptext must still close its box
                out.append('done')
                break
        else:
            out.append(op)
            if op in ('done', 'prompt'):
                break
    if out and out[-1] == 'prompt':
        out[-1] = 'done'
    if out and out[0].startswith('para '):  # text_start, then para: a continuation text
        out[0] = 'text' + out[0].removeprefix('para')
    return out if out and out[0].startswith('text ') and out[-1] == 'done' else None


CRY = r'ld a, (?P<mon>\w+)\ncall PlayCry\n(call WaitForSoundToFinish\n)?jp TextScriptEnd'
CRY_TEXTS = [re.compile(rf'(?P<far>text_far \S+)\ntext_asm\n{CRY}'),  # text, then cry
             re.compile(rf'text_asm\nld hl, \.Text\ncall PrintText\n{CRY}\n\.Text\n(?P<far>text_far \S+)\ntext_end')]


def cry_split(impl):
    """(text part, species) of a text that ends in a Pokémon cry, else (impl, None)."""
    m = next(filter(None, (r.fullmatch('\n'.join(impl)) for r in CRY_TEXTS)), None)
    return ([m['far'], 'text_end'], m['mon']) if m else (impl, None)


def cries(Y):
    """Script label -> species, for texts ending in a Pokémon cry."""
    return {lab: c for lab, impl in labels(sorted((Y / 'scripts').glob('*.asm'))).items() if (c := cry_split(impl)[1])}


GIFT_OPS = {'text_asm', 'CheckEvent', 'CheckAndSetEvent', 'jr', 'jp', 'ret', 'ld', 'call', 'lb', 'SetEvent',
            'text_far', 'text_end', 'sound_get_item_1', 'sound_get_item_2', 'sound_get_key_item', 'bit', 'set', 'and'}
Gift = namedtuple('Gift', 'event item offer after explain refused')


def item_gift(impl):
    """Yellow's plain item gift NPC (offer, optional yes/no, GiveItem, after) as a Gift
    of far labels; event is None when a wStatusFlags1 bit (owning a rod) records it."""
    split = next((i for i, l in enumerate(impl) if l.endswith(':')), len(impl))  # local texts follow the code
    body = impl[:split]
    code = [l for l in body if not l.startswith('.')]
    if 'call GiveItem' not in code or {l.split()[0] for l in code} - GIFT_OPS:
        return None
    locs, cur = {}, None  # local text label -> its lines
    for l in impl[split:]:
        if l.endswith(':'):
            cur = locs.setdefault(l[:-1], [])
        else:
            cur.append(l)
    hl = [(i, l.split()[2]) for i, l in enumerate(body) if l.startswith('ld hl, .')]
    after_label = lambda lab: next(x for i, x in hl if i > body.index(lab))
    ev = {l.split()[1].rstrip(',') for l in code if l.split()[0] in ('CheckEvent', 'CheckAndSetEvent', 'SetEvent')}
    item = [l.split()[2:] for l in code if l.startswith('lb bc, ')]
    jump = next((i for i, l in enumerate(body) if re.match(r'j[rp] (nz|c), ', l)), None)
    got = [x for _, x in hl if any(t.startswith('sound_get_') for t in locs.get(x, []))]
    if len(ev) > 1 or len(item) != 1 or jump is None or len(got) != 1 or not (ev or any(l.startswith('bit BIT_GOT_') for l in code)) or item[0][1] != '1' \
            or {x for _, x in hl} != set(locs) or any(l.startswith('ld hl, w') and l != 'ld hl, wStatusFlags1' for l in code):
        return None
    after = next((x for i, x in hl if i == jump - 1), None) or after_label('.' + body[jump].split('.')[-1])
    offer = [x for i, x in hl if i < body.index(next(l for l in body if l.startswith('lb bc')))][-1]
    refused = after_label('.refused') if '.refused' in body else None
    fars = [t.split()[1] for t in locs[got[0]] if t.startswith('text_far')]
    plain = (offer, after, *filter(None, [refused]))
    if not all(len(locs[x]) == 2 and locs[x][0].startswith('text_far ') and locs[x][1] == 'text_end' for x in plain):
        return None
    far = lambda x: x and locs[x][0].split()[1]
    return Gift(ev.pop() if ev else None, item[0][0].rstrip(','), far(offer), far(after), fars[1] if fars[1:] else None, far(refused))


def callee(impl, scripts):
    """The body impl just farcalls (Yellow's *_2.asm texts), else impl."""
    trivial = len(impl) == 3 and impl[0] == 'text_asm' and impl[1].split()[0] in ('farcall', 'callfar') and impl[2] == 'jp TextScriptEnd'
    return scripts.get(impl[1].split()[1], []) if trivial else impl


def far_label(impl, scripts):
    """The text_far label impl prints, through at most one trivial farcall; a trailing
    Pokémon cry is left to the caller (cry_split)."""
    impl = cry_split(impl)[0]
    if (far := callee(impl, scripts)) is not impl:
        impl = far
        if impl[:4] != ['ld hl, .text', 'call PrintText', 'ret', '.text']:
            return None
        impl = impl[4:]
    if impl[:1] and impl[0].startswith('text_far ') and impl[1:] == ['text_end']:
        return impl[0].split()[1]
    return None


def far_text(Y, chars):
    """label -> PC text lines (or None) for Yellow's text/ labels."""
    far = labels(sorted([*(Y / 'text').glob('*.asm'), *(Y / 'data/text').glob('*.asm')]))
    return lambda lab: convert(far.get(lab, []), chars)


def wrapped(Y, chars):
    """label -> PC text lines, for every script label that just prints a text_far."""
    scripts = labels(sorted((Y / 'scripts').glob('*.asm')))
    far = labels(sorted((Y / 'text').glob('*.asm')))
    return {lab: pc for lab, impl in scripts.items() if (pc := convert(far.get(far_label(impl, scripts), []), chars))}


def texts(Y, chars):
    """TEXT_ID -> (kind, body[, cry species]) for every map's text pointers."""
    scripts = labels(sorted((Y / 'scripts').glob('*.asm')))
    far = labels(sorted((Y / 'text').glob('*.asm')))
    shown = {t for p in [*(Y / 'scripts').glob('*.asm'), *(Y / 'engine').rglob('*.asm')]
             for l in lines(p) if not l.startswith('dw_const') for t in re.findall(r'\bTEXT_\w+', l)}
    out = {}
    for body in scripts.values():
        for line in body:
            m = re.match(r'dw_const (\w+),\s*(TEXT_\w+)', line)
            if not m:
                continue
            impl = scripts.get(m[1], [])
            if m[2] in shown:
                continue
            if m[1] in STD:
                out[m[2]] = ('std', STD[m[1]])
            elif impl == ['script_pokecenter_nurse']:
                out[m[2]] = ('nurse', None)
            elif (g := item_gift(callee(impl, scripts))):
                out[m[2]] = ('gift', g)
            elif (pc := convert(far.get(far_label(impl, scripts), []), chars)):
                out[m[2]] = ('text', pc, *filter(None, [cry_split(impl)[1]]))
    return out
