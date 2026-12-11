"""Yellow map text in PC form.

texts(Y, chars)[TEXT_ID] is ('text', body) for a plain `text_far` NPC/sign
text that no script shows, ('nurse'|'cable', None) for a Pokémon Center nurse|receptionist,
('std', script) for a sign PC has a standard script for, ('gift', Gift) or
('event', EventText) for those script shapes, else
absent (scripted: M4 by hand). body is PC text macro lines ending in `done`;
chars is the set of valid PC charmap tokens.
"""

import re
from collections import namedtuple

import import_marts
from import_tilesets import lines

CMDS = {'text', 'line', 'cont', 'para', 'done', 'prompt', 'text_start', 'text_end'}
TOKENS = {'#': 'POKé', '<PKMN>': '<PK><MN>', '<COLON>': ':', '<DOT>': '.', ';': ':'}  # PC has no ';'
STD = {'MartSignText': 'martsign', 'PokeCenterSignText': 'pokecentersign',  # shared signs
       'CeladonMartRoofVendingMachineText': 'vendingmachine'}  # Yellow's drinks and prices
SHARED_CRIES = {'PokecenterChanseyText': ('_NurseChanseyText', 'CHANSEY')}  # engine texts: (far text, cry)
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
             re.compile(rf'text_asm\nld hl, \.Text\ncall PrintText\n{CRY}\n\.Text:?\n(?P<far>text_far \S+)\ntext_end'),
             re.compile(r'(?P<far>text_far \S+)\nsound_cry_(?P<mon>\w+)\ntext_end')]  # text_far + cry macro


def cry_split(impl):
    """(text part, species) of a text that ends in a Pokémon cry, else (impl, None)."""
    m = next(filter(None, (r.fullmatch('\n'.join(impl)) for r in CRY_TEXTS)), None)
    return ([m['far'], 'text_end'], m['mon'].upper()) if m else (impl, None)


def cries(Y):
    """Script label -> species, for texts ending in a Pokémon cry."""
    return {lab: c for lab, impl in labels(sorted((Y / 'scripts').glob('*.asm'))).items() if (c := cry_split(impl)[1])}


GIFT_OPS = {'text_asm', 'CheckEvent', 'CheckAndSetEvent', 'jr', 'jp', 'ret', 'ld', 'call', 'lb', 'SetEvent',
            'text_far', 'text_end', 'sound_get_item_1', 'sound_get_item_2', 'sound_get_key_item', 'bit', 'set', 'and'}
Gift = namedtuple('Gift', 'event item offer after explain refused')


def local_texts(impl):
    """(code lines, local text label -> its lines): Yellow puts a script's texts after its code."""
    split = next((i for i, l in enumerate(impl) if l.endswith(':')), len(impl))
    locs, cur = {}, None
    for l in impl[split:]:
        if l.endswith(':'):
            cur = locs.setdefault(l[:-1], [])
        else:
            cur.append(l)
    return impl[:split], locs


def item_gift(impl):
    """Yellow's plain item gift NPC (offer, optional yes/no, GiveItem, after) as a Gift
    of far labels, else None; event is None when a wStatusFlags1 bit (owning a rod) records it."""
    body, locs = local_texts(impl)
    code = [l for l in body if not l.startswith('.')]
    ops = [l.split()[0] for l in code]
    events = {l.split()[1].rstrip(',') for l in code if l.split()[0] in ('CheckEvent', 'CheckAndSetEvent', 'SetEvent')}
    items = [l.split()[2:] for l in code if l.startswith('lb bc, ')]
    if ('call GiveItem' not in code or set(ops) - GIFT_OPS or len(events) > 1 or len(items) != 1 or items[0][1] != '1'
            or not (events or any(l.startswith('bit BIT_GOT_') for l in code))
            or any(l.startswith('ld hl, w') and l != 'ld hl, wStatusFlags1' for l in code)):
        return None
    shown = [(i, l.split()[2]) for i, l in enumerate(body) if l.startswith('ld hl, .')]
    if any(x not in locs for _, x in shown):
        return None
    after_label = lambda lab: next((x for i, x in shown if lab in body and i > body.index(lab)), None)
    jump = next((i for i, l in enumerate(body) if re.match(r'j[rp] (nz|c), \.', l)), None)
    give = next(i for i, l in enumerate(body) if l.startswith('lb bc, '))
    got = [x for _, x in shown if any(t.startswith('sound_get_') for t in locs[x])]
    offer = ([x for i, x in shown if i < give] or [None])[-1]
    after = jump is not None and (dict(shown).get(jump - 1) or after_label('.' + body[jump].split('.')[-1]))
    refused = after_label('.refused')
    plain = [x for x in (offer, after, refused) if x]
    if len(got) != 1 or not (offer and after) or ('.refused' in body) != bool(refused) or not all(
            len(locs[x]) == 2 and locs[x][0].startswith('text_far ') and locs[x][1] == 'text_end' for x in plain):
        return None
    far = lambda x: x and locs[x][0].split()[1]
    explain = [t.split()[1] for t in locs[got[0]] if t.startswith('text_far')][1:2] or [None]
    return Gift(events.pop() if events else None, items[0][0].rstrip(','), far(offer), far(after), explain[0], far(refused))


