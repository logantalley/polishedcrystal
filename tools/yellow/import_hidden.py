"""Yellow's hidden events (data/events/hidden_events.asm) as PC bg events.

Hidden items get generated EVENT_<MAP>_HIDDEN_<ITEM> flags. Events with no PC
equivalent yet (Surge's cans, slots, coins, scripted texts) are returned unhandled.
PC std scripts print PC's own wording.
"""

from collections import Counter

from import_events import blocks
from import_tilesets import num

ITEMS = {'ELIXER': 'ELIXIR', 'MAX_ELIXER': 'MAX_ELIXIR', 'X_SPECIAL': 'X_SP_ATK'}
STD = {'PrintMagazinesText': 'magazinebookshelf', 'PrintTrashText': 'trashcan', 'PrintBookcaseText': 'picturebookshelf'}
SCRIPTS = {  # function: (bg type, label, script)
    'OpenPokemonCenterPC': ('BGEVENT_UP', '.PCScript', ['jumpstd pcscript']),
    'OpenRedsPC': ('BGEVENT_READ', '.RedsPCScript',  # item storage only, as in Yellow
                   ['opentext', 'special Special_PlayersHousePC', 'iffalse_endtext', 'warp NONE, 0, 0', 'end']),
}


def load(Y):
    """{map const: [(x, y, function, arg)]} and {(map, x, y): hidden item flag}, in Yellow order."""
    path = Y / 'data/events/hidden_events.asm'
    hidden = {m: [(num(x), num(y), f, a) for x, y, f, a in es]
              for m, es in blocks(path, 'hidden_events_for', 'hidden_event') if not m.startswith('UNUSED_')}
    for m, es in blocks(path, 'hidden_events_for', 'hidden_text_predef'):  # Yellow text predefs: unhandled
        hidden.setdefault(m, []).extend((num(x), num(y), a, f) for x, y, f, a in es)
    seen, flags = Counter(), {}
    for m, es in hidden.items():
        for x, y, f, a in es:
            if f == 'HiddenItems':
                e = f'EVENT_{m}_HIDDEN_{ITEMS.get(a, a)}'
                seen[e] += 1
                flags[m, x, y] = e + (f'_{seen[e]}' if seen[e] > 1 else '')
    return hidden, flags


def bg_events(m, hidden, flags, gym, used):
    """(bg_event lines, unhandled functions) for map const m; fills used with shared scripts."""
    def script(label, body):
        if used.setdefault(label, body) != body:
            raise ValueError(f'{m}: {label} already used')
        return label
    out, skipped = [], []
    for x, y, f, a in hidden.get(m, ()):
        if f == 'HiddenItems':
            ev = f'BGEVENT_ITEM + {ITEMS.get(a, a)}, {flags[m, x, y]}'
        elif f in STD:
            ev = f'BGEVENT_JUMPSTD, {STD[f]}'
        elif f in SCRIPTS:
            kind, label, body = SCRIPTS[f]
            ev = f'{kind}, {script(label, body)}'
        elif f == 'GymStatues' and gym:
            ev = 'BGEVENT_UP, ' + script('.StatueScript', [f'gym_statue {gym.leader}, {gym.party}, {gym.beaten}'])
        else:
            skipped.append(f)
            continue
        out.append(f'bg_event {x:2}, {y:2}, {ev} ; {f}')
    return out, skipped
