"""Parsers for the pokeyellow source tree.

Everything here reads pret-style asm with regular expressions; it does not
assemble anything. The data model is deliberately plain (dicts, lists, small
dataclasses) so import.py can stay a straight pipeline.
"""

import re
from dataclasses import dataclass, field
from pathlib import Path


def strip_comment(line):
    """Remove a ';' comment that is not inside a string literal."""
    out, in_str = [], False
    for ch in line:
        if ch == '"':
            in_str = not in_str
        elif ch == ';' and not in_str:
            break
        out.append(ch)
    return ''.join(out).rstrip()


def split_args(s):
    """Split macro arguments on commas outside quotes/parentheses."""
    args, cur, depth, in_str = [], [], 0, False
    for ch in s:
        if ch == '"':
            in_str = not in_str
        elif not in_str and ch in '([':
            depth += 1
        elif not in_str and ch in ')]':
            depth -= 1
        if ch == ',' and not in_str and depth == 0:
            args.append(''.join(cur).strip())
            cur = []
            continue
        cur.append(ch)
    if cur or args:
        args.append(''.join(cur).strip())
    return args


LABEL_RE = re.compile(r'^(\.?[A-Za-z_][\w.]*)(::?)(.*)$')
LOCAL_NOCOLON_RE = re.compile(r'^(\.[A-Za-z_]\w*)$')


def parse_asm_blocks(text):
    """Split an asm file into labelled blocks.

    Returns (blocks, order): blocks maps a label to a list of
    (command, args_string) tuples; local labels are stored as
    "Global.local". Code lines without a label before them are dropped.
    order is the list of labels in file order.
    """
    blocks, order = {}, []
    cur_global, cur = None, None
    for raw in text.splitlines():
        line = strip_comment(raw)
        if not line.strip():
            continue
        if not line[0].isspace():
            m = LABEL_RE.match(line.strip()) or LOCAL_NOCOLON_RE.match(line.strip())
            if m:
                name = m.group(1)
                if name.startswith('.'):
                    name = f'{cur_global}{name}'
                else:
                    cur_global = name
                cur = blocks.setdefault(name, [])
                order.append(name)
                rest = m.group(3).strip() if m.lastindex and m.lastindex >= 3 else ''
                if rest:
                    parts = rest.split(None, 1)
                    cur.append((parts[0], parts[1] if len(parts) > 1 else ''))
                continue
            # an unindented macro invocation; treat as code
        if cur is None:
            continue
        s = line.strip()
        parts = s.split(None, 1)
        cur.append((parts[0], parts[1] if len(parts) > 1 else ''))
    return blocks, order


@dataclass
class Warp:
    x: int
    y: int
    dest: str
    dest_warp: int


@dataclass
class BgEvent:
    x: int
    y: int
    text_const: str


@dataclass
class ObjEvent:
    index: int            # 1-based object id
    x: int
    y: int
    sprite: str
    movement: str         # WALK / STAY
    range_dir: str
    text_const: str
    extra: list = field(default_factory=list)   # item, or class/species + n
    const_name: str = ''


@dataclass
class Connection:
    direction: str
    name: str
    const: str
    offset: str


@dataclass
class YMap:
    index: int
    const: str
    width: int
    height: int
    name: str = ''
    tileset: str = ''
    connections: list = field(default_factory=list)
    border: int = 0
    warps: list = field(default_factory=list)
    bgs: list = field(default_factory=list)
    objects: list = field(default_factory=list)
    blk_file: str = ''
    indoor_group: str = ''


