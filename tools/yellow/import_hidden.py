"""Yellow's hidden events (data/events/hidden_events.asm) as PC bg events.

Hidden items get generated EVENT_<MAP>_HIDDEN_<ITEM> flags; plain text routines
(a far text, maybe a face-up check, a Pokémon picture or cry) and bench guys
become texts. Events with no PC equivalent yet (Surge's cans, slots, coins,
menus) are returned unhandled. PC std scripts print PC's own wording.
"""

from collections import Counter, namedtuple

from import_events import blocks
from import_text import labels
from import_tilesets import macro_args, num
from import_trainers import SPECIES

ITEMS = {'ELIXER': 'ELIXIR', 'MAX_ELIXER': 'MAX_ELIXIR', 'X_SPECIAL': 'X_SP_ATK'}
STD = {'PrintMagazinesText': 'magazinebookshelf', 'PrintTrashText': 'trashcan', 'PrintBookcaseText': 'picturebookshelf'}
SCRIPTS = {  # function: (bg type, label, script)
    'OpenPokemonCenterPC': ('BGEVENT_UP', '.PCScript', ['jumpstd pcscript']),
    'OpenRedsPC': ('BGEVENT_READ', '.RedsPCScript', ['opentext', 'special Special_PlayersHousePC', 'endtext']),
}
NOOPS = {'ld a, [wSpritePlayerStateData1FacingDirection]', 'cp SPRITE_FACING_UP', 'ret nz', 'ret', 'xor a',
         'call EnableAutoTextBoxDrawing', 'ld [wCurPartySpecies], a', 'ldh [hAutoBGTransferEnabled], a'}
Hidden = namedtuple('Hidden', 'events flags texts bench')
Text = namedtuple('Text', 'bg pic cry event fars')  # fars: [far label], or [unset, set] by event


def far(eng, lab):
    """[far label] of a `text_far X / text_end` label, else None."""
    body = eng.get(lab, [])
    return [body[0].split()[1]] if body[:1] and body[0].startswith('text_far ') else None


def plain(eng, f):
    """Text of a hidden text routine (or predef text) f, if it only shows a far text."""
    if fars := far(eng, f):
        return Text('BGEVENT_READ', None, False, None, fars)
    body, species, fars = eng.get(f, []), None, None
    for line in body:
        op, _, arg = line.partition(' ')
        if op == 'ld' and arg.startswith('a, ') and arg[3:].isidentifier():
            species = arg[3:].removeprefix('FOSSIL_')  # M7: Yellow's fossil pics
        elif op in ('tx_pre', 'tx_pre_jump'):
            fars = far(eng, arg)
        elif line not in NOOPS | {'call PlayCry', 'call DisplayMonFrontSpriteInBox'}:
            return None
    return fars and Text('BGEVENT_UP' if 'cp SPRITE_FACING_UP' in body else 'BGEVENT_READ',
                         'call DisplayMonFrontSpriteInBox' in body and SPECIES.get(species, species),
                         'call PlayCry' in body, None, fars)


def bench(eng, lab, facing):
    """Text of a bench guy: a far text, or two picked by `CheckEvent E` (set: the first `ld hl`)."""
    bg = 'BGEVENT_' + facing.removeprefix('SPRITE_FACING_')
    if fars := far(eng, lab):
        return Text(bg, None, False, None, fars)
    body = eng.get(lab, [])
    ev = next((l.split()[1] for l in body if l.startswith('CheckEvent ')), None)
    texts = [far(eng, l.split()[-1]) for l in body if l.startswith('ld hl, ')]
    return ev and len(texts) == 2 and all(texts) and Text(bg, None, False, ev, texts[1] + texts[0])


def load(Y):
    """Hidden(events {map: [(x, y, function, arg)]}, flags {(map, x, y): item flag}, texts, bench)."""
    path = Y / 'data/events/hidden_events.asm'
    hidden = {m: [(num(x), num(y), f, a) for x, y, f, a in es]
              for m, es in blocks(path, 'hidden_events_for', 'hidden_event') if not m.startswith('UNUSED_')}
    for m, es in blocks(path, 'hidden_events_for', 'hidden_text_predef'):  # its text id as function
        hidden.setdefault(m, []).extend((num(x), num(y), a, f) for x, y, f, a in es)
    seen, flags = Counter(), {}
    for m, es in hidden.items():
        for x, y, f, a in es:
            if f == 'HiddenItems':
                e = f'EVENT_{m}_HIDDEN_{ITEMS.get(a, a)}'
                seen[e] += 1
                flags[m, x, y] = e + (f'_{seen[e]}' if seen[e] > 1 else '')
    eng = labels(sorted((Y / 'engine/events/hidden_events').glob('*.asm')))
    texts = {f: t for f in {f for es in hidden.values() for _, _, f, _ in es} if (t := plain(eng, f))}
    benches = {m: t for m, facing, lab in macro_args(Y / 'data/events/bench_guys.asm', 'bench_guy_text')
               if (t := bench(eng, lab, facing))}
    return Hidden(hidden, flags, texts, benches)


def bg_events(m, h, gym, used, text):
    """(bg_event lines, unhandled functions) for map const m; fills used with scripts and texts."""
    def script(label, body):
        if used.setdefault(label, body) != body:
            raise ValueError(f'{m}: {label} already used')
        return label

    def show(name, t):
        labs = ['.' + f.removeprefix('_') for f in t.fars]
        if not all(bodies := [text(f) for f in t.fars]):
            return None
        for lab, body in zip(labs, bodies):
            script(lab, body)
        pre = [*(['reanchormap', f'pokepic {t.pic}'] if t.pic else []), *([f'cry {t.pic}'] if t.cry else []),
               *(['waitbutton', 'closepokepic'] if t.pic else []),
               *([f'checkevent {t.event}', f'iftrue_jumptext {labs[1]}'] if t.event else [])]
        if not pre and t.bg == 'BGEVENT_READ':
            return f'BGEVENT_JUMPTEXT, {labs[0]}'
        return f'{t.bg}, ' + script(f'.{name}Script', [*pre, f'jumptext {labs[0]}'])

    out, skipped = [], []
    for x, y, f, a in h.events.get(m, ()):
        if f == 'HiddenItems':
            ev = f'BGEVENT_ITEM + {ITEMS.get(a, a)}, {h.flags[m, x, y]}'
        elif f in STD:
            ev = f'BGEVENT_JUMPSTD, {STD[f]}'
        elif f in SCRIPTS:
            kind, label, body = SCRIPTS[f]
            ev = f'{kind}, {script(label, body)}'
        elif f == 'GymStatues' and gym:
            ev = 'BGEVENT_UP, ' + script('.StatueScript', [f'gym_statue {gym.leader}, {gym.party}, {gym.beaten}'])
        elif f == 'PrintBenchGuyText' and m in h.bench:
            ev = show('BenchGuy', h.bench[m])
        elif f in h.texts:
            ev = show(f, h.texts[f])
        else:
            ev = None
        if ev:
            out.append(f'bg_event {x:2}, {y:2}, {ev} ; {f}')
        else:
            skipped.append(f)
    return out, skipped
