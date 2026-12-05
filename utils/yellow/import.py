#!/usr/bin/env python3
"""Import pokeyellow maps, events, text and wild data into Polished Crystal
format (staged output; see utils/yellow/README.md).

    python3 utils/yellow/import.py /path/to/pokeyellow --out utils/yellow/out

The output is deterministic: re-running over the same inputs gives the same
files, so the committed output can be diffed.
"""

import argparse
import json
import re
import shutil
import sys
from collections import Counter, OrderedDict, defaultdict
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))

from yellow_source import Yellow, parse_asm_blocks, split_args  # noqa: E402
import text_convert as tc  # noqa: E402
import live  # noqa: E402

PC_ROOT = HERE.parent.parent


# ---------------------------------------------------------------------------
# helpers

def camel_to_const(name):
    s = re.sub(r'(?<=[a-z0-9])(?=[A-Z])', '_', name)
    s = re.sub(r'(?<=[A-Z])(?=[A-Z][a-z])', '_', s)
    s = re.sub(r'(?<=[A-Za-z])(?=[0-9])', '_', s)
    return s.upper()


def pad(n, w=2):
    return f'{n:>{w}}'


def load_json(path):
    if path.exists():
        with open(path, encoding='utf-8') as f:
            return json.load(f)
    return None


class PCInfo:
    """Names defined in the live Polished Crystal tree (for validation)."""

    def __init__(self, root):
        self.root = Path(root)

        def consts(rel, pat=r'^\s*const (\w+)'):
            p = self.root / rel
            return set(re.findall(pat, p.read_text(encoding='utf-8'), re.M)) if p.exists() else set()
        self.sprites = consts('constants/sprite_constants.asm')
        self.music = consts('constants/music_constants.asm')
        self.items = consts('constants/item_constants.asm') | {
            f'TM_{m}' for m in re.findall(r'add_tm (\w+)', (self.root / 'constants/tmhm_constants.asm').read_text())} | {
            f'HM_{m}' for m in re.findall(r'add_hm (\w+)', (self.root / 'constants/tmhm_constants.asm').read_text())}
        self.species = consts('constants/pokemon_constants.asm')
        # PC's own flags (not the Yellow ones --apply merged in, tagged `; yellow`)
        self.events = consts('constants/event_flags.asm', r'^\s*const (\w+)(?![^\n]*; yellow)')
        self.landmarks = consts('constants/landmark_constants.asm')
        self.trainer_classes = consts('constants/trainer_constants.asm', r'^\s*trainerclass (\w+)')
        self.charmap = tc.load_pc_charmap(self.root / 'constants/charmap.asm')
        tc.PC_RAM_LABELS = set(re.findall(r'^(\w+)::', '\n'.join(
            p.read_text(encoding='utf-8') for p in (self.root / 'ram').glob('*.asm')), re.M))
        self.map_labels = set(re.findall(r'^(\w+)_MapScriptHeader:', '\n'.join(
            p.read_text(encoding='utf-8', errors='replace') for p in (self.root / 'maps').glob('*.asm')), re.M))


# ---------------------------------------------------------------------------
# static tables

# PC map groups: (group label, list of Yellow area keys). An area key is a
# Yellow outdoor map const or a town-map indoor group with any _2/_3 suffix
# removed. Every area must be listed exactly once.
GROUPS = [
    ('Pallet', ['PALLET_TOWN']),
    ('Viridian', ['VIRIDIAN_CITY']),
    ('Pewter', ['PEWTER_CITY']),
    ('Cerulean', ['CERULEAN_CITY']),
    ('Lavender', ['LAVENDER_TOWN']),
    ('Vermilion', ['VERMILION_CITY']),
    ('Celadon', ['CELADON_CITY']),
    ('Fuchsia', ['FUCHSIA_CITY']),
    ('Cinnabar', ['CINNABAR_ISLAND']),
    ('Saffron', ['SAFFRON_CITY']),
    ('IndigoPlateau', ['INDIGO_PLATEAU', 'POKEMON_LEAGUE']),
    ('RoutesNorth', ['ROUTE_1', 'ROUTE_2', 'ROUTE_3', 'ROUTE_4', 'ROUTE_22', 'ROUTE_23',
                     'ROUTE_24', 'ROUTE_25', 'SEA_COTTAGE']),
    ('RoutesCentral', ['ROUTE_5', 'ROUTE_6', 'ROUTE_7', 'ROUTE_8', 'ROUTE_9', 'ROUTE_10',
                       'ROUTE_11', 'ROUTE_12', 'ROUTE_13', 'ROUTE_14', 'ROUTE_15']),
    ('RoutesSouth', ['ROUTE_16', 'ROUTE_17', 'ROUTE_18', 'ROUTE_19', 'ROUTE_20', 'ROUTE_21']),
    ('ViridianForest', ['VIRIDIAN_FOREST']),
    ('MtMoon', ['MT_MOON']),
    ('RockTunnel', ['ROCK_TUNNEL']),
    ('PowerPlant', ['POWER_PLANT']),
    ('DiglettsCave', ['DIGLETTS_CAVE']),
    ('UndergroundPath', ['UNDERGROUND_PATH']),
    ('SSAnne', ['SS_ANNE']),
    ('PokemonTower', ['POKEMON_TOWER']),
    ('RocketHQ', ['ROCKET_HQ']),
    ('SilphCo', ['SILPH_CO']),
    ('SafariZone', ['SAFARI_ZONE']),
    ('SeafoamIslands', ['SEAFOAM_ISLANDS']),
    ('PokemonMansion', ['POKEMON_MANSION']),
    ('VictoryRoad', ['VICTORY_ROAD']),
    ('CeruleanCave', ['CERULEAN_CAVE']),
]

# Fly destinations: Yellow fly map -> (PC spawn const, PC engine flypoint flag)
FLY = {
    'PALLET_TOWN': ('SPAWN_PALLET', 'ENGINE_FLYPOINT_PALLET'),
    'VIRIDIAN_CITY': ('SPAWN_VIRIDIAN', 'ENGINE_FLYPOINT_VIRIDIAN'),
    'PEWTER_CITY': ('SPAWN_PEWTER', 'ENGINE_FLYPOINT_PEWTER'),
    'CERULEAN_CITY': ('SPAWN_CERULEAN', 'ENGINE_FLYPOINT_CERULEAN'),
    'LAVENDER_TOWN': ('SPAWN_LAVENDER', 'ENGINE_FLYPOINT_LAVENDER'),
    'VERMILION_CITY': ('SPAWN_VERMILION', 'ENGINE_FLYPOINT_VERMILION'),
    'CELADON_CITY': ('SPAWN_CELADON', 'ENGINE_FLYPOINT_CELADON'),
    'FUCHSIA_CITY': ('SPAWN_FUCHSIA', 'ENGINE_FLYPOINT_FUCHSIA'),
    'CINNABAR_ISLAND': ('SPAWN_CINNABAR', 'ENGINE_FLYPOINT_CINNABAR'),
    'INDIGO_PLATEAU': ('SPAWN_INDIGO', 'ENGINE_FLYPOINT_INDIGO_PLATEAU'),
    'SAFFRON_CITY': ('SPAWN_SAFFRON', 'ENGINE_FLYPOINT_SAFFRON'),
    'ROUTE_4': ('SPAWN_MT_MOON', 'ENGINE_FLYPOINT_MT_MOON'),
    'ROUTE_10': ('SPAWN_ROCK_TUNNEL', 'ENGINE_FLYPOINT_ROCK_TUNNEL'),
}

# Landmark const overrides for Yellow town-map name labels
LANDMARK_CONST = {
    'MountMoonName': 'MT_MOON',
    'SSAnneName': 'SS_ANNE',
    'RocketHQName': 'ROCKET_HQ',
    'SilphCoName': 'SILPH_CO',
}

# Landmarks in geographical order (PC's Kanto order) with their PC town-map
# pixel coordinates (gfx/town_map/kanto.bin). Landmarks PC already had keep
# PC's coordinates; Yellow-only ones sit beside their town or route.
LANDMARKS = [
    ('PALLET_TOWN', 52, 100), ('ROUTE_1', 52, 88), ('VIRIDIAN_CITY', 52, 76),
    ('ROUTE_2', 52, 68), ('VIRIDIAN_FOREST', 52, 60), ('PEWTER_CITY', 52, 44),
    ('ROUTE_3', 64, 44), ('MT_MOON', 76, 44), ('ROUTE_4', 92, 44),
    ('CERULEAN_CITY', 108, 44), ('CERULEAN_CAVE', 100, 36), ('ROUTE_24', 108, 36),
    ('ROUTE_25', 124, 28), ('SEA_COTTAGE', 140, 28), ('ROUTE_5', 108, 52),
    ('UNDERGROUND_PATH', 114, 66), ('ROUTE_6', 108, 68), ('VERMILION_CITY', 108, 76),
    ('SS_ANNE', 112, 84), ('DIGLETTS_CAVE', 116, 68), ('ROUTE_7', 96, 60),
    ('ROUTE_8', 124, 60), ('ROUTE_9', 124, 44), ('ROUTE_10', 140, 52),
    ('ROCK_TUNNEL', 140, 44), ('POWER_PLANT', 148, 52), ('LAVENDER_TOWN', 140, 60),
    ('POKEMON_TOWER', 144, 60), ('CELADON_CITY', 84, 60), ('ROCKET_HQ', 88, 60),
    ('SAFFRON_CITY', 108, 60), ('SILPH_CO', 112, 60), ('ROUTE_11', 124, 76),
    ('ROUTE_12', 140, 76), ('ROUTE_13', 132, 92), ('ROUTE_14', 124, 100),
    ('ROUTE_15', 108, 108), ('ROUTE_16', 68, 60), ('ROUTE_17', 76, 88),
    ('ROUTE_18', 80, 108), ('FUCHSIA_CITY', 92, 108), ('SAFARI_ZONE', 92, 100),
    ('ROUTE_19', 92, 120), ('ROUTE_20', 80, 132), ('SEAFOAM_ISLANDS', 68, 132),
    ('CINNABAR_ISLAND', 52, 132), ('POKEMON_MANSION', 50, 130), ('ROUTE_21', 52, 116),
    ('ROUTE_22', 40, 76), ('POKEMON_LEAGUE', 28, 36), ('ROUTE_23', 28, 64),
    ('VICTORY_ROAD', 28, 52), ('INDIGO_PLATEAU', 28, 36),
]

# Yellow maps not imported: PC keeps its own link rooms
SKIP_MAPS = ('TRADE_CENTER', 'COLOSSEUM')

DEFAULT_SPECIES_FALLBACK = {
    'MR_MIME': 'MR__MIME',
    'FARFETCHD': 'FARFETCH_D',
}

# Used only when item_map.json (owned by the trainers agent) is missing.
DEFAULT_ITEM_FALLBACK = {
    'ELIXER': 'ELIXIR',
    'MAX_ELIXER': 'MAX_ELIXIR',
    'PARLYZ_HEAL': 'PARALYZEHEAL',
    'SILPH_SCOPE': 'SILPHSCOPE2',
    'S_S_TICKET': 'S_S_TICKET',
}

