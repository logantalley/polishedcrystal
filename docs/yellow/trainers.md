# Yellow trainers on PC

Tools (re-runnable; read pokeyellow at `$POKEYELLOW`, default
`/home/user/pokeyellow`):

- `utils/yellow/make_maps.py` → `species_map.json`, `item_map.json`,
  `trainer_class_map.json`, `move_map.json`
- `utils/yellow/convert_parties.py` → `utils/yellow/out/` (staged)
- `tests/test_yellow_parties.py`

## Classes

| Yellow | PC | Why |
|---|---|---|
| JR_TRAINER_M / JR_TRAINER_F | **new** `JR_TRAINER_M` / `JR_TRAINER_F` ("Jr.Trainer") | Camper/Picnicker are other designs |
| CHANNELER | **new** `CHANNELER` | PC's Medium is an old woman with ghosts, a different design |
| GAMBLER | **new** `GAMBLER` | PC has none |
| RIVAL1 / RIVAL2 / RIVAL3 | **new** `BLUE_RIVAL1` / `BLUE_RIVAL2` ("Rival"), `BLUE_CHAMPION` ("Champion") | PC's RIVAL0-2 are Silver; PC's BLUE is the Viridian leader. Name `<RIVAL>`, Yellow's rival1/2/3 pics |
| CUE_BALL | `ROUGHNECK` | same class (HGSS renamed Cue Ball) |
| ROCKER | `GUITARISTM` | Gen 2's replacement for Rocker |
| SWIMMER | `SWIMMERM` | |
| PSYCHIC_TR / BLACKBELT / COOLTRAINER_M/F | `PSYCHIC_T` / `BLACKBELT_T` / `COOLTRAINERM/F` | |
| ROCKET | `GRUNTM`; parties 42-45 → `JESSIE_JAMES` | PC already has Jessie & James (its pic is Yellow's) |
| LANCE | `CHAMPION` (PC's Lance class) | |
| UNUSED_JUGGLER / CHIEF | `JUGGLER` / `OFFICERM` | no parties |
| everything else | same name | |

New classes come after `FIREBREATHER_ASHES` (IDs `$96`-`$9c`;
`NUM_TRAINER_CLASSES` is now `$9c`, plus 6 pic-only classes). Pics are Yellow's 56x56 PNGs unchanged
(`gfx/trainers/{jr_trainer_m,jr_trainer_f,channeler,gambler,blue_rival1,blue_rival2,blue_champion}.png`);
palettes are in PC's two-colour format: Blue's three (`blue_rival1`, `blue_rival2`,
`blue_champion`), Channeler's and Gambler's are pokered-gbc's `PAL_GARY1-3`,
`PAL_CHANNELER` and `PAL_GAMBLER` (Yellow's rival pics are the exact pics pokered-gbc
uses with those palettes); Jr. Trainer ♂/♀ stay hand-picked (pokered-gbc's green ones
were drawn for its Gen 2-style pics and tint Yellow's skin shading green). Base reward = Yellow's
`pic_pointers_money` / 400 (matches PC's scale: Jr. Trainer 2000 → 5 like
Camper, Champion 9900 → 25). Encounter music: Jr.Trainer♂ youngster, ♀ lass,
Channeler sage, Gambler hiker, rivals rival.

Yellow roles for existing classes (live): `KOGA` class name "Leader" with Kanto
gym leader music; `LORELEI`, `AGATHA`, `CHAMPION` (Lance) "Elite Four" with
Elite Four music; `BLUE_RIVAL2`/`BLUE_CHAMPION` are boss trainers (gym victory
music) and `BLUE_CHAMPION` plays champion battle music. The encounter music
table now has an entry for every class (it stopped at `ARIANA`, so later
classes read past it).

## Parties (`utils/yellow/out/`, staged)

- `parties.asm`: drop-in replacement for `data/trainers/parties.asm`. Classes
  Yellow uses (46) get Yellow's parties; other classes keep PC's.
- `trainer_constants.asm`: drop-in replacement for
  `constants/trainer_constants.asm`; `trainer_ids.asm` is the changed part.
  `removed_trainer_ids.txt` lists PC trainer IDs that disappear (Johto/PC
  Kanto trainers of those classes): maps still using them must go first.
- `trainer_index.json`: `"<YELLOW_CLASS>,<party index>"` →
  `pc_class`, `pc_id` (const, or a number for leaders/E4/Oak), `pc_index`,
  `name`, `name_source` (`pc` = reused from PC's trainer on the same map and
  class, `generated`, `boss`), `location`, `unused`, `maps` (Yellow maps whose
  objects use it), `tr_moves`.

Species and levels are Yellow's. Parties with a Yellow special moveset
(`special_moves.asm`) and boss parties get `tr_moves`: Yellow's Gen 1
trainer moveset (level-1 moves + learnset up to the level), Yellow's special
moves on top, mapped through `move_map.json` and de-duplicated. Other
trainers use PC's default level-up moves. Bosses hold items: the ace (highest
level) an Oran Berry under level 20, else a Sitrus Berry; Elite Four, Champion
Blue and Giovanni's gym team hold type items with Leftovers on the ace.

Rival IDs keep Yellow's order so scripts can still use `base + wRivalStarter`
(`RIVAL_STARTER_JOLTEON` 1, `FLAREON` 2, `VAPOREON` 3):

| Battle | Yellow `wTrainerNo` | PC class, ID |
|---|---|---|
| Oak's Lab / Route 22 / Cerulean | 1 / 2 / 3 | `BLUE_RIVAL1`, `RIVAL1_OAKS_LAB` / `RIVAL1_ROUTE_22` / `RIVAL1_CERULEAN` |
| S.S. Anne | 1 | `BLUE_RIVAL2`, `RIVAL2_SS_ANNE` |
| Pokémon Tower | 1 + starter | `RIVAL2_TOWER_{JOLTEON,FLAREON,VAPOREON}` (2-4) |
| Silph Co. 7F | 4 + starter | `RIVAL2_SILPH_*` (5-7) |
| Route 22 (late) | 7 + starter | `RIVAL2_ROUTE22_*` (8-10) |
| Champion | 0 + starter | `BLUE_CHAMPION`, `CHAMPION_*` (1-3) |

Giovanni: `GIOVANNI_HIDEOUT`, `GIOVANNI_SILPH`, `GIOVANNI_GYM`. Jessie &
James: `JESSIE_JAMES_MT_MOON`, `_HIDEOUT`, `_TOWER`, `_SILPH`.

Checked by assembling a scratch copy with both staged files swapped in (plus
`DEF <removed id> EQU 1` shims for Johto maps): it builds.

## Items PC lacks

`item_map.json` kind `missing`: Secret Key, Bike Voucher, Gold Teeth, Oak's
Parcel, Poké Flute. Mapped to near equivalents: Town Map → `MAP_CARD`
(special), Silph Scope → `SILPHSCOPE2` (rename), Exp. All → `EXP_SHARE` (held).
Badges map to `ENGINE_*BADGE` flags; coins and elevator floors are not items.
TMs: same move where PC has the TM, else the closest unused PC TM (notes in the
JSON).