class Yellow:
    def __init__(self, root):
        self.root = Path(root)
        self.read_map_constants()
        self.read_headers()
        self.read_objects()
        self.read_blocks()
        self.read_texts()
        self.read_scripts()
        self.read_misc()

    def path(self, rel):
        return self.root / rel

    def read(self, rel):
        return (self.root / rel).read_text(encoding='utf-8')

    # ------------------------------------------------------------------
    def read_map_constants(self):
        self.map_consts = []          # (const, w, h) in id order
        self.maps = {}                # const -> YMap (only real maps later)
        self.all_dims = {}
        pending = []
        groups = {}
        idx = 0
        self.first_indoor = None
        self.num_city_maps = None
        for line in self.read('constants/map_constants.asm').splitlines():
            s = strip_comment(line).strip()
            m = re.match(r'map_const (\w+),\s*(\d+),\s*(\d+)', s)
            if m:
                c, w, h = m.group(1), int(m.group(2)), int(m.group(3))
                self.map_consts.append((c, w, h))
                self.all_dims[c] = (w, h, idx)
                pending.append(c)
                idx += 1
                continue
            m = re.match(r'end_indoor_group (\w+)', s)
            if m:
                for c in pending:
                    groups[c] = m.group(1)
                pending = []
                continue
            if s.startswith('DEF FIRST_INDOOR_MAP'):
                self.first_indoor = idx
                pending = []
            if s.startswith('DEF NUM_CITY_MAPS'):
                self.num_city_maps = idx
            if s.startswith('DEF FIRST_ROUTE_MAP'):
                pending = []
        self.indoor_groups = groups

    def read_headers(self):
        # The header pointer table is authoritative for which header belongs
        # to which map id: UndergroundPathRoute7Copy's header reuses the
        # UNDERGROUND_PATH_ROUTE_7 constant but sits at the _COPY slot.
        ptrs = re.findall(r'^\s*dw (\w+)_h\b', self.read('data/maps/map_header_pointers.asm'), re.M)
        self.skipped_maps = []
        for idx, (const, w, h) in enumerate(self.map_consts):
            name = ptrs[idx]
            if w == 0 or h == 0 or const.startswith('UNUSED_MAP'):
                continue
            path = self.path(f'data/maps/headers/{name}.asm')
            text = path.read_text()
            m = re.search(r'map_header (\w+), (\w+), (\w+)', text)
            hname, hconst, tileset = m.groups()
            if hconst != const:
                # copies (e.g. UNDERGROUND_PATH_ROUTE_7_COPY): unreachable in
                # Yellow, share another map's header; skip them.
                self.skipped_maps.append((const, name, f'header is {hname} ({hconst})'))
                continue
            if name != hname:
                self.skipped_maps.append((const, name, 'header label mismatch'))
                continue
            ym = YMap(idx, const, w, h, name=name, tileset=tileset)
            ym.indoor_group = self.indoor_groups.get(const, '')
            for cm in re.finditer(r'^\s*connection (\w+), (\w+), (\w+), (.+?)\s*$', text, re.M):
                ym.connections.append(Connection(*[g.strip() for g in cm.groups()]))
            self.maps[const] = ym
        self.by_name = {m.name: m for m in self.maps.values()}

    def read_objects(self):
        for ym in self.maps.values():
            text = self.read(f'data/maps/objects/{ym.name}.asm')
            consts = re.findall(r'^\s*const_export (\w+)', text, re.M)
            ym.border = int(re.search(r'db \$(\w+) ; border block', text).group(1), 16)
            for line in text.splitlines():
                s = strip_comment(line).strip()
                if s.startswith('warp_event '):
                    a = split_args(s[len('warp_event '):])
                    ym.warps.append(Warp(int(a[0]), int(a[1]), a[2], int(a[3])))
                elif s.startswith('bg_event '):
                    a = split_args(s[len('bg_event '):])
                    ym.bgs.append(BgEvent(int(a[0]), int(a[1]), a[2]))
                elif s.startswith('object_event '):
                    a = split_args(s[len('object_event '):])
                    i = len(ym.objects) + 1
                    o = ObjEvent(i, int(a[0]), int(a[1]), a[2], a[3], a[4], a[5], a[6:])
                    o.const_name = consts[i - 1] if i - 1 < len(consts) else ''
                    ym.objects.append(o)

    def read_blocks(self):
        labels = []
        for line in self.read('maps.asm').splitlines():
            s = strip_comment(line).strip()
            m = re.match(r'(\w+)_Blocks:', s)
            if m:
                labels.append(m.group(1))
            m = re.search(r'INCBIN "(maps/\w+\.blk)"', s)
            if m:
                for lab in labels:
                    if lab in self.by_name:
                        self.by_name[lab].blk_file = m.group(1)
                labels = []

    def read_texts(self):
        """All `_Foo::` text bodies from text/ and data/text/."""
        self.text_blocks = {}
        files = sorted(self.path('text').glob('*.asm')) + sorted(self.path('data/text').glob('*.asm'))
        for p in files:
            blocks, _ = parse_asm_blocks(p.read_text(encoding='utf-8'))
            self.text_blocks.update(blocks)

    def read_scripts(self):
        """Map scripts: text pointer tables, trainer headers, code blocks."""
        self.script_blocks = {}       # every label in scripts/ and data/items/marts.asm
        self.script_label_file = {}
        self.text_pointers = {}       # map name -> list of (label, const)
        self.script_pointers = {}     # map name -> list of (label, const)
        self.trainer_headers = {}     # header label -> dict
        self.script_text = {}         # map name -> raw file text
        paths = sorted(self.path('scripts').glob('*.asm'))
        for p in paths:
            text = p.read_text(encoding='utf-8')
            name = p.stem
            base = re.sub(r'_\d+$', '', name)
            self.script_text[base] = self.script_text.get(base, '') + text
            blocks, order = parse_asm_blocks(text)
            for lab in blocks:
                self.script_label_file[lab] = name
            self.script_blocks.update(blocks)
            for lab in order:
                if lab.endswith('_TextPointers'):
                    tp = []
                    for cmd, args in blocks[lab]:
                        if cmd == 'dw_const':
                            a = split_args(args)
                            tp.append((a[0], a[1]))
                    self.text_pointers[lab[:-len('_TextPointers')]] = tp
                if lab.endswith('_ScriptPointers'):
                    sp = []
                    for cmd, args in blocks[lab]:
                        if cmd == 'dw_const':
                            a = split_args(args)
                            sp.append((a[0], a[1]))
                    self.script_pointers[lab[:-len('_ScriptPointers')]] = sp
            for lab in order:
                for cmd, args in blocks[lab]:
                    if cmd == 'trainer':
                        a = split_args(args)
                        self.trainer_headers[lab] = {
                            'flag': a[0], 'sight': int(a[1]), 'battle': a[2],
                            'end': a[3], 'after': a[4], 'file': name}
        marts, _ = parse_asm_blocks(self.read('data/items/marts.asm'))
        self.script_blocks.update(marts)
        self.marts = {}
        for lab, body in marts.items():
            for cmd, args in body:
                if cmd == 'script_mart':
                    self.marts[lab] = split_args(args)

    def read_misc(self):
        # hidden events
        self.hidden_events = {}   # map const -> list of (x, y, func, arg)
        cur = None
        for line in self.read('data/events/hidden_events.asm').splitlines():
            s = strip_comment(line).strip()
            m = re.match(r'hidden_events_for (\w+)', s)
            if m:
                cur = m.group(1)
                self.hidden_events[cur] = []
                continue
            m = re.match(r'(hidden_event|hidden_text_predef) (.*)', s)
            if m and cur:
                a = split_args(m.group(2))
                self.hidden_events[cur].append((int(a[0]), int(a[1]), a[2], a[3], m.group(1)))
        # toggleable objects
        consts_by_map, cur = {}, None
        for line in self.read('constants/toggle_constants.asm').splitlines():
            s = strip_comment(line).strip()
            m = re.match(r'toggle_consts_for (\w+)', s)
            if m:
                cur = m.group(1)
                consts_by_map.setdefault(cur, [])
                continue
            m = re.match(r'const (TOGGLE_\w+)', s)
            if m and cur:
                consts_by_map[cur].append(m.group(1))
        states_by_map, cur = {}, None
        for line in self.read('data/maps/toggleable_objects.asm').splitlines():
            s = strip_comment(line).strip()
            m = re.match(r'toggleable_objects_for (\w+)', s)
            if m:
                cur = m.group(1)
                states_by_map.setdefault(cur, [])
                continue
            m = re.match(r'toggle_object_state (\w+),\s*(\w+)', s)
            if m and cur:
                states_by_map[cur].append((m.group(1), m.group(2)))
        self.toggles = {}   # map const -> {object const name: (TOGGLE_X, ON/OFF)}
        for mc, states in states_by_map.items():
            cs = consts_by_map.get(mc, [])
            assert len(cs) >= len(states), mc
            self.toggles[mc] = {obj: (cs[i], st) for i, (obj, st) in enumerate(states)}
        # event constants
        self.events = re.findall(r'^\s*const (EVENT_\w+)', self.read('constants/event_constants.asm'), re.M)
        # songs
        self.songs = dict((c, m) for m, c in re.findall(
            r'db (MUSIC_\w+), BANK\(\w+\) ; (\w+)', self.read('data/maps/songs.asm')))
        # wild data
        self.read_wild()
        # town map
        self.read_town_map()
        # fly warps
        self.fly_warps = []
        text = self.read('data/maps/special_warps.asm')
        order = re.findall(r'fly_warp_spec (\w+),\s*\.(\w+)', text)
        coords = dict((lab, (mc, int(x), int(y))) for lab, mc, x, y in re.findall(
            r'^\.(\w+):\s*fly_warp (\w+),\s*(\d+),\s*(\d+)', text, re.M))
        for mc, lab in order:
            _, x, y = coords[lab]
            self.fly_warps.append((mc, x, y))
        m = re.search(r'^NewGameWarp:\s*special_warp_spec REDS_HOUSE_2F,\s*(\d+),\s*(\d+)', text, re.M)
        self.new_game_warp = (int(m.group(1)), int(m.group(2))) if m else (3, 6)
        # key items
        self.key_items = set()
        for flag, item in re.findall(r'dbit (TRUE|FALSE)\s*; (\w+)', self.read('data/items/key_items.asm')):
            if flag == 'TRUE':
                self.key_items.add(item)
        self.escape_rope_tilesets = set(re.findall(r'db (\w+)', self.read('data/tilesets/escape_rope_tilesets.asm'))) - {'-1'}
        self.species = re.findall(r'^\s*const (\w+)\s*; \$', self.read('constants/pokemon_constants.asm'), re.M)

    def read_wild(self):
        self.wild_pointers = {}
        text = self.read('data/wild/grass_water.asm')
        labs = re.findall(r'^\s*dw (\w+)', text.split('WildDataPointers:')[1], re.M)
        for (mc, w, h), lab in zip(self.map_consts, labs):
            self.wild_pointers[mc] = lab
        self.wild_tables = {}
        for p in sorted(self.path('data/wild/maps').glob('*.asm')):
            t = p.read_text()
            for m in re.finditer(r'^(\w+):\s*$(.*?)(?=^\w+:|\Z)', t, re.M | re.S):
                lab, body = m.group(1), m.group(2)
                g = re.search(r'def_grass_wildmons (\d+)(.*?)end_grass_wildmons', body, re.S)
                w = re.search(r'def_water_wildmons (\d+)(.*?)end_water_wildmons', body, re.S)

                def mons(s):
                    return [(int(a), b) for a, b in re.findall(r'db\s+(\d+),\s*(\w+)', s)]
                self.wild_tables[lab] = {
                    'grass_rate': int(g.group(1)) if g else 0,
                    'grass': mons(g.group(2)) if g else [],
                    'water_rate': int(w.group(1)) if w else 0,
                    'water': mons(w.group(2)) if w else [],
                }
        self.super_rod = []
        for line in self.read('data/wild/super_rod.asm').splitlines():
            s = strip_comment(line).strip()
            m = re.match(r'db (\w+), (.*)', s)
            if m and m.group(1) != '-1':
                a = split_args(m.group(2))
                if len(a) == 8:
                    self.super_rod.append((m.group(1), [(a[i], int(a[i + 1])) for i in range(0, 8, 2)]))
        self.good_rod = [(b, int(a)) for a, b in re.findall(r'db (\d+), (\w+)', self.read('data/wild/good_rod.asm'))]

    def read_town_map(self):
        text = self.read('data/maps/town_map_entries.asm')
        ext = text.split('ExternalMapEntries:')[1].split('InternalMapEntries:')[0]
        self.outdoor_entries = [(int(x), int(y), n) for x, y, n in
                                re.findall(r'outdoor_map\s+(\d+),\s*(\d+),\s*(\w+)', ext)]
        inn = text.split('InternalMapEntries:')[1]
        self.indoor_entries = {g: (int(x), int(y), n) for g, x, y, n in
                               re.findall(r'indoor_map (\w+),\s*(\d+),\s*(\d+),\s*(\w+)', inn)}
        self.place_names = dict(re.findall(r'^(\w+Name):\s*db "([^"@]*)@"', self.read('data/maps/names.asm'), re.M))
