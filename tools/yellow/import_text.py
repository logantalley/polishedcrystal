"""Yellow map text in PC form.

texts(Y, chars)[TEXT_ID] is ('text', body) for a plain `text_far` NPC/sign
text that no script shows, ('nurse', None) for a Pokémon Center nurse,
('std', script) for a sign PC has a standard script for, else
absent (scripted: M4 by hand). body is PC text macro lines ending in `done`;
chars is the set of valid PC charmap tokens.
"""

import re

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


def far_label(impl, scripts):
    """The text_far label impl prints, through at most one trivial farcall; a trailing
    Pokémon cry is left to the caller (cry_split)."""
    impl = cry_split(impl)[0]
    if len(impl) == 3 and impl[0] == 'text_asm' and impl[1].startswith('farcall ') and impl[2] == 'jp TextScriptEnd':
        impl = scripts.get(impl[1].split()[1], [])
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
            elif (pc := convert(far.get(far_label(impl, scripts), []), chars)):
                out[m[2]] = ('text', pc, *filter(None, [cry_split(impl)[1]]))
    return out
