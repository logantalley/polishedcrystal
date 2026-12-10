"""Yellow's hidden events (data/events/hidden_events.asm) as PC bg events.

Hidden items get generated EVENT_<MAP>_HIDDEN_<ITEM> flags; plain text routines
(a far text, maybe a face-up check, a Pokémon picture or cry) and bench guys
become texts. Events with no PC equivalent yet (Surge's cans, slots, coins,
menus) are returned unhandled. PC std scripts print PC's own wording.
"""

from collections import Counter, namedtuple

from import_events import blocks
from import_items import RENAMES as ITEMS
from import_text import labels
from import_tilesets import macro_args, num
from import_trainers import SPECIES

STD = {'PrintMagazinesText': 'magazinebookshelf', 'PrintTrashText': 'trashcan', 'PrintBookcaseText': 'picturebookshelf'}
SCRIPTS = {  # function: (bg type, label, script)
    'OpenPokemonCenterPC': ('BGEVENT_UP', '.PCScript', ['jumpstd pcscript']),
    'OpenRedsPC': ('BGEVENT_READ', '.RedsPCScript', ['opentext', 'special Special_PlayersHousePC', 'endtext']),
}
SLOTS = ['reanchormap', 'setval 0', 'special Special_SlotMachine', 'endtext']  # no lucky machine
FACE_UP = ['ld a, [wSpritePlayerStateData1FacingDirection]', 'cp SPRITE_FACING_UP', 'ret nz']
PIC = ['ld [wCurPartySpecies], a', 'call PlayCry', 'call DisplayMonFrontSpriteInBox',
       'xor a', 'ldh [hAutoBGTransferEnabled], a']
Hidden = namedtuple('Hidden', 'events flags texts bench')
# fars: [far label], or [unset, set] by event; pic: species or None; text_first: text before pic
Text = namedtuple('Text', 'bg fars pic cry event text_first', defaults=(None, False, None, False))


def far(eng, lab):
    """[far label] of a `text_far X / text_end` label, else None."""
    body = eng.get(lab, [])
    ok = body[:1] and body[0].startswith('text_far ') and body[1:] in (['text_end'], ['text_waitbutton', 'text_end'])
    return [body[0].split()[1]] if ok else None


def plain(eng, f):
    """Text of a hidden text routine (or predef text) f: [face-up check,] then a far text and maybe a
    Pokémon pic and cry, in either order, then ret."""
    if fars := far(eng, f):
        return Text('BGEVENT_READ', fars)
    body = eng.get(f, [])
    up = body[:3] == FACE_UP
    body = body[3 if up else 0:]
    body = [l for l in body if l != 'call EnableAutoTextBoxDrawing']
    tx = [i for i, l in enumerate(body) if l.split(' ')[0] in ('tx_pre', 'tx_pre_jump')]
    i = tx[0] if len(tx) == 1 else None
    if i is None or body[-1] != 'ret' and not (i == len(body) - 1 and body[i].startswith('tx_pre_jump ')):
        return None
    pic, species = body[:i] + body[i + 1:-1 if body[-1] == 'ret' else None], None
    if pic[:1] and pic[0].startswith('ld a, ') and pic[0][6:].isidentifier():
        species = pic.pop(0)[6:].removeprefix('FOSSIL_')  # M7: Yellow's fossil pics
    if any(l not in PIC for l in pic) or bool(species) != ('call DisplayMonFrontSpriteInBox' in pic):
        return None
    fars = far(eng, body[i].split()[1])
    return fars and Text('BGEVENT_UP' if up else 'BGEVENT_READ', fars, SPECIES.get(species, species),
                         'call PlayCry' in pic, None, i == 0 and bool(species))


def bench(eng, lab, facing):
    """Text of a bench guy: a far text, or two picked by `CheckEvent E` (set: the first `ld hl`)."""
    bg = 'BGEVENT_' + facing.removeprefix('SPRITE_FACING_')
    if fars := far(eng, lab):
        return Text(bg, fars)
    body = eng.get(lab, [])
    ev = next((l.split()[1] for l in body if l.startswith('CheckEvent ')), None)
    texts = [far(eng, l.split()[-1]) for l in body if l.startswith('ld hl, ')]
    return ev and len(texts) == 2 and all(texts) and Text(bg, texts[1] + texts[0], event=ev)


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
            if f in ('HiddenItems', 'HiddenCoins'):
                e = f'EVENT_{m}_HIDDEN_{ITEMS.get(a, a) if f == "HiddenItems" else "COINS"}'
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
        pic = []
        if t.pic:
            pic = ['reanchormap', f'pokepic {t.pic}', *([f'cry {t.pic}'] if t.cry else []), 'waitbutton', 'closepokepic']
        if t.event:
            assert not t.pic, f'{m}: {name}: event text with a pic'
            body = [f'checkevent {t.event}', f'iftrue_jumptext {labs[1]}', f'jumptext {labs[0]}']
        elif t.text_first:
            body = [f'showtext {labs[0]}', *pic, 'end']
        elif pic or t.bg != 'BGEVENT_READ':
            body = [*pic, f'jumptext {labs[0]}']
        else:
            return f'BGEVENT_JUMPTEXT, {labs[0]}'
        return f'{t.bg}, ' + script(f'.{name.removesuffix("Text")}Script', body)

    out, skipped = [], []
    for x, y, f, a in h.events.get(m, ()):
        if f == 'HiddenItems':
            ev = f'BGEVENT_ITEM + {ITEMS.get(a, a)}, {h.flags[m, x, y]}'
        elif f == 'HiddenCoins':  # Yellow's COIN+40 gives 20 (a BCD typo)
            n = {10: 10, 20: 20, 40: 20}.get(int(a.removeprefix('COIN+')), 100)
            ev = 'BGEVENT_IFNOTSET, ' + script(f'.HiddenCoins{x}_{y}', [f'hidden_coins {h.flags[m, x, y]}, {n}'])
        elif f == 'StartSlotMachine' and a != 'ANY_FACING':
            lab = '.' + {'SLOTS_OUTOFORDER': 'OutOfOrder', 'SLOTS_OUTTOLUNCH': 'OutToLunch',
                         'SLOTS_SOMEONESKEYS': 'SomeonesKeys'}[a] + 'Text'
            ev = f'BGEVENT_JUMPTEXT, {script(lab, text("_GameCorner" + lab[1:]))}'
        elif f == 'StartSlotMachine':
            ev = 'BGEVENT_READ, ' + script('.SlotMachineScript', SLOTS)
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
