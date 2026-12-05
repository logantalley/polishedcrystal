"""Convert pokeyellow text commands into Polished Crystal text macros.

A Yellow text body is a list of (command, args) tuples, as parsed by
yellow_source.parse_asm_blocks. It is turned into a flat token list, the
characters are converted to PC's charmap and Gen 1 ALL-CAPS names are recased
to PC's style, and the tokens are printed as PC `text`/`line`/... lines.
"""

import re

from yellow_source import split_args

# Yellow charmap specials -> PC text
CHAR_SUBS = [
    ('<PKMN>', '<PK><MN>'),
    ('<PC>', 'PC'),
    ('<TM>', 'TM'),
    ('<TRAINER>', 'TRAINER'),  # recased to "Trainer" below
    ('<ROCKET>', 'ROCKET'),
    ('<……>', '……'),
    ('<to>', 'to'),
    ('<COLON>', ':'),
    ('<DOT>', '.'),
    ('<ED>', 'ED'),
    ('<BOLD_V>', 'V'),
    ('<BOLD_S>', 'S'),
    ('<BOLD_P>', '<BOLDP>'),
    ('‘', "'"),
    ('’', "'"),
    (';', ','),
    ('『', '“'),
]

# RAM labels that are known to print a name in Yellow; replaced inline.
RAM_INLINE = {
    'wPlayerName': '<PLAYER>',
    'wRivalName': '<RIVAL>',
}

# Yellow RAM label -> PC RAM label for text_ram/text_decimal that stay as
# commands. Every use is flagged TODO since the buffer contents differ.
RAM_MAP = {
    'wStringBuffer': 'wStringBuffer1',
    'wNameBuffer': 'wStringBuffer1',
    'wNamedObjectName': 'wStringBuffer1',
    'wcd6d': 'wStringBuffer1',
    'wTrainerName': 'wStringBuffer1',
    'wMonNickname': 'wStringBuffer1',
    'wBattleMonNickname': 'wBattleMonNickname',
    'wEnemyMonNickname': 'wEnemyMonNickname',
}

# PC RAM labels (set by the importer); text_decimal/text_bcd on a Yellow
# label PC lacks reads wStringBuffer2 instead (flagged TODO).
PC_RAM_LABELS = None


def pc_ram(lab):
    lab = RAM_MAP.get(lab, lab)
    if PC_RAM_LABELS is not None and lab not in PC_RAM_LABELS:
        return 'wStringBuffer2'
    return lab


# words left in caps by the recaser
KEEP_CAPS = {
    'PC', 'TM', 'HM', 'HP', 'PP', 'OK', 'TV', 'ID', 'EXP', 'KO', 'SNES', 'NES',
    'VS', 'HQ', 'CD', 'UFO', 'DNA', 'LV', 'OT', 'ED', 'XP', 'N', 'S',
}

TEXT_CMDS = ('text', 'line', 'cont', 'para', 'next', 'page')
TERMINATORS = ('done', 'prompt', 'text_end')


class NotPlainText(Exception):
    pass


def recase(s):
    """Gen 1 ALL CAPS names -> PC Title Case (outside <...> tokens)."""
    def fix_segment(seg):
        seg = re.sub(r'#MON', '#mon', seg)
        seg = re.sub(r'#(?=[A-Z])', '#', seg)

        def word(m):
            w = m.group(0)
            letters = [c for c in w if c.isalpha()]
            uppers = [c for c in letters if c.isupper()]
            if len(letters) < 2 or len(uppers) < 2:
                return w
            if any(c.islower() and c != 'é' for c in letters):
                return w
            if w in KEEP_CAPS:
                return w
            if re.fullmatch(r'(TM|HM)\d*', w):
                return w
            return w[0] + w[1:].lower()
        return re.sub(r"[A-Za-zé]+", word, seg)
    parts = re.split(r'(<[^>]*>)', s)
    return ''.join(p if p.startswith('<') else fix_segment(p) for p in parts)


def convert_chars(s):
    for a, b in CHAR_SUBS:
        s = s.replace(a, b)
    s = recase(s)
    # "#mon" after recasing may have become "#Mon" if a following char was caps
    s = s.replace('#Mon', '#mon')
    return s


def parse_string(arg):
    m = re.fullmatch(r'"(.*)"', arg.strip())
    if not m:
        raise NotPlainText(f'non-string text arg {arg!r}')
    return m.group(1)


class TextResult:
    def __init__(self):
        self.tokens = []    # list of [kind, value]
        self.issues = []    # TODO notes
        self.dropped = []   # things silently dropped (sounds)