MON_SPRITES = {
    # Yellow sprite -> default species when the object const does not name one
    'SPRITE_MONSTER': 'NIDORINO',
    'SPRITE_BIRD': 'PIDGEY',
    'SPRITE_FAIRY': 'CLEFAIRY',
    'SPRITE_SEEL': 'SEEL',
    'SPRITE_PIKACHU': 'PIKACHU',
    'SPRITE_SANDSHREW': 'SANDSHREW',
    'SPRITE_ODDISH': 'ODDISH',
    'SPRITE_BULBASAUR': 'BULBASAUR',
    'SPRITE_JIGGLYPUFF': 'JIGGLYPUFF',
    'SPRITE_CLEFAIRY': 'CLEFAIRY',
    'SPRITE_CHANSEY': 'CHANSEY',
}

MON_PAL = {'PIKACHU': 'YELLOW', 'CLEFAIRY': 'PINK', 'JIGGLYPUFF': 'PINK', 'CHANSEY': 'PINK',
           'SEEL': 'BLUE', 'BULBASAUR': 'GREEN', 'ODDISH': 'BLUE', 'SANDSHREW': 'BROWN',
           'PIDGEY': 'BROWN', 'SPEAROW': 'BROWN', 'FEAROW': 'BROWN', 'DODUO': 'BROWN',
           'NIDORINO': 'PURPLE', 'SLOWPOKE': 'PINK', 'PSYDUCK': 'YELLOW', 'MEOWTH': 'YELLOW',
           'CUBONE': 'BROWN', 'MACHOP': 'GRAY', 'KANGASKHAN': 'BROWN', 'LAPRAS': 'BLUE'}

THING_SPRITES = {'SPRITE_POKE_BALL', 'SPRITE_FOSSIL', 'SPRITE_PAPER', 'SPRITE_POKEDEX',
                 'SPRITE_CLIPBOARD', 'SPRITE_OLD_AMBER', 'SPRITE_UNUSED_OLD_AMBER', 'SPRITE_BOULDER'}

SHARED_TEXT_SPECIALS = {
    'PickUpItemText': 'itemball',
    'BoulderText': 'boulder',
    'PokeCenterSignText': 'pokecentersign',
    'MartSignText': 'martsign',
}

DEFAULT_SCRIPT_TABLE = {'CheckFightingMapTrainers', 'DisplayEnemyTrainerTextAndStartBattle', 'EndTrainerBattle'}


# ---------------------------------------------------------------------------

