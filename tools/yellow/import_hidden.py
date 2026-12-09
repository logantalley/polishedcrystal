"""Yellow's hidden events (data/events/hidden_events.asm) as PC bg events.

Hidden items get generated EVENT_<MAP>_HIDDEN_<ITEM> flags. Events with no PC
equivalent yet (Surge's cans, slots, coins, scripted texts) are returned unhandled.
"""

from collections import Counter

from import_events import blocks
from import_tilesets import num

ITEMS = {'ELIXER': 'ELIXIR', 'MAX_ELIXER': 'MAX_ELIXIR', 'X_SPECIAL': 'X_SP_ATK'}
STD = {'PrintMagazinesText': 'magazinebookshelf', 'PrintTrashText': 'trashcan', 'PrintBookcaseText': 'picturebookshelf'}
PCS = {'OpenPokemonCenterPC', 'OpenRedsPC'}


def load(Y):
    """{map const: [(x, y, function, arg)]} and {(map, x, y): hidden item flag}, in Yellow order."""
    hidden = {m: [(num(x), num(y), f, a) for x, y, f, a in es]
              for m, es in blocks(Y / 'data/events/hidden_events.asm', 'hidden_events_for', 'hidden_event')}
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
    out, skipped = [], []
    for x, y, f, a in hidden.get(m, ()):
        if f == 'HiddenItems':
            ev = f'BGEVENT_ITEM + {ITEMS.get(a, a)}, {flags[m, x, y]}'
        elif f in STD:
            ev = f'BGEVENT_JUMPSTD, {STD[f]}'
        elif f in PCS:
            used['.PCScript'], ev = ['jumpstd pcscript'], 'BGEVENT_UP, .PCScript'
        elif f == 'GymStatues' and gym:
            used['.StatueScript'] = [f'gym_statue {gym.leader}, {gym.party}, {gym.beaten}']
            ev = 'BGEVENT_UP, .StatueScript'
        else:
            skipped.append(f)
            continue
        out.append(f'bg_event {x:2}, {y:2}, {ev} ; {f}')
    return out, skipped