def tokenize(body, resolve_far, res=None, depth=0):
    """Flatten a Yellow text body into tokens.

    resolve_far(label) returns the body of a text_far target or None.
    Raises NotPlainText if the body contains code.
    """
    if res is None:
        res = TextResult()
    toks = res.tokens

    def last_open_string():
        return toks and toks[-1][0] in TEXT_CMDS + ('more',)

    def add_str(s):
        if last_open_string():
            toks[-1][1] += s
        else:
            toks.append(['more', s])

    for cmd, args in body:
        if cmd == 'text':
            s = parse_string(args) if args else ''
            if not toks or toks[-1][0] in TERMINATORS:
                toks.append(['text', s])
            else:
                add_str(s)
        elif cmd in ('line', 'cont', 'para', 'next', 'page'):
            toks.append([cmd, parse_string(args) if args else ''])
        elif cmd in ('done', 'prompt'):
            toks.append([cmd, ''])
        elif cmd == 'text_end':
            toks.append(['text_end', ''])
        elif cmd == 'text_start':
            pass
        elif cmd == 'text_far':
            target = args.strip()
            sub = resolve_far(target)
            if sub is None:
                raise NotPlainText(f'unresolved text_far {target}')
            tokenize(sub, resolve_far, res, depth + 1)
        elif cmd == 'text_ram':
            lab = args.strip()
            if lab in RAM_INLINE:
                add_str(RAM_INLINE[lab])
            else:
                pc = RAM_MAP.get(lab, 'wStringBuffer1')
                toks.append(['text_ram', pc])
                res.issues.append(f'text_ram {lab} -> {pc} (verify)')
        elif cmd == 'text_decimal':
            a = split_args(args)
            pc = pc_ram(a[0])
            toks.append(['text_decimal', f'{pc}, {a[1]}, {a[2]}'])
            res.issues.append(f'text_decimal {a[0]} (verify RAM label)')
        elif cmd == 'text_bcd':
            a = split_args(args)
            toks.append(['text_decimal', f'{pc_ram(a[0])}, 3, 6'])
            res.issues.append(f'text_bcd {args} -> text_decimal placeholder (rewrite)')
        elif cmd in ('text_promptbutton', 'text_waitbutton'):
            toks.append(['text_promptbutton', ''])
        elif cmd == 'text_pause':
            toks.append(['text_pause', ''])
        elif cmd == 'text_dots':
            add_str('…' * int(args.strip()))
        elif cmd.startswith('sound_'):
            res.dropped.append(cmd)
        elif cmd == 'db' and args.strip() in ('"@"', '"@"\t'):
            toks.append(['text_end', ''])
        else:
            raise NotPlainText(f'{cmd} {args}'.strip())
    return res


def finish(res, want_end='done'):
    """Make sure the token stream ends in a terminator."""
    toks = res.tokens
    # text_far bodies end in done/prompt and the caller adds text_end:
    # collapse a run of trailing terminators to the first one
    while len(toks) >= 2 and toks[-1][0] in TERMINATORS and toks[-2][0] in TERMINATORS:
        toks.pop()
    if not toks or toks[-1][0] not in TERMINATORS:
        toks.append([want_end, ''])
    return res


def render(res, indent='\t', final=None):
    """Render tokens as PC asm lines. final: replace the last terminator."""
    toks = [list(t) for t in res.tokens]
    if final and toks and toks[-1][0] in TERMINATORS:
        toks[-1][0] = final
    lines = []
    started = False
    for kind, val in toks:
        if kind in TEXT_CMDS or kind == 'more':
            s = convert_chars(val)
            if kind == 'more':
                kind = 'text'
            if kind == 'page':
                kind = 'para'
            if not started and kind != 'text':
                lines.append(f'{indent}text ""')
            if kind == 'para':
                lines.append('')
            lines.append(f'{indent}{kind} "{s}"')
            started = True
        elif kind == 'text_ram':
            lines.append(f'{indent}text_ram {val}')
            started = True
        elif kind == 'text_decimal':
            lines.append(f'{indent}text_decimal {val}')
            started = True
        elif kind in ('done', 'prompt'):
            if not started:
                lines.append(f'{indent}text ""')
            lines.append(f'{indent}{kind}')
            started = False
        elif kind == 'text_end':
            lines.append(f'{indent}text_end')
            started = False
        else:
            lines.append(f'{indent}{kind}')
    return lines


def text_strings(res):
    return [convert_chars(v) for k, v in res.tokens if k in TEXT_CMDS + ('more',)]


def load_pc_charmap(path):
    """Set of charmap keys in PC's constants/charmap.asm."""
    keys = set(re.findall(r'charmap "((?:[^"\\]|\\.)+)"', open(path, encoding='utf-8').read()))
    return keys


def invalid_chars(s, keys):
    """Greedy longest-match tokenisation; returns unknown pieces."""
    bad = []
    maxlen = max(len(k) for k in keys)
    i = 0
    while i < len(s):
        for n in range(min(maxlen, len(s) - i), 0, -1):
            if s[i:i + n] in keys:
                i += n
                break
        else:
            bad.append(s[i])
            i += 1
    return bad