class Importer:
    def __init__(self, src, out, maps_dir):
        self.y = Yellow(src)
        # Yellow's link rooms clash with PC's own (kept via live_config.json)
        for c in SKIP_MAPS:
            self.y.maps.pop(c, None)
        self.live_config = load_json(Path(maps_dir) / 'live_config.json') or {}
        self.pc = PCInfo(PC_ROOT)
        self.out = Path(out)
        self.maps_dir = Path(maps_dir)
        self.todo = defaultdict(list)       # map name -> [(category, object, description)]
        self.counts = Counter()
        self.notes = []
        self.global_labels = {}             # label -> map name
        self.events_generated = []          # (flag, comment)
        self.init_set_events = []           # flags to set at new game (initially hidden)
        self.unmapped = defaultdict(set)
        self.char_issues = Counter()
        self.load_mappings()
        self.tileset_info = load_json(self.maps_dir / 'tileset_info.json') or {}
        self.engine_blocks = {}
        for p in sorted((self.y.root / 'engine').rglob('*.asm')):
            b, _ = parse_asm_blocks(p.read_text(encoding='utf-8'))
            for k, v in b.items():
                self.engine_blocks.setdefault(k, v)

    # -- mapping files ------------------------------------------------------
    def load_mappings(self):
        self.tileset_map = load_json(self.maps_dir / 'tileset_map.json')
        self.sprite_map = load_json(self.maps_dir / 'sprite_map.json')
        self.music_map = load_json(self.maps_dir / 'music_map.json')
        add = load_json(self.maps_dir / 'music_additions.json')
        if self.music_map is not None and add:
            # the music agent's converted/reused tracks win over placeholders
            self.music_map['tracks'].update(add.get('tracks', {}))
        self.class_map = load_json(self.maps_dir / 'trainer_class_map.json')
        self.species_map = load_json(self.maps_dir / 'species_map.json')
        self.item_map = load_json(self.maps_dir / 'item_map.json')
        self.trainer_index = load_json(self.maps_dir / 'out' / 'trainer_index.json')
        self.mapping_status = {
            'tileset_map.json': self.tileset_map is not None,
            'sprite_map.json': self.sprite_map is not None,
            'music_map.json': self.music_map is not None,
            'trainer_class_map.json': self.class_map is not None,
            'species_map.json': self.species_map is not None,
            'item_map.json': self.item_map is not None,
            'out/trainer_index.json': self.trainer_index is not None,
        }

    @staticmethod
    def _lookup(table, key):
        if not table:
            return None
        if isinstance(table, dict) and 'map' in table and isinstance(table['map'], dict):
            table = table['map']
        v = table.get(key)
        if isinstance(v, dict):
            for k in ('pc', 'pc_const', 'const', 'tileset', 'class', 'pc_class', 'species', 'item', 'sprite', 'music'):
                if k in v:
                    return v[k]
        return v

    def tileset(self, ytileset):
        v = self._lookup(self.tileset_map, ytileset) or self._lookup(self.tileset_map, f'TILESET_{ytileset}')
        return v or f'TILESET_GEN1_{ytileset}'

    def species(self, s):
        v = self._lookup(self.species_map, s)
        if v:
            return v
        v = DEFAULT_SPECIES_FALLBACK.get(s, s)
        if v not in self.pc.species:
            self.unmapped['species'].add(s)
        return v

    def item_kind(self, it):
        """(PC item const, kind) with kind in item/key_item/tmhm/missing."""
        e = (self.item_map or {}).get(it)
        if isinstance(e, dict):
            if e.get('pc'):
                return e['pc'], e.get('kind', 'item')
            self.unmapped['items_missing_in_pc'].add(it)
            return f'YELLOW_ITEM_{it}', 'missing'
        if isinstance(e, str):
            return e, 'item'
        v = DEFAULT_ITEM_FALLBACK.get(it, it)
        if v not in self.pc.items:
            self.unmapped['items'].add(it)
        kind = 'tmhm' if it.startswith(('TM_', 'HM_')) else 'key_item' if it in self.y.key_items else 'item'
        return v, kind

    def item(self, it):
        return self.item_kind(it)[0]

    def trainer(self, opp, n):
        ycls = opp[len('OPP_'):] if opp.startswith('OPP_') else opp
        e = self.trainer_index.get(f'{ycls},{n}') if self.trainer_index else None
        if e and e.get('pc_class'):
            return e['pc_class'], e.get('pc_id') or e.get('pc_index', n)
        if self.class_map:
            v = self.class_map.get(opp) or self.class_map.get(ycls)
            if isinstance(v, str):
                self.unmapped['trainer_parties'].add(f'{ycls},{n}')
                return v, n
        self.unmapped['trainer_classes'].add(ycls)
        return f'YELLOW_CLASS_{ycls}', n

    def sprite(self, ys):
        e = self.sprite_map['sprites'].get(ys) if self.sprite_map else None
        if not e:
            self.unmapped['sprites'].add(ys)
            return 'SPRITE_RED', 0
        return e['pc'], e.get('pal', 0)

    def music(self, mconst):
        ymusic = self.y.songs.get(mconst, 'MUSIC_NONE')
        mm = self.music_map or {}
        if mconst in mm.get('maps', {}):
            return mm['maps'][mconst]
        t = mm.get('tracks', {}).get(ymusic)
        if isinstance(t, dict):
            return t['pc']
        if t:
            return t
        self.unmapped['music'].add(ymusic)
        return 'MUSIC_NONE'

    # -- areas / groups -----------------------------------------------------
    def area_of(self, ym):
        if ym.index < self.y.first_indoor:
            return ym.const
        g = ym.indoor_group
        if re.fullmatch(r'ROUTE_\d+', g):
            return g
        return re.sub(r'_\d+$', '', g)

    def build_groups(self):
        by_area = defaultdict(list)
        for ym in sorted(self.y.maps.values(), key=lambda m: m.index):
            by_area[self.area_of(ym)].append(ym)
        listed = [a for _, areas in GROUPS for a in areas]
        missing = set(by_area) - set(listed)
        assert not missing, f'areas not assigned to a group: {missing}'
        self.groups = []
        for label, areas in GROUPS:
            ms = []
            for a in areas:
                ms += by_area.get(a, [])
            # outdoor maps first, then indoor, keeping Yellow id order
            ms.sort(key=lambda m: (m.index >= self.y.first_indoor, m.index))
            assert len(ms) < 255
            self.groups.append((label, ms))
        self.map_group = {}
        for gi, (label, ms) in enumerate(self.groups, 1):
            for mi, m in enumerate(ms, 1):
                self.map_group[m.const] = (gi, mi)

    # -- warps ----------------------------------------------------------------
    def resolve_last_map(self):
        sources = defaultdict(set)
        for m in self.y.maps.values():
            for w in m.warps:
                if w.dest != 'LAST_MAP':
                    sources[w.dest].add(m.const)
        self.warp_sources = sources
        self.multi_source = {}

    def warp_dest(self, ym, w, wi):
        """PC destination for Yellow warp w (index wi, 1-based) of map ym.

        Yellow LAST_MAP means "the last outdoor map" (wLastMap, sometimes
        set by map scripts, e.g. Route22Gate). Resolve it statically: a
        source map S qualifies if S's warp n leads back into this map; if
        several do, prefer the one whose target warp is on the same row as
        this warp (two-sided gates). Unresolvable warps use PC's -1
        ("return through the warp you came from").
        """
        if w.dest != 'LAST_MAP':
            if w.dest not in self.y.maps:
                # Silph Co elevator: destination is set by the elevator script
                self.counts['warps_script_set'] += 1
                self.multi_source[f'{ym.const} warp {wi}'] = [f'{w.dest} (set by script)']
                return ym.const, wi
            return w.dest, w.dest_warp
        n = w.dest_warp
        cands = []
        for s in sorted(self.warp_sources.get(ym.const, [])):
            sm = self.y.maps[s]
            if len(sm.warps) >= n and sm.warps[n - 1].dest == ym.const:
                cands.append((s, sm.warps[n - 1].dest_warp))
        if len(cands) > 1:
            outdoor = [(s, k) for s, k in cands if self.y.maps[s].tileset in ('OVERWORLD', 'PLATEAU')]
            if outdoor:
                cands = outdoor
        if len(cands) > 1:
            same_row = [(s, k) for s, k in cands
                        if 0 < k <= len(ym.warps) and ym.warps[k - 1].y == w.y]
            if same_row:
                cands = same_row
        srcs = sorted({s for s, _ in cands})
        if len(srcs) == 1:
            self.counts['warps_last_map_resolved'] += 1
            return srcs[0], n
        self.counts['warps_last_map_backup'] += 1
        self.multi_source[f'{ym.const} warp {wi}'] = srcs
        return (srcs[0] if srcs else ym.const), -1

    # -- landmarks --------------------------------------------------------------
    def build_landmarks(self):
        """Landmarks in LANDMARKS order (one per Yellow town-map name)."""
        coords = {}
        for x, y, lab in self.y.outdoor_entries:
            coords.setdefault(lab, (x, y))
        for g, (x, y, lab) in self.y.indoor_entries.items():
            coords.setdefault(lab, (x, y))
        by_const = {}
        for lab in coords:
            by_const[LANDMARK_CONST.get(lab, camel_to_const(lab[:-4]))] = lab
        order = [c for c, _, _ in LANDMARKS]
        assert set(order) == set(by_const), (set(order) ^ set(by_const))
        self.landmarks = []      # (const, label, x, y, display, yellow grid xy)
        for const, px, py in LANDMARKS:
            lab = by_const[const]
            base = lab[:-4]
            display = tc.recase(self.y.place_names.get(lab, base)).replace('#', 'Poké').replace('<PKMN>', 'Pokémon')
            if len(display) > 11 and ' ' in display:
                display = display.replace(' ', '¯', 1)
            self.landmarks.append((const, lab, px, py, display, coords[lab]))
        self.landmark_of_label = {lab: const for const, lab, *_ in self.landmarks}

    def landmark(self, ym):
        if ym.index < self.y.first_indoor:
            lab = self.y.outdoor_entries[ym.index][2]
        elif ym.const in ('TRADE_CENTER', 'COLOSSEUM'):
            return 'SPECIAL_MAP'
        else:
            lab = self.y.indoor_entries[ym.indoor_group][2]
        return self.landmark_of_label[lab]

    # -- per-map attributes -----------------------------------------------------
    def environment(self, ym):
        t = ym.tileset
        if t in ('OVERWORLD', 'PLATEAU'):
            return 'TOWN' if ym.index < self.y.num_city_maps else 'ROUTE'
        if t == 'FOREST':
            return 'CAVE'  # tilesets agent: forest tileset has no TIMEOFDAY/roof palette
        if t == 'CAVERN':
            return 'CAVE'
        if t == 'SHIP_PORT':
            return 'ISOLATED'
        if t in ('GATE', 'FOREST_GATE', 'UNDERGROUND'):
            return 'INDOOR' if ym.name.endswith('2F') or 'RestHouse' in ym.name else 'GATE'
        if t in self.y.escape_rope_tilesets:
            return 'DUNGEON'
        return 'INDOOR'

    def sign(self, ym, env):
        if env == 'TOWN':
            return 'SIGN_WOOD' if ym.const.endswith('_TOWN') else 'SIGN_CITY'
        if env == 'ROUTE':
            if ym.tileset == 'FOREST':
                return 'SIGN_FOREST'
            if ym.const in ('ROUTE_19', 'ROUTE_20', 'ROUTE_21'):
                return 'SIGN_WATER'
            return 'SIGN_ROUTE'
        if env == 'CAVE':
            return 'SIGN_FOREST' if ym.tileset == 'FOREST' else 'SIGN_CAVE'
        if env == 'ISOLATED':
            return 'SIGN_WATER'
        return 'SIGN_BUILDING'

    @staticmethod
    def palette(env, ym):
        if env in ('TOWN', 'ROUTE', 'ISOLATED'):
            return 'PALETTE_NITE' if ym.tileset == 'FOREST' else 'PALETTE_AUTO'
        if env == 'CAVE':
            # Yellow's only dark maps (needs Flash): PC's IN_DARKNESS bit
            if ym.const in ('ROCK_TUNNEL_1F', 'ROCK_TUNNEL_B1F'):
                return 'PALETTE_NITE | IN_DARKNESS'
            return 'PALETTE_NITE'
        return 'PALETTE_DAY'

    # -- text helpers -----------------------------------------------------------
    def resolve_far(self, label):
        return (self.y.text_blocks.get(label) or self.y.script_blocks.get(label)
                or self.engine_blocks.get(label))

    def body_of(self, label):
        return self.y.script_blocks.get(label) or self.engine_blocks.get(label)

    def classify_text(self, label):
        if label in SHARED_TEXT_SPECIALS:
            return {'kind': SHARED_TEXT_SPECIALS[label]}
        body = self.body_of(label)
        if body is None:
            return {'kind': 'missing'}
        first = body[0][0] if body else ''
        specials = {
            'script_pokecenter_nurse': 'nurse', 'script_mart': 'mart',
            'script_cable_club_receptionist': 'cableclub', 'script_players_pc': 'pc',
            'script_bills_pc': 'pc', 'script_pokecenter_pc': 'pc',
            'script_prize_vendor': 'prizevendor', 'script_vending_machine': 'vending',
        }
        if first in specials:
            return {'kind': specials[first], 'body': body}
        if first == 'text_asm':
            hl = [a for c, a in body if c == 'ld' and a.startswith('hl,')]
            calls = [a.strip() for c, a in body if c in ('call', 'jp')]
            if hl:
                hdr = hl[0].split(',', 1)[1].strip()
                if hdr in self.y.trainer_headers and len(body) <= 4 and self.talks_to_trainer(body):
                    return {'kind': 'trainer', 'header': hdr, 'body': body}
            pbody = self.print_only(label)
            if pbody is not None:
                body = pbody
            else:
                return {'kind': 'scripted', 'body': body}
        try:
            res = tc.tokenize(body, self.resolve_far)
        except tc.NotPlainText as e:
            return {'kind': 'scripted', 'body': body, 'why': str(e)}
        fars = [a.strip() for c, a in body if c == 'text_far']
        single = fars[0] if len(fars) == 1 and all(c in ('text_far', 'text_end') for c, _ in body) else None
        return {'kind': 'text', 'res': res, 'body': body, 'far': single}

    def talks_to_trainer(self, body):
        """`text_asm; ld hl, <header>` then TalkToTrainer: called directly,
        through a `jr`/`jp` to a shared tail that calls it, or by falling
        through into that tail (the last trainer before the shared label)."""
        rest = [(c, a.strip()) for c, a in body if c not in ('text_asm', 'ld')]
        if ('call', 'TalkToTrainer') in rest or not rest:
            return True
        if len(rest) == 1 and rest[0][0] in ('jr', 'jp'):
            tail = self.body_of(rest[0][1]) or []
            return any(c == 'call' and a.strip() == 'TalkToTrainer' for c, a in tail)
        return False

    def code_of(self, label):
        """Commands of a routine, excluding a leading text_asm."""
        body = self.body_of(label) or []
        return [(c, a.strip()) for c, a in body if c != 'text_asm']

    def local(self, label, t):
        return label.split('.')[0] + t if t.startswith('.') else t

    def print_only(self, label, depth=0):
        """If routine `label` only prints one text (directly or via a
        farcall to a helper that does), return that text's body."""
        code = self.code_of(label)
        ends = {('jp', 'TextScriptEnd'), ('ret', ''), ('jp', 'TextScriptEnd ; unnecessary')}
        if code and code[-1] in ends:
            code = code[:-1]
        if len(code) == 1 and code[0][0] in ('farcall', 'callfar', 'call', 'jp', 'farjp') and depth < 2:
            return self.print_only(code[0][1].split(',')[-1].strip(), depth + 1)
        if len(code) == 2 and code[0][0] == 'ld' and code[0][1].startswith('hl,') and code[1] == ('call', 'PrintText'):
            t = self.local(label, code[0][1][3:].strip())
            return self.body_of(t) or self.resolve_far(t)
        return None

    def expand_calls(self, label):
        """Routine body plus bodies of farcalled helpers (one level)."""
        body = list(self.body_of(label) or [])
        for k, v in self.y.script_blocks.items():
            if k.startswith(label + '.'):
                body += v
        extra = []
        for c, a in body:
            if c in ('farcall', 'callfar', 'farjp'):
                t = a.split(',')[-1].strip()
                if t in self.y.script_blocks:
                    extra += self.y.script_blocks[t]
                    for k, v in self.y.script_blocks.items():
                        if k.startswith(t + '.'):
                            extra += v
        return body + extra

    def describe_script(self, label, limit=220):
        """One-line summary of a Yellow text_asm/script routine."""
        body = self.expand_calls(label)
        parts = []
        seen = set()

        def add(s):
            if s not in seen:
                seen.add(s)
                parts.append(s)
        prev_ld = {}
        for cmd, args in body:
            a = args.strip()
            if cmd in ('CheckEvent', 'CheckEventReuseA', 'CheckEventAfterBranchReuseA', 'CheckBothEventsSet', 'CheckEitherEventSet'):
                add(f'checks {a.split(",")[0]}')
            elif cmd in ('SetEvent', 'SetEventReuseHL', 'SetEvents', 'SetEventRange'):
                add(f'sets {a}')
            elif cmd in ('ResetEvent', 'ResetEventReuseHL', 'ResetEvents', 'ResetEventRange'):
                add(f'resets {a}')
            elif cmd == 'lb' and a.startswith('bc,'):
                prev_ld['bc'] = a[3:].strip()
            elif cmd == 'ld' and a.startswith('a,'):
                prev_ld['a'] = a[2:].strip()
            elif cmd == 'ld' and a.startswith('hl,'):
                v = a[3:].strip()
                if v.endswith('Text') or v.startswith('.') and 'Text' in v:
                    add(f'text {v}')
                prev_ld['hl'] = v
            elif cmd in ('call', 'jp', 'callfar', 'farcall', 'jpfar', 'predef', 'predef_jump', 'farjp'):
                fn = a.split(',')[-1].strip()
                if fn == 'GiveItem':
                    add(f'gives {prev_ld.get("bc", "?")}')
                elif fn == 'GivePokemon':
                    add(f'gives mon {prev_ld.get("bc", "?")}')
                elif fn in ('ShowObject', 'HideObject', 'ShowObject2'):
                    add(f'{fn.lower()} {prev_ld.get("a", "?")}')
                elif fn in ('PrintText', 'DisplayTextID', 'TextScriptEnd', 'EnableAutoTextBoxDrawing',
                            'PlayDefaultMusic', 'UpdateSprites', 'DelayFrames', 'Delay3', 'TextScriptEndingText',
                            'IsItemInBag', 'YesNoChoice', 'PrintText_NoCreatingTextBox', 'GBFadeOutToBlack', 'GBFadeInFromBlack'):
                    if fn == 'YesNoChoice':
                        add('yes/no')
                    if fn == 'IsItemInBag':
                        add(f'checks bag for {prev_ld.get("b", prev_ld.get("bc", "?"))}')
                else:
                    add(f'{cmd} {fn}')
            elif cmd == 'text_far':
                add(f'text {a}')
            elif cmd.startswith('script_'):
                add(cmd)
        s = '; '.join(parts) or 'code (no recognisable calls)'
        if len(s) > limit:
            s = s[:limit - 1] + '…'
        return s

    def first_text_of(self, label):
        body = self.expand_calls(label)
        for cmd, args in body:
            if cmd == 'text_far':
                return args.strip()
        return None


# ---------------------------------------------------------------------------
# per-map generation