EVENT_TEXTS = [  # ev: event, cc: jr condition, yes/no: texts shown when cc holds/fails, rest: local texts
    re.compile(r'text_asm\nCheckEvent (?P<ev>EVENT_\w+)\njr (?P<cc>n?z), (?P<j>\.\w+)\nld hl, (?P<no>\.?\w+)\n'
               r'call PrintText\njr (?P<d>\.\w+)\n(?P=j):?\nld hl, (?P<yes>\.?\w+)\ncall PrintText\n(?P=d):?\n'
               r'jp TextScriptEnd\n?(?P<rest>.*)', re.S),
    re.compile(r'text_asm\nCheckEvent (?P<ev>EVENT_\w+)\nld hl, (?P<yes>\.?\w+)\njr (?P<cc>n?z), (?P<j>\.\w+)\n'
               r'ld hl, (?P<no>\.?\w+)\n(?P=j):?\ncall PrintText\njp TextScriptEnd\n?(?P<rest>.*)', re.S),
    re.compile(r'text_asm\nld hl, (?P<no>\.?\w+)\nld de, (?P<yes>\.?\w+)\n'  # Silph Co: de once Giovanni is beaten
               r'call SilphCo6FBeatGiovanniPrintDEOrPrintHLScript\njp TextScriptEnd\n?(?P<rest>.*)', re.S)]
EventText = namedtuple('EventText', 'event before after')


def event_text(impl, scripts):
    """Yellow's two-text NPC (one text before an event, one after) as an EventText of far labels, else None."""
    m = next(filter(None, (r.fullmatch('\n'.join(impl)) for r in EVENT_TEXTS)), None)
    if not m:
        return None
    locs = dict(re.findall(r'^(\.\w+):?\ntext_far (\S+)\ntext_end$', m['rest'], re.M))
    far = lambda lab: locs.get(lab) or far_label(scripts.get(lab, []), scripts)
    yes, no = far(m['yes']), far(m['no'])
    if not (yes and no):
        return None
    g = m.groupdict()
    return EventText(g.get('ev') or 'EVENT_BEAT_SILPH_CO_GIOVANNI', *((no, yes) if g.get('cc', 'nz') == 'nz' else (yes, no)))


def callee(impl, scripts):
    """The body impl just farcalls (Yellow's *_2.asm texts, or Viridian Forest's ld hl + bankswitch stub,
    which the leaving sign falls into), else impl."""
    if impl[:1] == ['text_asm'] and (
            len(impl) == 3 and impl[1].split()[0] in ('farcall', 'callfar') and impl[2] == 'jp TextScriptEnd'
            or impl[1:2] and impl[1].startswith('ld hl, ViridianForestPrint') and impl[2:] in ([], ['jp ViridianForestSign_Common'])):
        return scripts.get(impl[1].split()[-1], [])
    return impl


def far_label(impl, scripts):
    """The text_far label impl prints, through at most one trivial farcall; a trailing
    Pokémon cry is left to the caller (cry_split)."""
    impl = cry_split(impl)[0]
    if impl[:5] == ['text_asm', 'ld hl, .Text', 'call PrintText', 'jp TextScriptEnd', '.Text:']:
        impl = impl[5:]  # prints its own local text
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
    far = labels(sorted([*(Y / 'text').glob('*.asm'), *(Y / 'data/text').glob('*.asm')]))
    marts = import_marts.marts(Y)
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
            elif m[1] in marts:
                out[m[2]] = ('mart', *marts[m[1]][:2])
            elif impl == ['script_cable_club_receptionist']:
                out[m[2]] = ('cable', None)
            elif impl[1:2] and (shared := SHARED_CRIES.get(impl[1].split()[-1])) and impl[0] == 'text_asm' \
                    and impl[1].startswith('callfar ') and impl[2:] == ['jp TextScriptEnd'] \
                    and (pc := convert(far.get(shared[0], []), chars)):
                out[m[2]] = ('text', pc, shared[1])
            elif impl[:1] == ['text_asm'] and (t := re.fullmatch(r'ld a, TRADE_FOR_(\w+)', impl[1] if impl[1:] else '')):
                out[m[2]] = ('trade', t[1])  # PC's trade command, NPC_TRADE_<nickname>
            elif impl[:3] == ['text_asm', 'ld hl, .Text', 'jp GateUpstairsScript_PrintIfFacingUp'] \
                    and (pc := convert(far.get(impl[4].split()[1] if impl[3:4] == ['.Text:'] else '', []), chars)):
                out[m[2]] = ('up', pc)  # binoculars: shown only facing up
            elif (g := item_gift(callee(impl, scripts))):
                out[m[2]] = ('gift', g)
            elif (e := event_text(callee(impl, scripts), scripts)):
                out[m[2]] = ('event', e)
            elif (pc := convert(far.get(far_label(impl, scripts), []), chars)):
                out[m[2]] = ('text', pc, *filter(None, [cry_split(impl)[1]]))
    return out