class MapGen:
    def __init__(self, imp, ym):
        self.imp = imp
        self.y = imp.y
        self.ym = ym
        self.name = ym.name
        self.texts = OrderedDict()      # label -> list of lines
        self.local_labels = {}          # yellow label -> emitted label
        self.scripts = []               # extra script blocks (list of lines)
        self.flags = []                 # (flag, comment) generated here
        self.todo_header = []
        self.callbacks = []
        tp = imp.y.text_pointers.get(ym.name, [])
        self.text_ptr = {const: lab for lab, const in tp}

    # -- labels / text emission -------------------------------------------------
    def label_for(self, ylabel, prefer=None):
        """Emitted label name for a Yellow label (strip leading _)."""
        if ylabel in self.local_labels:
            return self.local_labels[ylabel]
        base = prefer or ylabel.lstrip('_').replace('.', '_')
        lab = base
        owner = self.imp.global_labels.get(lab)
        if (owner is not None and owner != self.name) or lab in self.imp.pc_reserved_labels:
            lab = f'{self.name}_{base}'
        n = 2
        while lab in self.imp.global_labels and self.imp.global_labels[lab] != self.name:
            lab = f'{self.name}_{base}{n}'
            n += 1
        self.imp.global_labels[lab] = self.name
        self.local_labels[ylabel] = lab
        return lab

    def emit_text_res(self, lab, res, final=None, comment=None):
        if lab in self.texts:
            return lab
        tc.finish(res)
        lines = tc.render(res, final=final)
        notes = []
        for issue in res.issues:
            notes.append(f'\t; TODO(yellow): {issue}')
            self.imp.counts['text_issues'] += 1
        if res.dropped:
            notes.append(f'\t; yellow: dropped {", ".join(sorted(set(res.dropped)))}')
        for s in tc.text_strings(res):
            for ch in tc.invalid_chars(s, self.imp.pc.charmap):
                self.imp.char_issues[ch] += 1
        head = [f'{lab}:'] + ([f'\t; {comment}'] if comment else [])
        self.texts[lab] = head + notes + lines
        self.imp.counts['texts'] += 1
        return lab

    def emit_yellow_text(self, ylabel, final=None):
        """Emit the text behind a Yellow text label (text_far target or
        pointer label). Returns emitted label or None if not plain text."""
        if ylabel in self.local_labels and self.local_labels[ylabel] in self.texts:
            return self.local_labels[ylabel]
        body = self.imp.resolve_far(ylabel)
        if body is None:
            return None
        try:
            res = tc.tokenize(body, self.imp.resolve_far)
        except tc.NotPlainText:
            return None
        lab = self.label_for(ylabel)
        return self.emit_text_res(lab, res, final=final)

    def text_for_pointer(self, cls, plabel):
        """Label for the text of a plain-text pointer."""
        if cls.get('far'):
            return self.emit_yellow_text(cls['far'])
        lab = self.label_for(plabel)
        return self.emit_text_res(lab, cls['res'])

    def placeholder_text(self, base, desc):
        lab = self.label_for(f'{base}TodoText', prefer=f'{base}TodoText')
        res = tc.TextResult()
        res.tokens = [['text', '…'], ['done', '']]
        self.emit_text_res(lab, res, comment=f'TODO(yellow): placeholder; {desc}')
        return lab

    def stub_text_for_scripted(self, plabel, desc):
        """For scripted NPCs: the first text the script prints, else a placeholder."""
        first = self.imp.first_text_of(plabel)
        if first:
            lab = self.emit_yellow_text(first)
            if lab:
                return lab
        return self.placeholder_text(plabel.replace('Text', ''), desc)

    def add_todo(self, category, obj, desc):
        self.imp.todo[self.name].append((category, obj, desc))
        self.imp.counts[f'todo_{category}'] += 1

    def new_flag(self, flag, comment, initially_set=False):
        base, n = flag, 2
        while flag in self.imp.all_flags:
            flag = f'{base}_{n}'
            n += 1
        self.imp.all_flags.add(flag)
        self.flags.append((flag, comment))
        if initially_set:
            self.imp.init_set_events.append(flag)
        return flag

    # -- warps -------------------------------------------------------------------
    def warps(self):
        out = []
        for wi, w in enumerate(self.ym.warps, 1):
            dest, n = self.imp.warp_dest(self.ym, w, wi)
            out.append(f'\twarp_event {pad(w.x)}, {pad(w.y)}, {dest}, {n}')
            self.imp.counts['warps'] += 1
        return out

    # -- bg events ----------------------------------------------------------------
    def bg_events(self):
        out = []
        for i, bg in enumerate(self.ym.bgs):
            plabel = self.text_ptr.get(bg.text_const)
            xy = f'{pad(bg.x)}, {pad(bg.y)}'
            if not plabel:
                out.append(f'\t; TODO(yellow): sign {bg.text_const} has no text pointer')
                continue
            cls = self.imp.classify_text(plabel)
            k = cls['kind']
            if k == 'text':
                lab = self.text_for_pointer(cls, plabel)
                out.append(f'\tbg_event {xy}, BGEVENT_JUMPTEXT, {lab}')
                self.imp.counts['signs'] += 1
            elif k in ('pokecentersign', 'martsign'):
                out.append(f'\tbg_event {xy}, BGEVENT_JUMPSTD, {k}')
                self.imp.counts['signs'] += 1
            elif k == 'pc':
                out.append(f'\tbg_event {xy}, BGEVENT_JUMPSTD, pcscript')
            elif k == 'vending':
                out.append(f'\tbg_event {xy}, BGEVENT_JUMPSTD, vendingmachine')
            else:
                desc = self.imp.describe_script(plabel)
                lab = self.stub_script(plabel, desc)
                out.append(f'\tbg_event {xy}, BGEVENT_READ, {lab}')
                self.add_todo('bg_script', f'bg {bg.text_const} ({bg.x},{bg.y})', f'{plabel}: {desc}')
        out += self.hidden_events()
        return out

    def stub_script(self, ylabel, desc, kind='script'):
        """A script stub that shows the routine's first text, for wave 3."""
        key = ylabel + '_Script'
        if key in self.local_labels:
            return self.local_labels[key]
        lab = self.label_for(key, prefer=ylabel.replace('Text', '') + 'Script')
        first = self.imp.first_text_of(ylabel)
        tlab = self.emit_yellow_text(first) if first else None
        lines = [f'{lab}:', f'; TODO(yellow): scripted in Yellow ({ylabel}): {desc}']
        lines.append(f'\tjumptext {tlab}' if tlab else '\tend')
        self.scripts.append(lines)
        return lab

    def hidden_events(self):
        out = []
        ycount = Counter()
        for x, y, func, arg, macro in self.y.hidden_events.get(self.ym.const, []):
            xy = f'{pad(x)}, {pad(y)}'
            if func == 'HiddenItems':
                item = self.imp.item(arg)
                flag = self.new_flag(f'EVENT_{self.ym.const}_HIDDEN_{item}', f'{self.name} hidden {arg} ({x}, {y})')
                out.append(f'\tbg_event {xy}, BGEVENT_ITEM + {item}, {flag}')
                self.imp.counts['hidden_items'] += 1
            elif func in ('OpenPokemonCenterPC', 'OpenRedsPC'):
                out.append(f'\tbg_event {xy}, BGEVENT_JUMPSTD, pcscript')
                self.imp.counts['hidden_pcs'] += 1
            elif func in ('PrintBookcaseText',):
                out.append(f'\tbg_event {xy}, BGEVENT_JUMPSTD, difficultbookshelf')
            elif func in ('PrintMagazinesText',):
                out.append(f'\tbg_event {xy}, BGEVENT_JUMPSTD, magazinebookshelf')
            elif func in ('PrintTrashText',):
                out.append(f'\tbg_event {xy}, BGEVENT_JUMPSTD, trashcan')
            else:
                ycount[func] += 1
                base = f'{self.name}Hidden{func}{"_" + str(ycount[func]) if ycount[func] > 1 else ""}'
                lab = self.label_for(base, prefer=base + 'Script')
                text_lab = None
                desc = f'{func} {arg}'
                if func == 'PrintBenchGuyText':
                    pass
                cand = arg if macro == 'hidden_text_predef' else None
                if func == 'HiddenCoins':
                    desc = f'hidden coins ({arg})'
                    self.imp.counts['hidden_coins'] += 1
                if cand:
                    text_lab = self.emit_yellow_text(cand)
                lines = [f'{lab}:', f'; TODO(yellow): hidden event {func}, {arg}']
                lines.append(f'\tjumptext {text_lab}' if text_lab else '\tend')
                self.scripts.append(lines)
                out.append(f'\tbg_event {xy}, BGEVENT_READ, {lab}')
                self.add_todo('hidden_event', f'hidden ({x},{y})', desc)
        return out

    # -- objects -------------------------------------------------------------------
    def movement(self, o):
        mv, rd = o.movement, o.range_dir
        if mv == 'WALK':
            if rd == 'UP_DOWN':
                return 'SPRITEMOVEDATA_WALK_UP_DOWN', 1, 0
            if rd == 'LEFT_RIGHT':
                return 'SPRITEMOVEDATA_WALK_LEFT_RIGHT', 0, 1
            return 'SPRITEMOVEDATA_WANDER', 1, 1
        return {
            'DOWN': 'SPRITEMOVEDATA_STANDING_DOWN', 'UP': 'SPRITEMOVEDATA_STANDING_UP',
            'LEFT': 'SPRITEMOVEDATA_STANDING_LEFT', 'RIGHT': 'SPRITEMOVEDATA_STANDING_RIGHT',
            'NONE': 'SPRITEMOVEDATA_STANDING_DOWN', 'ANY_DIR': 'SPRITEMOVEDATA_SPINRANDOM_SLOW',
            'BOULDER_MOVEMENT_BYTE_2': 'SPRITEMOVEDATA_STRENGTH_BOULDER',
        }.get(rd, 'SPRITEMOVEDATA_STANDING_DOWN'), 0, 0

    def toggle(self, o):
        return self.y.toggles.get(self.ym.const, {}).get(o.const_name)

    def toggle_flag(self, o):
        t = self.toggle(o)
        if not t:
            return '-1'
        tconst, state = t
        flag = self.new_flag('EVENT_TOGGLE_' + tconst[len('TOGGLE_'):],
                             f'{self.name} {o.const_name}: hidden when set (Yellow {tconst}, initially {state})',
                             initially_set=(state == 'OFF'))
        self.imp.counts['toggle_flags'] += 1
        return flag

    def mon_species_for(self, o, default):
        name = o.const_name.split('_', 1)[-1] if o.const_name else ''
        for sp in sorted(self.y.species, key=len, reverse=True):
            if sp and sp in name:
                return sp
        return default

    def objects(self):
        out = []
        trainers = []
        for o in self.ym.objects:
            extra = [e for e in o.extra]
            if len(extra) == 1 and extra[0] == '0':
                extra = []
            xy = f'{pad(o.x)}, {pad(o.y)}'
            plabel = self.text_ptr.get(o.text_const)
            mvt, ry, rx = self.movement(o)
            spr, pal = self.imp.sprite(o.sprite)
            if len(extra) == 1:
                yitem = extra[0]
                item, kind = self.imp.item_kind(yitem)
                t = self.toggle(o)
                flag = self.new_flag(f'EVENT_{self.ym.const}_{item.replace("YELLOW_ITEM_", "")}',
                                     f'{self.name} item ball {yitem}' + (f' (Yellow {t[0]})' if t else ''))
                self.imp.counts['item_balls'] += 1
                if kind == 'missing':
                    out.append(f'\t; TODO(yellow): {yitem} has no PC item; define {item} or script it')
                    self.add_todo('missing_item', o.const_name, f'item ball {yitem}: PC lacks this key item')
                if kind == 'tmhm':
                    out.append(f'\ttmhmball_event {xy}, {item}, {flag}')
                elif kind in ('key_item', 'missing'):
                    out.append(f'\tkeyitemball_event {xy}, {item}, {flag}')
                else:
                    out.append(f'\titemball_event {xy}, {item}, 1, {flag}')
                continue
            if len(extra) == 2 and extra[0].startswith('OPP_'):
                out.append(self.trainer_object(o, plabel, extra, xy, mvt, spr, pal))
                continue
            if len(extra) == 2:
                out.append(self.static_mon(o, plabel, extra, xy))
                continue
            flag = self.toggle_flag(o)
            cls = self.imp.classify_text(plabel) if plabel else {'kind': 'missing'}
            k = cls['kind']
            if k == 'boulder' or mvt == 'SPRITEMOVEDATA_STRENGTH_BOULDER':
                out.append(f'\tstrengthboulder_event {xy}' + (f', {flag}' if flag != '-1' else ''))
                self.imp.counts['boulders'] += 1
                continue
            if k == 'nurse':
                out.append(f'\tpc_nurse_event {xy}')
                self.imp.counts['nurses'] += 1
                continue
            if k == 'mart':
                mart = 'MART_' + camel_to_const(plabel.replace('ClerkText', '').replace('Text', ''))
                self.imp.marts.append((mart, plabel, self.y.marts.get(plabel, [])))
                out.append(f'\tobject_event {xy}, {spr}, {mvt}, {ry}, {rx}, -1, {pal}, OBJECTTYPE_COMMAND, pokemart, MARTTYPE_STANDARD, {mart}, {flag}')
                self.imp.counts['mart_clerks'] += 1
                continue
            is_mon = o.sprite in MON_SPRITES
            cmd = 'jumptext' if o.sprite in THING_SPRITES else 'jumptextfaceplayer'
            if k == 'text':
                lab = self.text_for_pointer(cls, plabel)
                self.imp.counts['npc_text'] += 1
            else:
                desc = self.imp.describe_script(plabel) if plabel else 'no text pointer'
                if k == 'cableclub':
                    desc = 'cable club receptionist (PC: link is on Pokecenter 2F)'
                lab = self.stub_text_for_scripted(plabel or f'{self.name}Object{o.index}', desc)
                self.add_todo('npc_script', o.const_name or f'object {o.index}', f'{plabel}: {desc}')
            if is_mon:
                species = self.imp.species(self.mon_species_for(o, MON_SPRITES[o.sprite]))
                mpal = MON_PAL.get(species, 'RED')
                out.append(f'\tpokemon_event {xy}, {species}, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_{mpal}, {lab}, {flag}')
                self.imp.counts['mon_npcs'] += 1
            else:
                out.append(f'\tobject_event {xy}, {spr}, {mvt}, {ry}, {rx}, -1, {pal}, OBJECTTYPE_COMMAND, {cmd}, {lab}, {flag}')
        return out

    def trainer_object(self, o, plabel, extra, xy, mvt, spr, pal):
        opp, n = extra
        cls_c, pid = self.imp.trainer(opp, int(n))
        flag = self.toggle_flag(o)
        self.imp.counts['trainers'] += 1
        cls = self.imp.classify_text(plabel) if plabel else {'kind': 'missing'}
        if cls['kind'] == 'trainer':
            hdr = self.y.trainer_headers[cls['header']]
            base = plabel[:-len('Text')] if plabel.endswith('Text') else plabel
            lab = self.label_for(f'GenericTrainer{base}', prefer=f'GenericTrainer{base}')
            lines = [f'{lab}:', f'\tgenerictrainer {cls_c}, {pid}, {hdr["flag"]}, .SeenText, .BeatenText', '']
            after = self.text_lines(hdr['after'])
            lines += after + ['']
            lines += ['.SeenText:'] + self.text_lines(hdr['battle']) + ['']
            lines += ['.BeatenText:'] + self.text_lines(hdr['end'], final='done')
            self.scripts.append(lines)
            self.imp.counts['generic_trainers'] += 1
            self.imp.trainer_flags.add(hdr['flag'])
            return (f'\tobject_event {xy}, {spr}, {mvt}, {0}, {0}, -1, {pal}, OBJECTTYPE_GENERICTRAINER, '
                    f'{hdr["sight"]}, {lab}, {flag}')
        desc = self.imp.describe_script(plabel) if plabel else 'no text pointer'
        lab = self.stub_script(plabel or f'{self.name}Trainer{o.index}Text', desc)
        self.add_todo('trainer_script', o.const_name, f'{opp} #{n} ({cls_c}, {pid}); {plabel}: {desc}')
        return (f'\tobject_event {xy}, {spr}, {mvt}, 0, 0, -1, {pal}, OBJECTTYPE_SCRIPT, 0, {lab}, {flag}'
                f' ; trainer {cls_c}, {pid}')

    def text_lines(self, ylabel, final=None):
        """Inline text lines for a Yellow text label (pointer or text_far)."""
        body = self.imp.body_of(ylabel) or self.imp.resolve_far(ylabel)
        try:
            res = tc.tokenize(body, self.imp.resolve_far)
        except (tc.NotPlainText, TypeError) as e:
            self.imp.counts['text_issues'] += 1
            return [f'\t; TODO(yellow): {ylabel} is not plain text ({e})', '\ttext "…"', '\tdone']
        # mark the text_far targets as consumed so they are not re-emitted
        for c, a in body:
            if c == 'text_far':
                self.imp.consumed_texts.add((self.name, a.strip()))
        tc.finish(res)
        for s in tc.text_strings(res):
            for ch in tc.invalid_chars(s, self.imp.pc.charmap):
                self.imp.char_issues[ch] += 1
        return tc.render(res, final=final)

    def static_mon(self, o, plabel, extra, xy):
        yspecies, level = extra
        species = self.imp.species(yspecies)
        flag = self.toggle_flag(o)
        if flag == '-1':
            flag = self.new_flag(f'EVENT_{self.ym.const}_{species}', f'{self.name} static {yspecies}')
        self.imp.counts['static_mons'] += 1
        const = o.const_name or f'{camel_to_const(self.name)}_{species}'
        lab = self.label_for(f'{self.name}{camel_to_const(yspecies).title().replace("_", "")}{o.index}Script',
                             prefer=f'{self.name}Static{o.index}Script')
        lines = [f'{lab}:', f'; static encounter from Yellow ({plabel})',
                 '\tfaceplayer', f'\tcry {species}', '\tpause 15',
                 f'\tloadwildmon {species}, {level}', '\tstartbattle', f'\tdisappear {const}',
                 '\treloadmapafterbattle', '\tend']
        self.scripts.append(lines)
        spr = 'SPRITE_BALL_CUT_TREE' if o.sprite == 'SPRITE_POKE_BALL' else 'SPRITE_MON_ICON'
        if spr == 'SPRITE_MON_ICON':
            return (f'\tobject_event {xy}, SPRITE_MON_ICON, SPRITEMOVEDATA_POKEMON, 0, {species}, -1, 0, '
                    f'OBJECTTYPE_SCRIPT, NO_FORM, {lab}, {flag}')
        return (f'\tobject_event {xy}, {spr}, SPRITEMOVEDATA_STILL, 0, 0, -1, PAL_NPC_ENV_RED, '
                f'OBJECTTYPE_SCRIPT, 0, {lab}, {flag}')

    # -- leftover Yellow texts (used by map scripts) ----------------------------------
    def script_texts(self):
        """Emit every text_far target referenced by the map's script file that
        was not emitted already, so wave 3 has the strings in place."""
        text = self.y.script_text.get(self.name, '')
        targets = []
        for m in re.finditer(r'^\s*text_far (\w+)', text, re.M):
            t = m.group(1)
            if t not in targets:
                targets.append(t)
        n = 0
        for t in targets:
            if (self.name, t) in self.imp.consumed_texts:
                continue
            if t in self.local_labels and self.local_labels[t] in self.texts:
                continue
            if self.emit_yellow_text(t):
                n += 1
        self.imp.counts['script_only_texts'] += n

    def tileset_todos(self):
        ym = self.ym
        info = self.imp.tileset_info
        cut = info.get('cut_tree_blocks', {})
        if ym.tileset in cut.get('tilesets', []):
            trees = {int(a.lstrip('$'), 16) for a, b in cut.get('swaps', [])}
            data = (self.y.root / ym.blk_file).read_bytes()
            spots = [(i % ym.width, i // ym.width) for i, b in enumerate(data[:ym.width * ym.height]) if b in trees]
            if spots:
                self.add_todo('cut_tree', f'{len(spots)} block(s)',
                              'candidate cut-tree blocks (Yellow CutTreeBlockSwaps ids; most are scenery) at block coords ' + ' '.join(f'({x},{y})' for x, y in spots)
                              + '; PC needs cuttree_event objects + cut block variants')
        if 'Elevator' in ym.name:
            self.add_todo('elevator', 'elevator', 'Yellow elevator menu script sets the warp destination; '
                          'port to PC elevator (elevfloor tables)')
        if ym.name in ('ViridianGym', 'RocketHideoutB1F', 'RocketHideoutB2F', 'RocketHideoutB3F', 'RocketHideoutB4F'):
            if 'Spinner' in self.y.script_text.get(ym.name, '') or 'spinner' in self.y.script_text.get(ym.name, '').lower():
                self.add_todo('spinner', 'spinner tiles', 'Yellow spinner arrows are map-script driven; '
                              'tiles are plain floor in the GEN1 tilesets')
        if ym.name in ('SeafoamIslandsB3F', 'SeafoamIslandsB4F'):
            self.add_todo('water_warp', 'current warps', 'warps on water squares (currents): '
                          'PC collision cannot trigger them; use coord events')

    def map_script_todo(self):
        self.tileset_todos()
        sp = self.y.script_pointers.get(self.name)
        if sp and not {lab for lab, _ in sp} <= DEFAULT_SCRIPT_TABLE:
            states = [c for lab, c in sp if lab not in DEFAULT_SCRIPT_TABLE]
            self.imp.scene_maps.append(self.name)
            self.add_todo('map_script', f'{len(states)} script states',
                          ', '.join(s.replace(f'SCRIPT_{self.name.upper()}_', '') for s in states))
        coords = re.findall(r'dbmapcoord\s+(\d+),\s*(\d+)', self.y.script_text.get(self.name, ''))
        if coords:
            self.add_todo('coord_trigger', f'{len(coords)} coords',
                          ' '.join(f'({x},{y})' for x, y in coords[:24]) + (' …' if len(coords) > 24 else ''))
        body = self.y.script_blocks.get(f'{self.name}_Script', [])
        calls = [a.split(',')[-1].strip() for c, a in body if c in ('call', 'jp', 'callfar', 'farcall')]
        interesting = [c for c in calls if c not in ('EnableAutoTextBoxDrawing', 'ExecuteCurMapScriptInTable',
                                                     'CallFunctionInTable')]
        return interesting

    # -- assemble the file ---------------------------------------------------------------
    def generate(self):
        ym = self.ym
        warps = self.warps()
        objs = self.objects()
        bgs = self.bg_events()
        self.script_texts()
        extra_calls = self.map_script_todo()
        if ym.const in FLY:
            self.callbacks.append(f'\tcallback MAPCALLBACK_NEWMAP, {ym.name}FlyPoint')
            self.scripts.insert(0, [f'{ym.name}FlyPoint:', f'\tsetflag {FLY[ym.const][1]}', '\tendcallback'])
        lines = []
        todos = self.imp.todo.get(self.name, [])
        if todos:
            lines.append(f'; TODO(yellow): scripted — {len(todos)} item(s); see utils/yellow/README.md')
        lines += [f'{ym.name}_MapScriptHeader:', '\tdef_scene_scripts', '', '\tdef_callbacks']
        lines += self.callbacks
        lines += ['', '\tdef_warp_events'] + warps
        lines += ['', '\tdef_coord_events']
        lines += ['', '\tdef_bg_events'] + bgs
        lines += ['', '\tdef_object_events'] + objs
        if ym.objects:
            lines += ['', '\tobject_const_def']
            for o in ym.objects:
                lines.append(f'\tconst {o.const_name}' if o.const_name else '\tconst_skip')
        if extra_calls:
            lines += ['', f'; yellow: {ym.name}_Script also calls: {", ".join(dict.fromkeys(extra_calls))}']
        for blk in self.scripts:
            lines += [''] + blk
        for lab, tl in self.texts.items():
            lines += [''] + tl
        return '\n'.join(lines) + '\n'


# ---------------------------------------------------------------------------

GEN = '; Generated by utils/yellow/import.py; do not edit (see utils/yellow/README.md, "Live build").'
TEMPLATES = HERE / 'templates'


def template(name):
    return (TEMPLATES / name).read_text(encoding='utf-8').rstrip('\n')


def write(out, rel, lines):
    p = out / rel
    p.parent.mkdir(parents=True, exist_ok=True)
    text = lines if isinstance(lines, str) else '\n'.join(lines).rstrip('\n') + '\n'
    p.write_text(text, encoding='utf-8')


def run(args):
    imp = Importer(args.yellow, args.out, args.maps_dir)
    y = imp.y
    out = imp.out
    if out.exists() and args.clean:
        # only remove what this importer writes: out/ also holds the
        # trainers agent's files (trainer_index.json, ...), which it reads
        for d in ('maps', 'constants', 'data', 'ram', 'gfx'):
            if (out / d).exists():
                shutil.rmtree(out / d)
        for f in ('report.json', 'TODO.md', 'yellow_event_flags.asm'):
            if (out / f).exists():
                (out / f).unlink()
    (out / 'maps').mkdir(parents=True, exist_ok=True)

    imp.build_groups()
    imp.resolve_last_map()
    imp.build_landmarks()
    imp.all_flags = set(y.events)
    imp.marts = []
    imp.ablk_of = {}
    imp.trainer_flags = set()
    imp.consumed_texts = set()
    imp.scene_maps = []
    imp.pc_reserved_labels = {'PickUpItemText', 'BoulderText', 'PokeCenterSignText', 'MartSignText'}

    # reserve labels emitted by maps in id order so naming is stable
    ordered = sorted(y.maps.values(), key=lambda m: m.index)
    per_map_flags = []
    for ym in ordered:
        g = MapGen(imp, ym)
        text = g.generate()
        (out / 'maps' / f'{ym.name}.asm').write_text(live.mark_generated(text), encoding='utf-8')
        per_map_flags.append((ym, g.flags))

    write_blocks(imp, out)
    write_constants(imp, out)
    write_maps_tables(imp, out)
    write_attributes(imp, out)
    write_scripts_asm(imp, out)
    write_scenes(imp, out)
    write_roofs(imp, out)
    write_event_flags(imp, out, per_map_flags)
    write_landmarks(imp, out)
    write_wild(imp, out)
    write_marts(imp, out)
    report = write_report(imp, out)
    if args.update_readme:
        update_readme(imp, report)
    print(json.dumps(report['counts'], indent=1, sort_keys=True))
    if args.apply:
        live.apply(imp, out, Path(args.apply), prune_flags=args.prune_pc_flags)
    return imp


def extra_groups(imp):
    return imp.live_config.get('extra_groups', [])


def num_groups(imp):
    return len(imp.groups) + len(extra_groups(imp))


def write_blocks(imp, out):
    """Copy Yellow .blk files to .ablk, applying the tilesets agent's
    per-map block patches (edge warps, elevation walls). Maps that share a
    .blk keep sharing one .ablk unless their patched data differs."""
    y = imp.y
    try:
        from tileset_patches import pc_blocks
    except ImportError:
        pc_blocks = None
        imp.notes.append('tileset_patches.py missing: block patches not applied')
    by_data = OrderedDict()
    imp.blk_notes = []
    for ym in sorted(y.maps.values(), key=lambda m: m.index):
        data = (y.root / ym.blk_file).read_bytes()
        need = ym.width * ym.height
        if len(data) != need:
            imp.blk_notes.append(f'{ym.blk_file} ({ym.name}): {len(data)} bytes, map is {ym.width}x{ym.height}={need}; '
                                 f'{"padded with border block" if len(data) < need else "truncated"}')
            data = data[:need] + bytes([ym.border]) * max(0, need - len(data))
        patched = pc_blocks(ym.name, data, ym.width) if pc_blocks else data
        if patched != data:
            imp.counts['ablk_patched_maps'] += 1
        stem = Path(ym.blk_file).stem
        key = (stem, patched)
        by_data.setdefault(key, []).append(ym)
    stems = Counter(stem for stem, _ in by_data)
    lines = [GEN, '; Yellow maps first, then the PC maps of utils/yellow/live_config.json.', '']
    imp.ablk_files = []
    for (stem, data), ms in by_data.items():
        fname = stem if stems[stem] == 1 else ms[0].name
        (out / 'maps' / f'{fname}.ablk').write_bytes(data)
        imp.ablk_files.append(fname)
        lines.append(f'SECTION "{ms[0].name}_BlockData", ROMX')
        for m in ms:
            lines.append(f'{m.name}_BlockData:')
            imp.ablk_of[m.name] = fname
        lines.append(f'\tINCBIN "maps/{fname}.ablk.lzp"')
        lines.append('')
    for g in extra_groups(imp):
        for m in g['maps']:
            lines += [f'SECTION "{m["name"]}_BlockData", ROMX', f'{m["name"]}_BlockData:',
                      f'\tINCBIN "maps/{m["ablk"]}.ablk.lzp"', '']
    for lab, ablk in imp.live_config.get('extra_blocks', {}).items():
        lines += [f'SECTION "{lab}", ROMX', f'{lab}:', f'\tINCBIN "maps/{ablk}.ablk.lzp"', '']
    write(out, 'data/maps/blocks.asm', lines)
    imp.counts['ablk_files'] = len(by_data)


def write_constants(imp, out):
    lines = [template('map_constants.head.asm'), GEN, '', '\tconst_def', '']
    gi = 0
    for gi, (label, ms) in enumerate(imp.groups, 1):
        lines.append(f'\tnewgroup {"":52} ; {gi:2} ({label})')
        for mi, m in enumerate(ms, 1):
            lines.append(f'\tmap_const {m.const + ",":40} {pad(m.width)}, {pad(m.height)} ; {mi:2}')
        lines.append('')
    for g in extra_groups(imp):
        gi += 1
        lines.append(f'\tnewgroup {"":52} ; {gi:2} ({g["label"]}, PC)')
        for mi, m in enumerate(g['maps'], 1):
            lines.append(f'\tmap_const {m["const"] + ",":40} {pad(m["width"])}, {pad(m["height"])} ; {mi:2}')
        lines.append('')
    lines.append(f'DEF NUM_MAP_GROUPS EQU const_value ; {gi}')
    write(out, 'constants/map_constants.asm', lines)
    imp.counts['map_groups'] = len(imp.groups)
    imp.counts['maps'] = sum(len(ms) for _, ms in imp.groups)


def roof_of_group(imp, ms):
    """Yellow town roof palette name for a group (tileset_info.json)."""
    by_idx = imp.tileset_info.get('roof_palette_by_yellow_map_index', [])
    outdoor = [m for m in ms if m.index < len(by_idx)]
    return by_idx[outdoor[0].index] if outdoor else None


def write_roofs(imp, out):
    """MapGroupRoofs (roof tile graphics) and the per-group roof colours.

    The GEN1 tilesets come after NO_ROOF_TILESETS, so no roof graphics are
    loaded (-1 for every group). Their roof colours (palette slot ROOF, colours
    1-2 outdoors) come from gfx/tilesets/roofs.pal by map group: Yellow's town
    colour for morn/day, darkened for nite/eve, greyed for overcast."""
    rl = ['MapGroupRoofs:', GEN, '; entries correspond to map groups',
          '; values are indexes for LoadMapGroupRoof.Roofs',
          '; GEN1 tilesets load no roof graphics; roof colours are in gfx/tilesets/roofs.pal.',
          '\ttable_width 1', '\tdb -1             ; 0']
    names = ['N/A']
    for gi, (label, ms) in enumerate(imp.groups, 1):
        roof = roof_of_group(imp, ms)
        names.append(roof or 'N/A')
        rl.append(f'\tdb -1             ; {gi} ({label})' + (f' {roof}' if roof else ''))
    gi = len(imp.groups)
    for g in extra_groups(imp):
        gi += 1
        names.append(g.get('roof', 'N/A'))
        rl.append(f'\tdb -1             ; {gi} ({g["label"]}, PC)')
    rl.append('\tassert_table_length NUM_MAP_GROUPS + 1')
    write(out, 'data/maps/roofs.asm', rl)

    colors = imp.tileset_info.get('roof_colors', {})

    def clamp(v):
        return max(0, min(31, round(v)))

    def row(name, kind):
        c = colors.get(name)
        if not c:
            c = [[21, 21, 21], [11, 11, 11]] if kind == 'normal' else [[16, 16, 16], [8, 8, 8]]
            c = [c[0], c[1]]
            day = nite = eve = c
        elif kind == 'normal':
            day = c
            nite = [[clamp(v * 0.55) for v in rgb] for rgb in c]
            eve = [[clamp(v * 0.8) for v in rgb] for rgb in c]
        else:  # overcast: towards grey, darker
            day = [[clamp(v * 0.45 + 4) for v in rgb] for rgb in c]
            nite = [[clamp(v * 0.3 + 2) for v in rgb] for rgb in c]
            eve = [[clamp(v * 0.4 + 3) for v in rgb] for rgb in c]
        f = lambda pair: ', '.join(','.join(f'{v:02}' for v in rgb) for rgb in pair)  # noqa: E731
        return f'\tRGB  {f(day)},  {f(nite)},  {f(eve)}  ; {name}'
    for fname, kind in (('roofs.pal', 'normal'), ('roofs_overcast.pal', 'overcast')):
        pl = [GEN.replace('.asm', '.pal'), 'if !DEF(MONOCHROME)',
              ';            morn/day,            nite,                eve']
        pl += [row(n, kind) for n in names]
        pl += ['else', 'rept NUM_MAP_GROUPS + 1', '\tMONOCHROME_RGB_TWO', '\tMONOCHROME_RGB_TWO_NIGHT',
               '\tMONOCHROME_RGB_TWO_EVE', 'endr', 'endc']
        write(out, f'gfx/tilesets/{fname}', pl)


def write_maps_tables(imp, out):
    lines = [template('maps.head.asm'), GEN, '', 'MapGroupPointers::',
             '; pointers to the first map header of each map group', '\ttable_width 2']
    for gi in range(1, num_groups(imp) + 1):
        lines.append(f'\tdw MapGroup{gi}')
    lines.append('\tassert_table_length NUM_MAP_GROUPS')
    imp.map_env = {}
    gi = 0
    for gi, (label, ms) in enumerate(imp.groups, 1):
        lines += ['', f'MapGroup{gi}: ; {label}']
        for m in ms:
            env = imp.environment(m)
            imp.map_env[m.const] = env
            sign = imp.sign(m, env)
            phone = 1 if env in ('CAVE', 'DUNGEON') else 0
            lines.append(f'\tmap {m.name}, {imp.tileset(m.tileset)}, {env}, {sign}, {imp.landmark(m)}, '
                         f'{imp.music(m.const)}, {phone}, {imp.palette(env, m)}')
    for g in extra_groups(imp):
        gi += 1
        lines += ['', f'MapGroup{gi}: ; {g["label"]} (PC)']
        for m in g['maps']:
            lines.append(f'\tmap {m["name"]}, {m["header"]}')
    write(out, 'data/maps/maps.asm', lines)


def write_attributes(imp, out):
    lines = [template('attributes.head.asm'), GEN,
             "; Connection offsets are copied unchanged: Yellow's and PC's `connection`",
             '; macros take the same (direction, Name, CONST, offset-in-blocks) arguments.', '']
    n = 0
    for gi, (label, ms) in enumerate(imp.groups, 1):
        for m in ms:
            lines.append(f'\tmap_attributes {m.name}, {m.const}, ${m.border:x}')
            for c in m.connections:
                lines.append(f'\tconnection {c.direction}, {c.name}, {c.const}, {c.offset}')
                n += 1
            lines.append('')
    for g in extra_groups(imp):
        for m in g['maps']:
            lines.append(f'\tmap_attributes {m["name"]}, {m["const"]}, {m["border"]}')
    write(out, 'data/maps/attributes.asm', lines)
    imp.counts['connections'] = n


def write_scripts_asm(imp, out):
    lines = [GEN, '']
    budget = 11000
    for gi, (label, ms) in enumerate(imp.groups, 1):
        part, size, chunk = 1, 0, []

        def flush():
            nonlocal part
            if chunk:
                suffix = f' {part}' if part > 1 or len(ms) > len(chunk) else ''
                lines.append(f'SECTION "Yellow {label} Scripts{suffix}", ROMX')
                lines.append('')
                for m in chunk:
                    lines.append(f'INCLUDE "maps/{m.name}.asm"')
                lines.append('')
                lines.append('')
                part += 1
        for m in ms:
            est = estimate_size(out / 'maps' / f'{m.name}.asm')
            if chunk and size + est > budget:
                flush()
                chunk, size = [], 0
            chunk.append(m)
            size += est
        flush()
    for g in extra_groups(imp):
        lines += [f'SECTION "PC {g["label"]} Scripts", ROMX', '']
        lines += [f'INCLUDE "maps/{m["name"]}.asm"' for m in g['maps']]
        lines.append('')
    write(out, 'data/maps/scripts.asm', lines)


def write_scenes(imp, out):
    """Scene variables: one WRAM byte per map that has scene scripts.

    Maps get one automatically when their Yellow script has story states
    (imp.scene_maps); live_config.json `scene_maps` adds more, `extra_groups`
    maps carry their own. The bytes live in a fixed-size block so adding one
    does not move the rest of the save."""
    cfg = imp.live_config
    entries = []   # (map const, wram label)
    seen = set()
    by_name = {m.name: m for m in imp.y.maps.values()}
    names = list(imp.scene_maps) + [n for n in cfg.get('scene_maps', []) if n not in imp.scene_maps]
    for n in names:
        assert n in by_name, f'live_config.json scene_maps: unknown map {n}'
        entries.append((by_name[n].const, f'w{n}SceneID'))
    for g in extra_groups(imp):
        for m in g['maps']:
            if m.get('scene'):
                entries.append((m['const'], m['scene']))
    sl = ['MACRO scene_var', '; db group, map', '; dw address', '\tmap_id \\1', '\tdw \\2', 'ENDM', '', GEN,
          '; Add a scene byte for a map: list it in utils/yellow/live_config.json',
          '; `scene_maps` and re-run the importer with --apply.', '', 'MapScenes::']
    rl = [GEN, '; map scene bytes (see data/maps/scenes.asm)', 'wMapSceneIDs::']
    for const, lab in entries:
        sl.append(f'\tscene_var {const + ",":36} {lab}')
        if lab not in seen:
            rl.append(f'{lab}:: db')
            seen.add(lab)
    sl.append('\tdb -1')
    size = cfg.get('scene_bytes', 96)
    assert len(seen) <= size, f'{len(seen)} scene bytes > scene_bytes {size} in live_config.json'
    rl += [f'\tds {size} - (@ - wMapSceneIDs) ; free scene bytes', 'wMapSceneIDsEnd::']
    write(out, 'data/maps/scenes.asm', sl)
    write(out, 'ram/map_scenes.asm', rl)
    imp.counts['scene_vars'] = len(seen)


def write_event_flags(imp, out, per_map_flags):
    """Yellow's flags as a list; --apply merges them into the live
    constants/event_flags.asm (free const_skip slots, tagged `; yellow`)."""
    y = imp.y
    collide = sorted(set(y.events) & imp.pc.events)
    lines = ['; Yellow event flags (generated by utils/yellow/import.py).',
             '; --apply merges these into constants/event_flags.asm.', '',
             f'; Yellow EVENT_* constants ({len(y.events)}), names kept; Yellow const_skip/const_next',
             '; gaps are dropped.']
    imp.yellow_flags = []
    for e in y.events:
        lines.append(f'\tconst {e}' + (' ; also defined in PC' if e in imp.pc.events else ''))
        imp.yellow_flags.append(e)
    lines += ['', '; Generated: item balls, hidden items, toggleable objects, static mons.',
              '; Toggle flags: set = object hidden (PC object_event semantics).']
    gen = 0
    for ym, flags in per_map_flags:
        if not flags:
            continue
        lines.append(f'; {ym.name}')
        for flag, comment in flags:
            lines.append(f'\tconst {flag} ; {comment}')
            imp.yellow_flags.append(flag)
            gen += 1
    write(out, 'yellow_event_flags.asm', lines)
    init = [GEN, '; Yellow toggleable objects that start hidden (included in InitialEvents).']
    init += [f'\tdw {f}' for f in imp.init_set_events]
    write(out, 'data/events/yellow_initial_events.asm', init)
    imp.counts['event_flags_yellow'] = len(y.events)
    imp.counts['event_flags_generated'] = gen
    imp.counts['event_flags_total'] = len(y.events) + gen
    imp.counts['event_flags_initially_set'] = len(imp.init_set_events)
    imp.event_collisions = collide


# PC's SPAWN_* and FLY_* orders (constants/map_data_constants.asm and the
# ENGINE_FLYPOINT_* flags depend on them)
SPAWN_ORDER = ['SPAWN_PALLET', 'SPAWN_VIRIDIAN', 'SPAWN_PEWTER', 'SPAWN_MT_MOON', 'SPAWN_CERULEAN',
               'SPAWN_ROCK_TUNNEL', 'SPAWN_VERMILION', 'SPAWN_LAVENDER', 'SPAWN_SAFFRON', 'SPAWN_CELADON',
               'SPAWN_FUCHSIA', 'SPAWN_CINNABAR', 'SPAWN_INDIGO']
FLY_ORDER = ['SPAWN_PALLET', 'SPAWN_VIRIDIAN', 'SPAWN_PEWTER', 'SPAWN_MT_MOON', 'SPAWN_CERULEAN',
             'SPAWN_VERMILION', 'SPAWN_ROCK_TUNNEL', 'SPAWN_LAVENDER', 'SPAWN_CELADON', 'SPAWN_SAFFRON',
             'SPAWN_FUCHSIA', 'SPAWN_CINNABAR', 'SPAWN_INDIGO']
FLY_LANDMARK = {'ROUTE_4': 'MT_MOON', 'ROUTE_10': 'ROCK_TUNNEL'}


def write_landmarks(imp, out):
    lc = ['; Landmarks indexes (see data/maps/landmarks.asm)', GEN, '',
          '\tconst_def', '\tconst SPECIAL_MAP        ; 00', 'DEF KANTO_LANDMARK EQU const_value']
    for i, (const, lab, px, py, disp, yxy) in enumerate(imp.landmarks, 1):
        lc.append(f'\tconst {const:18} ; {i:02x}')
    lc += ['DEF NUM_LANDMARKS EQU const_value', template('landmark_constants.tail.asm')]
    write(out, 'constants/landmark_constants.asm', lc)
    ld = [template('landmarks.head.asm'), '', GEN,
          '; x, y: pixels on the Kanto town map (gfx/town_map/kanto.bin); see LANDMARKS in import.py.', '',
          'Landmarks:', '\ttable_width 4', '\tlandmark  -8, -16, SpecialMapName']
    for const, lab, px, py, disp, (yx, yy) in imp.landmarks:
        ld.append(f'\tlandmark {px:3}, {py:3}, {lab} ; Yellow town map ({yx}, {yy})')
    ld += ['\tassert_table_length NUM_LANDMARKS', '', 'SpecialMapName:        rawchar "?@"']
    for const, lab, px, py, disp, _ in imp.landmarks:
        ld.append(f'{lab + ":":22} rawchar "{disp}@"')
    write(out, 'data/maps/landmarks.asm', ld)
    # spawn points and fly points
    warps = {FLY[mc][0]: (mc, x, yy) for mc, x, yy in imp.y.fly_warps}
    assert set(warps) == set(SPAWN_ORDER), set(warps) ^ set(SPAWN_ORDER)
    hx, hy = imp.y.new_game_warp if hasattr(imp.y, 'new_game_warp') else (3, 6)
    sp = ['MACRO spawn', '; map, x, y', '\tmap_id \\1', '\tdb \\2, \\3', 'ENDM', '', GEN,
          "; Yellow's fly warps (data/maps/special_warps.asm) in PC's SPAWN_* order.", '',
          'SpawnPoints:', '; entries correspond to SPAWN_* constants', '\ttable_width 4', '',
          f'\tspawn REDS_HOUSE_2F,             {pad(hx)}, {pad(hy)} ; SPAWN_HOME (Yellow NewGameWarp)', '']
    for spawn in SPAWN_ORDER:
        mc, x, yy = warps[spawn]
        sp.append(f'\tspawn {mc + ",":26} {pad(x)}, {pad(yy)} ; {spawn}')
    sp += ['', '\tspawn N_A,                       -1, -1', '', '\tassert_table_length NUM_SPAWNS + 1']
    fp = [GEN, '; entries correspond to FLY_* constants', 'Flypoints:', '\t; landmark, spawn point']
    for spawn in FLY_ORDER:
        mc = warps[spawn][0]
        lm = FLY_LANDMARK.get(mc) or imp.landmark(imp.y.maps[mc])
        fp.append(f'\tdb {lm + ",":20} {spawn}')
    fp.append('\tdb -1')
    write(out, 'data/maps/spawn_points.asm', sp)
    write(out, 'data/maps/flypoints.asm', fp)
    imp.counts['landmarks'] = len(imp.landmarks)
    imp.counts['spawn_points'] = len(imp.y.fly_warps) + 1


# PC: 7 grass slots (30,30,20,10,5,3,2 %), 3 water slots (60,30,10 %)
PC_GRASS = [30, 30, 20, 10, 5, 3, 2]
PC_WATER = [60, 30, 10]
Y_SLOTS = [51, 51, 39, 25, 25, 25, 13, 13, 11, 3]


def collapse_slots(mons, pc_probs):
    """Pick, for each PC slot, the Yellow slot covering the midpoint of the PC
    slot's cumulative probability range. Keeps common mons common and the
    rare tail rare."""
    ycum, c = [], 0
    for p in Y_SLOTS:
        c += p / 256
        ycum.append(c)
    out, c = [], 0
    for p in pc_probs:
        mid = (c + p / 200)
        c += p / 100
        i = next(i for i, v in enumerate(ycum) if mid <= v + 1e-9)
        out.append(mons[i])
    return out


def write_wild(imp, out):
    y = imp.y
    grass = [GEN, '; Yellow grass encounters. Yellow has no time of day: morn/day/nite are identical.',
             "; 10 Yellow slots are collapsed to PC's 7 (see collapse_slots in import.py).", '']
    water = [GEN, '; Yellow surfing encounters.', '']
    nwild = 0
    for mc in [m.const for m in sorted(y.maps.values(), key=lambda m: m.index)]:
        lab = y.wild_pointers.get(mc)
        if not lab or lab == 'NothingWildMons' or lab not in y.wild_tables:
            continue
        t = y.wild_tables[lab]
        if not t['grass'] and not t['water']:
            continue
        nwild += 1
        if t['grass']:
            rate = max(1, round(t['grass_rate'] * 100 / 256))
            grass += [f'\tdef_grass_wildmons {mc}', f'\tdb {rate} percent ; encounter rate (Yellow {t["grass_rate"]}/256)']
            slots = collapse_slots(t['grass'], PC_GRASS)
            for tod in ('morn', 'day', 'nite'):
                grass.append(f'\t; {tod}')
                for lv, sp in slots:
                    grass.append(f'\twildmon {pad(lv)}, {imp.species(sp)}')
            grass += ['\tend_grass_wildmons', '']
            imp.counts['wild_grass_maps'] += 1
        if t['water']:
            rate = max(1, round(t['water_rate'] * 100 / 256))
            water += [f'\tdef_water_wildmons {mc}', f'\tdb {rate} percent ; encounter rate (Yellow {t["water_rate"]}/256)']
            for lv, sp in collapse_slots(t['water'], PC_WATER):
                water.append(f'\twildmon {pad(lv)}, {imp.species(sp)}')
            water += ['\tend_water_wildmons', '']
            imp.counts['wild_water_maps'] += 1
    grass.append('\tdb -1 ; end')
    water.append('\tdb -1 ; end')
    write(out, 'data/wild/yellow_grass.asm', grass)
    write(out, 'data/wild/yellow_water.asm', water)
    imp.counts['wild_maps'] = nwild
    # fishing: one PC fish group per distinct Yellow super rod table
    tables = OrderedDict()
    fmaps = []
    for mc, slots in y.super_rod:
        if mc not in y.maps:
            continue
        key = tuple(slots)
        if key not in tables:
            tables[key] = f'FISHGROUP_YELLOW_{len(tables) + 1}'
        fmaps.append((mc, tables[key]))
    write(out, 'constants/yellow_fish_constants.asm',
          [GEN, '; FishGroup indexes for Yellow super rod tables (see data/wild/yellow_fish.asm)']
          + [f'\tconst {g}' for g in tables.values()])
    rows = [GEN, '; FishGroups rows: Old Rod Magikarp L5, Good Rod Yellow GoodRodMons (50/50),',
            '; Super Rod the per-map Yellow table (4 slots at 25%).']
    data = [GEN, '; FishGroups data (local labels of FishGroups)']
    for key, g in tables.items():
        nm = g.replace('FISHGROUP_', '').title().replace('_', '')
        rows.append(f'\tfishgroup 70 percent, (70 + 5) percent, .{nm}_Old, .{nm}_Good, .{nm}_Super')
        used = ', '.join(mc for mc, gg in fmaps if gg == g)
        data += ['', f'; {used}', f'.{nm}_Old:', '\tfishentry 100 percent,     MAGIKARP,    5', f'.{nm}_Good:']
        g1, g2 = y.good_rod
        data.append(f'\tfishentry  50 percent,     {imp.species(g1[0])}, {pad(g1[1], 4)}')
        data.append(f'\tfishentry 100 percent,     {imp.species(g2[0])}, {pad(g2[1], 4)}')
        data.append(f'.{nm}_Super:')
        for i, (sp, lv) in enumerate(key):
            data.append(f'\tfishentry {(i + 1) * 25:3} percent,     {imp.species(sp) + ",":10} {pad(lv, 3)}')
    write(out, 'data/wild/yellow_fish_groups.asm', rows)
    write(out, 'data/wild/yellow_fish.asm', data)
    fm = ['MACRO fishmon_map', '\tmap_id \\1', '\tdb \\2 ; fish group', 'ENDM', '', GEN, '', 'FishMonMaps:']
    fm += [f'\tfishmon_map {mc}, {g}' for mc, g in fmaps]
    fm.append('\tdb -1')
    write(out, 'data/wild/fishmon_maps.asm', fm)
    imp.counts['fish_maps'] = len(fmaps)
    imp.counts['fish_groups'] = len(tables)


def write_marts(imp, out):
    seen = OrderedDict()
    for mart, plabel, items in imp.marts:
        seen.setdefault(mart, (plabel, items))
    write(out, 'constants/yellow_mart_constants.asm',
          [GEN, '; Yellow marts (see data/items/yellow_marts.asm)'] + [f'\tconst {m}' for m in seen])
    ptr, data = [GEN], [GEN]
    for mart, (plabel, items) in seen.items():
        nm = plabel.replace('ClerkText', '').replace('Text', '') + 'Mart'
        ptr.append(f'\tdw {nm}')
        data += ['', f'{nm}:', f'\tdb {len(items)} ; # items']
        data += [f'\tdb {imp.item(it)}' for it in items]
        data.append('\tdb -1 ; end')
    write(out, 'data/items/yellow_mart_pointers.asm', ptr)
    write(out, 'data/items/yellow_marts.asm', data)
    imp.counts['marts'] = len(seen)


def estimate_size(path):
    """Rough uncompressed byte size of a generated map file."""
    n = 0
    for line in path.read_text(encoding='utf-8').splitlines():
        s = line.strip()
        m = re.match(r'(text|line|cont|para|next)\s+"(.*)"', s)
        if m:
            n += len(m.group(2)) + 1
        elif s.startswith(('object_event', 'itemball_event', 'tmhmball_event', 'keyitemball_event', 'pokemon_event')):
            n += 13
        elif s.startswith(('warp_event', 'bg_event')):
            n += 5
        elif s and not s.startswith(';') and not s.endswith(':'):
            n += 3
    return n


def write_report(imp, out):
    y = imp.y
    report = {
        'counts': dict(sorted(imp.counts.items())),
        'mapping_files': imp.mapping_status,
        'unmapped': {k: sorted(v) for k, v in imp.unmapped.items()},
        'charmap_issues': dict(imp.char_issues),
        'skipped_maps': y.skipped_maps,
        'blk_notes': imp.blk_notes,
        'event_collisions_with_pc': imp.event_collisions,
        'last_map_multi_source': {k: v for k, v in sorted(imp.multi_source.items())},
        'todo': {k: v for k, v in sorted(imp.todo.items())},
    }
    (out / 'report.json').write_text(json.dumps(report, indent=1, ensure_ascii=False) + '\n', encoding='utf-8')
    # human readable TODO list
    cats = Counter(c for v in imp.todo.values() for c, _, _ in v)
    lines = ['# Yellow import: hand-scripting work queue', '',
             'Generated by `utils/yellow/import.py`; do not edit by hand.', '',
             '| Category | Count | Meaning |', '|---|---|---|']
    meaning = {
        'npc_script': 'NPC whose Yellow text is `text_asm` code; emitted as jumptextfaceplayer of its first text',
        'trainer_script': 'trainer object whose text is code (gym leaders, rival, Giovanni, Rockets with dialogue); emitted as a script stub',
        'bg_script': 'sign/bg event whose text is code; emitted as a script stub',
        'hidden_event': 'Yellow hidden event other than item/PC/bookcase/trash; emitted as a script stub',
        'map_script': 'map has a Yellow state-machine script (story); nothing emitted',
        'cut_tree': 'Yellow cut-tree blocks; PC needs cuttree_event objects (tilesets gap)',
        'elevator': 'elevator map; destination set by a menu script',
        'spinner': 'spinner floor (Viridian Gym, Rocket Hideout); needs movement scripts',
        'water_warp': 'Seafoam current warps on water; need coord events',
        'missing_item': 'item ball whose item PC lacks (placeholder YELLOW_ITEM_*)',
        'coord_trigger': 'map script checks player coordinates (coord_event candidates)',
    }
    for c, n in sorted(cats.items()):
        lines.append(f'| `{c}` | {n} | {meaning.get(c, "")} |')
    lines += ['', '## By map', '']
    for mname in sorted(imp.todo):
        lines.append(f'### {mname}')
        for c, obj, desc in imp.todo[mname]:
            lines.append(f'- `{c}` **{obj}**: {desc}')
        lines.append('')
    (out / 'TODO.md').write_text('\n'.join(lines), encoding='utf-8')
    report['todo_categories'] = dict(cats)
    return report


def update_readme(imp, report):
    path = HERE / 'README.md'
    if not path.exists():
        return
    text = path.read_text(encoding='utf-8')
    begin, end = '<!-- BEGIN GENERATED -->', '<!-- END GENERATED -->'
    if begin not in text:
        return
    c = report['counts']
    lines = [begin, '', '### Counts (last run)', '', '| Item | Count |', '|---|---|']
    for k, v in sorted(c.items()):
        lines.append(f'| {k} | {v} |')
    lines += ['', '### TODO categories', '', '| Category | Count |', '|---|---|']
    for k, v in sorted(report['todo_categories'].items()):
        lines.append(f'| `{k}` | {v} |')
    lines += ['', '### Unmapped names (need entries in the mapping files)', '']
    for k, v in sorted(report['unmapped'].items()):
        lines.append(f'- **{k}** ({len(v)}): {", ".join(v)}')
    if report['charmap_issues']:
        lines.append(f'- **characters not in PC charmap**: {report["charmap_issues"]}')
    lines += ['', '### Work queue by map', '',
              'Per object/event: category, Yellow object const, and a one-line summary of',
              'what the Yellow routine does (events checked/set, items given, texts).', '']
    for mname in sorted(imp.todo):
        lines.append(f'- **{mname}**')
        for cat, obj, desc in imp.todo[mname]:
            lines.append(f'  - `{cat}` {obj}: {desc}')
    lines += ['', end]
    pre, rest = text.split(begin, 1)
    post = rest.split(end, 1)[1]
    path.write_text(pre + '\n'.join(lines) + post, encoding='utf-8')


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument('yellow', help='path to the pokeyellow source tree')
    ap.add_argument('--out', default=str(HERE / 'out'), help='output directory')
    ap.add_argument('--maps-dir', default=str(HERE), help='directory with the *_map.json files')
    ap.add_argument('--no-clean', dest='clean', action='store_false', help='do not delete --out first')
    ap.add_argument('--update-readme', action='store_true', help='rewrite the generated part of README.md')
    ap.add_argument('--apply', nargs='?', const=str(PC_ROOT), metavar='ROOT',
                    help='install the output into the live tree (default: this repo); see README "Live build"')
    ap.add_argument('--prune-pc-flags', action='store_true',
                    help='with --apply: turn PC event flags no .asm file references into const_skip')
    run(ap.parse_args())


if __name__ == '__main__':
    main()
