# Yellow importer (`utils/yellow/import.py`)

Reads the pokeyellow source tree and writes Polished Crystal-format maps,
events, text, wild data and the Kanto landmark/spawn/fly tables. The output is
**staged** in `utils/yellow/out/` (committed so later waves can diff it) and is
not wired into the build yet.

```sh
python3 utils/yellow/import.py /home/user/pokeyellow --out utils/yellow/out [--update-readme]
python3 utils/yellow/check_asm.py            # assemble every generated file in isolation
python3 -m pytest -q tests/test_yellow_import.py
```

The importer is deterministic and re-runnable. It only deletes what it writes
(`out/maps`, `out/constants`, `out/data`, `out/report.json`, `out/TODO.md`);
`out/` also holds the trainers agent's files (`trainer_index.json`,
`parties.asm`, ...), which it reads. `--update-readme` rewrites the generated
section at the end of this file.

## Files

| File | Role |
|---|---|
| `import.py` | the pipeline: groups, warps, events, text, fragments, report |
| `yellow_source.py` | regex parsers for pokeyellow (map consts, headers, objects, scripts, text, hidden events, toggles, wild, town map, fly warps) |
| `text_convert.py` | Yellow text commands -> PC `text`/`line`/`para`/... with charmap conversion and recasing |
| `check_asm.py` | rgbasm syntax/macro check of all generated files against PC's macros + generated constants (also checks scripts.asm section sizes) |
| `../../tests/test_yellow_import.py` | counts, warp integrity, .ablk sizes, charmap, assembly |

## Inputs (mapping files)

| File | Owner | Used for | If missing |
|---|---|---|---|
| `tileset_map.json` | tilesets | `map` tileset | `TILESET_GEN1_<YELLOW>` |
| `tileset_info.json` | tilesets | roof colours per group (comment), cut-tree block ids | no roof notes / no cut-tree TODOs |
| `tileset_patches.py` | tilesets | `pc_blocks()` per-map block patches for `.ablk` (edge warps, elevation walls) | raw `.blk` copied |
| `sprite_map.json` | **importer** | Yellow `SPRITE_*` -> PC sprite (+ palette, note) | `SPRITE_RED` |
| `music_map.json` | **importer** | Yellow `MUSIC_*` -> PC music, per-map overrides, `todo` for tracks PC lacks | `MUSIC_NONE` |
| `trainer_class_map.json` | trainers | class fallback | `YELLOW_CLASS_<X>, n` |
| `out/trainer_index.json` | trainers | `"CLASS,n"` -> `pc_class`, `pc_id` for `generictrainer` | class map + number |
| `species_map.json` | trainers | wild, static, Pokémon NPC species | identity (+ MR_MIME/FARFETCHD fixes) |
| `item_map.json` | trainers | item balls, hidden items, marts; `kind` picks itemball/keyitemball/tmhmball | identity + small fallback |

Placeholders: Yellow key items PC lacks (`kind: missing`) are emitted as
`YELLOW_ITEM_<X>` in a `keyitemball_event` with a TODO: **Secret Key**
(PokemonMansionB1F) and **Gold Teeth** (SafariZoneWest). Bike Voucher, Oak's
Parcel and Poké Flute are also missing in PC but are only given by scripts
(they appear in the work queue as script summaries, not as objects).

## Outputs (`out/`)

| Output | Replaces / merges into (wave 2) |
|---|---|
| `constants/map_constants.asm` | the `newgroup`/`map_const` list (keep PC's macro header) |
| `data/maps/maps.asm` | `MapGroupPointers` + `MapGroupN` tables (keep the `map` macro) |
| `data/maps/attributes.asm` | `map_attributes`/`connection` list (keep macros) |
| `data/maps/blocks.asm`, `maps/*.ablk` | block data (186 .ablk; shared where data is identical after patches) |
| `data/maps/scripts.asm`, `maps/*.asm` | map scripts; sections split to fit a bank (checked) |
| `data/maps/roofs.asm` | `MapGroupRoofs` (all -1, Yellow roof named per group: TODO) |
| `constants/event_flags.asm` | Yellow `EVENT_*` (names kept) + generated flags |
| `data/events/init_events.asm` | `setevent` for toggleable objects that start hidden |
| `constants/landmark_constants.asm`, `data/maps/landmarks.asm` | Kanto landmarks from Yellow's town map |
| `constants/spawn_constants.asm`, `data/maps/spawn_points.asm`, `data/maps/flypoints.asm` | Kanto spawns/fly points from Yellow fly warps |
| `data/wild/yellow_grass.asm`, `yellow_water.asm` | `kanto_grass.asm`/`kanto_water.asm` |
| `data/wild/yellow_fish.asm` | new `FISHGROUP_YELLOW_*` consts, `FishGroups` rows, `FishMonMaps` |
| `data/items/yellow_marts.asm` | `MART_*` consts + `Marts` rows + mart lists |
| `report.json`, `TODO.md` | counts, unmapped names, work queue |

## Conversion rules

- **Maps:** the 223 Yellow maps with a header. Skipped: 21 `UNUSED_MAP_*`
  and the 4 `*_COPY` ids (`CERULEAN_TRASHED_HOUSE_COPY`,
  `UNDERGROUND_PATH_ROUTE_6_COPY`, `UNDERGROUND_PATH_ROUTE_7_COPY`,
  `CINNABAR_MART_COPY`): no warp leads to them and they reuse other maps'
  headers. `UndergroundPathRoute7Copy`'s header file reuses
  `UNDERGROUND_PATH_ROUTE_7`; `map_header_pointers.asm` decides ownership.
  Maps sharing a `.blk` share a `_BlockData` section unless patches differ.
  `UndergroundPathNorthSouth.blk` is 4x23 for a 4x24 map: padded with the
  border block.
- **Groups (30):** one per town/city with its interiors (Yellow town-map indoor
  groups), Indigo Plateau + League, three route groups, one per dungeon,
  and Link (Trade Center, Colosseum: these clash with PC's own link maps).
- **Environment:** OVERWORLD/PLATEAU -> TOWN (city ids) or ROUTE; CAVERN and
  FOREST -> CAVE; GATE/FOREST_GATE/UNDERGROUND -> GATE (2F/rest houses
  INDOOR); SHIP_PORT -> ISOLATED; Yellow escape-rope tilesets (CEMETERY,
  FACILITY, INTERIOR) -> DUNGEON; rest INDOOR. Palette AUTO outdoors, NITE in
  caves/forest, DAY indoors. Phone flag 1 in caves/dungeons.
- **Connections:** offsets copied unchanged. Both macros take the target's
  offset in blocks relative to the current map; they differ only in the
  `_tgt < 2` (Yellow) vs `_tgt < 0` (PC) clamp, which only changes how many
  off-map blocks get copied, not the alignment.
- **Warps:** 1-based indices kept. `LAST_MAP` (Yellow's "last outdoor map")
  is resolved statically: a source map qualifies if its warp *n* leads back
  here; ties go to outdoor maps, then to the warp on the same row (gates).
  243 resolved; 1 unreachable (SilphCo11F warp 3, "inaccessible" in Yellow)
  becomes PC's `-1`. The Silph Co. elevator's two script-set warps point at
  the elevator itself (TODO `elevator`).
- **Signs/NPC text:** plain text becomes `BGEVENT_JUMPTEXT` /
  `jumptextfaceplayer` (`jumptext` for things). Yellow's bank-hopping
  pattern (`text_asm; farcall FooPrintText` where the helper only prints one
  text) is unwrapped to plain text. Code becomes a TODO (see below).
- **Trainers:** `TalkToTrainer` headers become `OBJECTTYPE_GENERICTRAINER`
  with Yellow's sight range and flag (`EVENT_BEAT_<MAP>_TRAINER_<n>`), and
  `generictrainer <pc_class>, <pc_id>` from `trainer_index.json`; the after
  text follows inline, then `.SeenText`/`.BeatenText` (Yellow's `prompt`
  ending becomes `done`). Trainers with code (gym leaders, rival, Giovanni,
  Rockets with dialogue) are `OBJECTTYPE_SCRIPT` stubs with a
  `; trainer CLASS, ID` comment.
- **Items:** item balls -> `itemball_event` / `keyitemball_event` /
  `tmhmball_event` by `item_map.json` kind, flag
  `EVENT_<MAP>_<ITEM>[_n]`. Hidden items -> `BGEVENT_ITEM + ITEM`, flag
  `EVENT_<MAP>_HIDDEN_<ITEM>[_n]`. Pokécenter/Red's PCs -> `jumpstd
  pcscript`; bookcases/magazines/trash -> the PC std scripts.
- **Toggleable objects:** every Yellow toggleable object gets
  `EVENT_TOGGLE_<Yellow TOGGLE name>` as its object flag (set = hidden). The
  36 that start hidden are listed in `data/events/init_events.asm`. Item
  balls use their item flag instead.
- **Static Pokémon** (Voltorb/Electrode, birds, Mewtwo): a generated
  `loadwildmon`/`startbattle`/`disappear` script. Pokémon NPCs (Yellow
  SPRITE_MONSTER/BIRD/FAIRY/...) -> `pokemon_event` with species from the
  object name (e.g. `_SPEAROW`) or a sprite default.
- **Marts / nurses / boulders:** `pokemart` objects with `MART_<NAME>`,
  `pc_nurse_event`, `strengthboulder_event`.
- **Text:** `#`, `<PLAYER>`, `<RIVAL>` kept; `<PKMN>` -> `<PK><MN>`;
  `<PC>`/`<TM>`/`<TRAINER>`/`<ROCKET>`/`<……>`/`<to>`/`<COLON>`/`<DOT>`
  expanded; curly single quotes -> `'`. ALL-CAPS words are recased to PC
  style (`#MON` -> `#mon`, `PALLET TOWN` -> `Pallet Town`, `MT.MOON` ->
  `Mt.Moon`) except PC/TM/HM/HP/PP/OK/... `text_ram wPlayerName/wRivalName`
  -> `<PLAYER>`/`<RIVAL>`; other `text_ram`/`text_decimal`/`text_bcd` keep a
  mapped RAM label with a TODO; `sound_*` commands are dropped (noted);
  `text_dots n` -> `…`×n. All strings are verified against PC's charmap.
  Every `text_far` target used by a map's script file is also emitted
  (unreferenced for now) so wave 3 has the strings in place.
- **Wild:** Yellow's 10 grass slots collapse to PC's 7 (each PC slot takes
  the Yellow slot covering the midpoint of its cumulative probability), 10
  water slots to 3 the same way; morn = day = nite; rate = Yellow/256 as a
  percent. Fishing: Old Rod Magikarp L5, Good Rod Goldeen/Poliwag L10,
  Super Rod per map (4 × 25%), one `FISHGROUP_YELLOW_n` per distinct table.
- **Landmarks:** one per Yellow town-map name (53). x/y reuse PC's
  coordinates where the landmark exists in PC, else a linear fit from
  Yellow's 16×16 grid (TODO: redo with the Yellow town map graphics).
- **Spawns/fly:** Yellow's 13 fly warps (11 towns, Route 4 = Mt. Moon,
  Route 10 = Rock Tunnel) + SPAWN_HOME at Red's room. Fly maps get a
  `MAPCALLBACK_NEWMAP` setting `ENGINE_FLYPOINT_*`.

## Notes for wave 2

- Event flags that also exist in PC (keep one): EVENT_BEAT_BLAINE/BROCK/
  ERIKA/MISTY/SABRINA, EVENT_GOT_BICYCLE, EVENT_GOT_ITEMFINDER,
  EVENT_GOT_OLD_AMBER.
- Trade Center/Colosseum: Yellow versions clash with PC's link maps; keep
  PC's and drop the Link group, or replace.
- PC's link receptionist lives on Pokecenter 2F; Yellow's are TODO stubs.
- `SPRITE_GAMBLER_ASLEEP` (Viridian's lying old man) has no PC sprite.

<!-- BEGIN GENERATED -->

### Counts (last run)

| Item | Count |
|---|---|
| ablk_files | 186 |
| ablk_patched_maps | 145 |
| boulders | 25 |
| connections | 78 |
| event_flags_generated | 287 |
| event_flags_initially_set | 36 |
| event_flags_total | 809 |
| event_flags_yellow | 522 |
| fish_groups | 24 |
| fish_maps | 31 |
| generic_trainers | 254 |
| hidden_coins | 12 |
| hidden_items | 54 |
| hidden_pcs | 17 |
| item_balls | 108 |
| landmarks | 53 |
| map_groups | 30 |
| maps | 223 |
| mart_clerks | 13 |
| marts | 13 |
| mon_npcs | 45 |
| npc_text | 257 |
| nurses | 12 |
| script_only_texts | 709 |
| signs | 163 |
| spawn_points | 14 |
| static_mons | 12 |
| text_issues | 51 |
| texts | 1320 |
| todo_bg_script | 37 |
| todo_coord_trigger | 41 |
| todo_cut_tree | 38 |
| todo_elevator | 3 |
| todo_hidden_event | 132 |
| todo_map_script | 59 |
| todo_missing_item | 2 |
| todo_npc_script | 185 |
| todo_spinner | 3 |
| todo_trainer_script | 75 |
| todo_water_warp | 2 |
| toggle_flags | 125 |
| trainers | 329 |
| warps | 810 |
| warps_last_map_backup | 1 |
| warps_last_map_resolved | 243 |
| warps_script_set | 2 |
| wild_grass_maps | 55 |
| wild_maps | 57 |
| wild_water_maps | 8 |

### TODO categories

| Category | Count |
|---|---|
| `bg_script` | 37 |
| `coord_trigger` | 41 |
| `cut_tree` | 38 |
| `elevator` | 3 |
| `hidden_event` | 132 |
| `map_script` | 59 |
| `missing_item` | 2 |
| `npc_script` | 185 |
| `spinner` | 3 |
| `trainer_script` | 75 |
| `water_warp` | 2 |

### Unmapped names (need entries in the mapping files)

- **items_missing_in_pc** (2): GOLD_TEETH, SECRET_KEY

### Work queue by map

Per object/event: category, Yellow object const, and a one-line summary of
what the Yellow routine does (events checked/set, items given, texts).

- **AgathasRoom**
  - `map_script` 4 script states: DEFAULT, AGATHA_END_BATTLE, PLAYER_IS_MOVING, NOOP
  - `coord_trigger` 4 coords: (4,10) (5,10) (4,11) (5,11)
- **BikeShop**
  - `npc_script` BIKESHOP_CLERK: BikeShopClerkText: checks EVENT_GOT_BICYCLE; text BikeShopClerkHowDoYouLikeYourBicycleText; jp .Done; checks bag for ?; text BikeShopClerkOhThatsAVoucherText; gives BICYCLE, 1; farcall RemoveItemByID; sets EVENT_GOT_BICYCLE; text BikeShop…
  - `npc_script` BIKESHOP_YOUNGSTER: BikeShopYoungsterText: checks EVENT_GOT_BICYCLE; text .CoolBikeText; text .TheseBikesAreExpensiveText; text _BikeShopYoungsterTheseBikesAreExpensiveText; text _BikeShopYoungsterCoolBikeText
  - `hidden_event` hidden (1,0): PrintNewBikeText ANY_FACING
  - `hidden_event` hidden (2,1): PrintNewBikeText ANY_FACING
  - `hidden_event` hidden (1,2): PrintNewBikeText ANY_FACING
  - `hidden_event` hidden (3,2): PrintNewBikeText ANY_FACING
  - `hidden_event` hidden (0,4): PrintNewBikeText ANY_FACING
  - `hidden_event` hidden (1,5): PrintNewBikeText ANY_FACING
- **BillsHouse**
  - `npc_script` BILLSHOUSE_BILL_POKEMON: BillsHouseBillPokemonText: farcall BillsHousePrintBillPokemonText; text .ImNotAPokemonText; yes/no; text .UseSeparationSystemText; text .NoYouGottaHelpText; text _BillsHouseBillImNotAPokemonText; text _BillsHouseBillUseSeparationSystemText; text …
  - `npc_script` BILLSHOUSE_BILL1: BillsHouseBillSSTicketText: farcall BillsHousePrintBillSSTicketText; checks EVENT_GOT_SS_TICKET; text .ThankYouText; gives S_S_TICKET, 1; text .SSTicketReceivedText; sets EVENT_GOT_SS_TICKET; showobject TOGGLE_CERULEAN_GUARD_1; hideobject TOGGLE_C…
  - `hidden_event` hidden (1,4): BillsHousePC SPRITE_FACING_UP
  - `map_script` 10 script states: SCRIPT0, SCRIPT1, SCRIPT2, SCRIPT3, SCRIPT4, SCRIPT5, SCRIPT6, SCRIPT7, SCRIPT8, SCRIPT9
- **BluesHouse**
  - `npc_script` BLUESHOUSE_DAISY1: BluesHouseDaisySittingText: checks EVENT_GOT_TOWN_MAP; checks EVENT_GOT_POKEDEX; text BluesHouseDaisyRivalAtLabText; text BluesHouseDaisyOfferMapText; gives TOWN_MAP, 1; hideobject TOGGLE_TOWN_MAP; text GotMapText; sets EVENT_GOT_TOWN_MAP; text Bl…
  - `map_script` 2 script states: DEFAULT, NOOP
- **BrunosRoom**
  - `cut_tree` 1 block(s): candidate cut-tree blocks (Yellow CutTreeBlockSwaps ids; most are scenery) at block coords (3,3); PC needs cuttree_event objects + cut block variants
  - `map_script` 4 script states: DEFAULT, BRUNO_END_BATTLE, PLAYER_IS_MOVING, NOOP
  - `coord_trigger` 4 coords: (4,10) (5,10) (4,11) (5,11)
- **CeladonCity**
  - `npc_script` CELADONCITY_GRAMPS3: CeladonCityGramps3Text: checks EVENT_GOT_TM41; text .Text; gives TM_SOFTBOILED, 1; text .TM41NoRoomText; text .ReceivedTM41Text; sets EVENT_GOT_TM41; text .TM41ExplanationText; text _CeladonCityGramps3Text; text _CeladonCityGramps3ReceivedTM41…
  - `npc_script` CELADONCITY_POLIWRATH: CeladonCityPoliwrathText: text _CeladonCityPoliwrathText; call PlayCry
  - `cut_tree` 2 block(s): candidate cut-tree blocks (Yellow CutTreeBlockSwaps ids; most are scenery) at block coords (23,10) (17,16); PC needs cuttree_event objects + cut block variants
- **CeladonDiner**
  - `npc_script` CELADONDINER_GYM_GUIDE: CeladonDinerGymGuideText: callfar CeladonDinerPrintGymGuideText; checks EVENT_GOT_COIN_CASE; text .ImFlatOutBustedText; gives COIN_CASE, 1; sets EVENT_GOT_COIN_CASE; text .ReceivedCoinCaseText; text .CoinCaseNoRoomText; text .WinItBackText; text…
- **CeladonGym**
  - `trainer_script` CELADONGYM_ERIKA: OPP_ERIKA #1 (ERIKA, 1); CeladonGymErikaText: checks EVENT_BEAT_ERIKA; checks EVENT_GOT_TM21; call CeladonGymReceiveTM21; call DisableWaitingAfterTextDisplay; text .PostBattleAdviceText; text .PreBattleText; text .ReceivedRainbowBadgeText; call SaveEndBattleTextPoi…
  - `hidden_event` hidden (3,15): GymStatues SPRITE_FACING_UP
  - `hidden_event` hidden (6,15): GymStatues SPRITE_FACING_UP
  - `cut_tree` 19 block(s): candidate cut-tree blocks (Yellow CutTreeBlockSwaps ids; most are scenery) at block coords (0,1) (0,2) (1,2) (2,2) (3,2) (4,2) (0,3) (2,3) (4,3) (0,4) (1,4) (3,4) (4,4) (0,5) (0,6) (1,6) (3,6) (4,6) (1,7); PC needs cuttree_event objects + cut block variants
  - `map_script` 1 script states: ERIKA_POST_BATTLE
- **CeladonHotel**
  - `hidden_event` hidden (0,4): PrintBenchGuyText SPRITE_FACING_LEFT
- **CeladonMansion1F**
  - `npc_script` CELADONMANSION1F_MEOWTH: CeladonMansion1FMeowthText: text _CeladonMansion1FMeowthText; call PlayCry
  - `npc_script` CELADONMANSION1F_GRANNY: CeladonMansion1FGrannyText: farcall CeladonMansion1FPrintGrannyText; callfar PlayPikachuSoundClip; callfar IsStarterPikachuAliveInOurParty; call GetPikachuHappinessText
  - `npc_script` CELADONMANSION1F_CLEFAIRY: CeladonMansion1FClefairyText: text _CeladonMansion1FClefairyText; call PlayCry
  - `npc_script` CELADONMANSION1F_NIDORANF: CeladonMansion1FNidoranFText: text _CeladonMansion1FNidoranFText; call PlayCry
- **CeladonMansion3F**
  - `npc_script` CELADONMANSION3F_PROGRAMMER: CeladonMansion3FProgrammerText: call CeladonMansion3_PokedexCount
  - `npc_script` CELADONMANSION3F_GRAPHIC_ARTIST: CeladonMansion3FGraphicArtistText: call CeladonMansion3_PokedexCount; text .Text1; text .Text2; yes/no; call SaveScreenTilesToBuffer2; callfar PrintDiploma; call GBPalWhiteOutWithDelay3; call ReloadTilesetTilePatterns; call RestoreScreenTilesAndReloadTil…
  - `npc_script` CELADONMANSION3F_WRITER: CeladonMansion3FWriterText: call CeladonMansion3_PokedexCount; text .Text2; text .Text1; text _CeladonMansion3FWriterText; text _CeladonMansion3FWriterText2
  - `npc_script` CELADONMANSION3F_GAME_DESIGNER: CeladonMansion3FGameDesignerText: call CeladonMansion3_PokedexCount; text .Text; text .CompletedDexText; text _CeladonMansion3FGameDesignerText; text _CeladonMansion3FGameDesignerCompletedDexText; callfar DisplayDiploma; text _CeladonMansion3FGameDesign…
- **CeladonMansionRoofHouse**
  - `npc_script` CELADONMANSION_ROOF_HOUSE_EEVEE_POKEBALL: CeladonMansionRoofHouseEeveePokeballText: gives mon EEVEE, 25; hideobject TOGGLE_CELADON_MANSION_EEVEE_GIFT
  - `hidden_event` hidden (3,0): PrintBlackboardLinkCableText LinkCableHelp
  - `hidden_event` hidden (4,0): PrintBlackboardLinkCableText LinkCableHelp
  - `hidden_event` hidden (3,4): PrintNotebookText TMNotebook
- **CeladonMart3F**
  - `npc_script` CELADONMART3F_CLERK: CeladonMart3FClerkText: callfar CeladonMart3FPrintClerkText; checks EVENT_GOT_TM18; text .TM18PreReceiveText; gives TM_COUNTER, 1; sets EVENT_GOT_TM18; text .ReceivedTM18Text; text .TM18NoRoomText; text .TM18ExplanationText; text _CeladonMart3…
- **CeladonMartElevator**
  - `bg_script` bg TEXT_CELADONMARTELEVATOR (3,0): CeladonMartElevatorText: call CeladonMartElevatorCopyWarpMapsScript; predef DisplayElevatorFloorMenu
  - `elevator` elevator: Yellow elevator menu script sets the warp destination; port to PC elevator (elevfloor tables)
- **CeladonMartRoof**
  - `npc_script` CELADONMARTROOF_LITTLE_GIRL: CeladonMartRoofLittleGirlText: call CeladonMartRoofScript_GetDrinksInBag; text .GiveHerADrinkText; yes/no; call CeladonMartRoofScript_GiveDrinkToGirl; text .ImThirstyText; text _CeladonMartRoofLittleGirlImThirstyText; text _CeladonMartRoofLittleGirlG…
- **CeladonPokecenter**
  - `npc_script` CELADONPOKECENTER_LINK_RECEPTIONIST: CeladonPokecenterLinkReceptionistText: cable club receptionist (PC: link is on Pokecenter 2F)
  - `npc_script` CELADONPOKECENTER_CHANSEY: CeladonPokecenterChanseyText: callfar PokecenterChanseyText
  - `hidden_event` hidden (0,4): PrintBenchGuyText SPRITE_FACING_LEFT
- **CeruleanBadgeHouse**
  - `npc_script` CERULEANBADGEHOUSE_MIDDLE_AGED_MAN: CeruleanBadgeHouseMiddleAgedManText: text .Text; text .WhichBadgeText; call LoadItemList; call DisplayListMenuID; text .VisitAnyTimeText; text _CeruleanBadgeHouseMiddleAgedManText; text _CeruleanBadgeHouseMiddleAgedManWhichBadgeText; text _CeruleanBadgeHou…
- **CeruleanCity**
  - `npc_script` CERULEANCITY_RIVAL: CeruleanCityRivalText: checks EVENT_BEAT_CERULEAN_RIVAL; text CeruleanCityRivalIWentToBillsText; text .PreBattleText; text _CeruleanCityRivalPreBattleText
  - `trainer_script` CERULEANCITY_ROCKET: OPP_ROCKET #5 (GRUNTM, GRUNTM_RICK); CeruleanCityRocketText: checks EVENT_BEAT_CERULEAN_ROCKET_THIEF; text .Text; text .IGiveUpText; call SaveEndBattleTextPointers; call EngageMapTrainer; call InitBattleEnemyParameters; text .IllReturnTheTMText; gives TM_DIG, 1; text .TM28NoRoomT…
  - `npc_script` CERULEANCITY_COOLTRAINER_F1: CeruleanCityCooltrainerF1Text: text .ElectrodeUseSonicboomText; text .ElectrodePunchText; text .ElectrodeWithdrawText; text _CeruleanCityCooltrainerF1ElectrodeUseSonicboomText; text _CeruleanCityCooltrainerF1ElectrodePunchText; text _CeruleanCityCool…
  - `npc_script` CERULEANCITY_ELECTRODE: CeruleanCityElectrodeText: text .TookASnoozeText; text .IsLoafingAroundText; text .TurnedAwayText; text .IgnoredOrdersText; text _CeruleanCityElectrodeTookASnoozeText; text _CeruleanCityElectrodeIsLoafingAroundText; text _CeruleanCityElectrodeTur…
  - `cut_tree` 1 block(s): candidate cut-tree blocks (Yellow CutTreeBlockSwaps ids; most are scenery) at block coords (9,14); PC needs cuttree_event objects + cut block variants
  - `map_script` 5 script states: DEFAULT, RIVAL_BATTLE, RIVAL_DEFEATED, RIVAL_CLEANUP, ROCKET_DEFEATED
  - `coord_trigger` 4 coords: (30,7) (30,9) (20,6) (21,6)
- **CeruleanGym**
  - `trainer_script` CERULEANGYM_MISTY: OPP_MISTY #1 (MISTY, 1); CeruleanGymMistyText: checks EVENT_BEAT_MISTY; checks EVENT_GOT_TM11; call CeruleanGymReceiveTM11; call DisableWaitingAfterTextDisplay; text .TM11ExplanationText; text .PreBattleText; text CeruleanGymMistyReceivedCascadeBadgeText; call SaveE…
  - `npc_script` CERULEANGYM_GYM_GUIDE: CeruleanGymGymGuideText: checks EVENT_BEAT_MISTY; text .ChampInMakingText; text .BeatMistyText; text _CeruleanGymGymGuideChampInMakingText; text _CeruleanGymGymGuideBeatMistyText
  - `hidden_event` hidden (3,11): GymStatues SPRITE_FACING_UP
  - `hidden_event` hidden (6,11): GymStatues SPRITE_FACING_UP
  - `map_script` 1 script states: MISTY_POST_BATTLE
- **CeruleanMelaniesHouse**
  - `npc_script` CERULEANMELANIESHOUSE_MELANIE: CeruleanMelaniesHouseMelanieText: checks EVENT_GOT_BULBASAUR_IN_CERULEAN; yes/no; call GetMonName; gives mon BULBASAUR, 10; call WaitForTextScrollButtonPress; hideobject TOGGLE_CERULEAN_BULBASAUR; sets EVENT_GOT_BULBASAUR_IN_CERULEAN
  - `npc_script` CERULEANMELANIESHOUSE_BULBASAUR: CeruleanMelaniesHouseBulbasaurText: text _CeruleanMelaniesHouseBulbasaurText; call PlayCry
  - `npc_script` CERULEANMELANIESHOUSE_ODDISH: CeruleanMelaniesHouseOddishText: text _CeruleanMelaniesHouseOddishText; call PlayCry
  - `npc_script` CERULEANMELANIESHOUSE_SANDSHREW: CeruleanMelaniesHouseSandshrewText: text _CeruleanMelaniesHouseSandshrewText; call PlayCry
- **CeruleanPokecenter**
  - `npc_script` CERULEANPOKECENTER_LINK_RECEPTIONIST: CeruleanPokecenterLinkReceptionistText: cable club receptionist (PC: link is on Pokecenter 2F)
  - `npc_script` CERULEANPOKECENTER_CHANSEY: CeruleanPokecenterChanseyText: callfar PokecenterChanseyText
  - `hidden_event` hidden (0,4): PrintBenchGuyText SPRITE_FACING_LEFT
- **CeruleanTrashedHouse**
  - `npc_script` CERULEANTRASHEDHOUSE_FISHING_GURU: CeruleanTrashedHouseFishingGuruText: predef GetQuantityOfItemInBag; text .WhatsLostIsLostText; text .TheyStoleATMText; text _CeruleanTrashedHouseFishingGuruTheyStoleATMText; text _CeruleanTrashedHouseFishingGuruWhatsLostIsLostText
- **ChampionsRoom**
  - `npc_script` CHAMPIONSROOM_RIVAL: ChampionsRoomRivalText: checks EVENT_BEAT_CHAMPION_RIVAL; text .IntroText; text ChampionsRoomRivalAfterBattleText; text _ChampionsRoomRivalIntroText
  - `cut_tree` 2 block(s): candidate cut-tree blocks (Yellow CutTreeBlockSwaps ids; most are scenery) at block coords (2,0) (2,3); PC needs cuttree_event objects + cut block variants
  - `map_script` 11 script states: DEFAULT, PLAYER_ENTERS, RIVAL_READY_TO_BATTLE, RIVAL_DEFEATED, OAK_ARRIVES, OAK_CONGRATULATES_PLAYER, OAK_DISAPPOINTED_WITH_RIVAL, OAK_COME_WITH_ME, OAK_EXITS, PLAYER_FOLLOWS_OAK, CLEANUP_SCRIPT
- **CinnabarGym**
  - `trainer_script` CINNABARGYM_BLAINE: OPP_BLAINE #1 (BLAINE, 1); CinnabarGymBlaineText: checks EVENT_BEAT_BLAINE; checks EVENT_GOT_TM38; call CinnabarGymReceiveTM38; call DisableWaitingAfterTextDisplay; text .PostBattleAdviceText; text .PreBattleText; text .ReceivedVolcanoBadgeText; call SaveEndBattleTextP…
  - `trainer_script` CINNABARGYM_SUPER_NERD1: OPP_SUPER_NERD #9 (SUPER_NERD, ORSON); CinnabarGymSuperNerd1: call CinnabarGymSetTrainerHeader; checks EVENT_BEAT_CINNABAR_GYM_TRAINER_0; text .BattleText; text .EndBattleText; call SaveEndBattleTextPointers; jp CinnabarGymStartBattleScript; text .AfterBattleText; text _CinnabarGy…
  - `trainer_script` CINNABARGYM_SUPER_NERD2: OPP_BURGLAR #4 (BURGLAR, BURGLAR_FRED); CinnabarGymSuperNerd2: call CinnabarGymSetTrainerHeader; checks EVENT_BEAT_CINNABAR_GYM_TRAINER_1; call CinnabarGymCheckWrongAnswer; checks EVENT_CINNABAR_GYM_GATE1_UNLOCKED; jp CinnabarGymPrintTrainerTextE; text .BattleText; text .EndBattleT…
  - `trainer_script` CINNABARGYM_SUPER_NERD3: OPP_SUPER_NERD #10 (SUPER_NERD, PHIL); CinnabarGymSuperNerd3: call CinnabarGymSetTrainerHeader; checks EVENT_BEAT_CINNABAR_GYM_TRAINER_2; call CinnabarGymCheckWrongAnswer; checks EVENT_CINNABAR_GYM_GATE2_UNLOCKED; jp CinnabarGymPrintTrainerTextE; text .BattleText; text .EndBattleT…
  - `trainer_script` CINNABARGYM_SUPER_NERD4: OPP_BURGLAR #5 (BURGLAR, BURGLAR_GIL); CinnabarGymSuperNerd4: call CinnabarGymSetTrainerHeader; checks EVENT_BEAT_CINNABAR_GYM_TRAINER_3; call CinnabarGymCheckWrongAnswer; checks EVENT_CINNABAR_GYM_GATE3_UNLOCKED; jp CinnabarGymPrintTrainerTextE; text .BattleText; text .EndBattleT…
  - `trainer_script` CINNABARGYM_SUPER_NERD5: OPP_SUPER_NERD #11 (SUPER_NERD, SUPER_NERD_ROY); CinnabarGymSuperNerd5: call CinnabarGymSetTrainerHeader; checks EVENT_BEAT_CINNABAR_GYM_TRAINER_4; call CinnabarGymCheckWrongAnswer; checks EVENT_CINNABAR_GYM_GATE4_UNLOCKED; jp CinnabarGymPrintTrainerTextE; text .BattleText; text .EndBattleT…
  - `trainer_script` CINNABARGYM_SUPER_NERD6: OPP_BURGLAR #6 (BURGLAR, BURGLAR_HAL); CinnabarGymSuperNerd6: call CinnabarGymSetTrainerHeader; checks EVENT_BEAT_CINNABAR_GYM_TRAINER_5; call CinnabarGymCheckWrongAnswer; checks EVENT_CINNABAR_GYM_GATE5_UNLOCKED; jp CinnabarGymPrintTrainerTextE; text .BattleText; text .EndBattleT…
  - `trainer_script` CINNABARGYM_SUPER_NERD7: OPP_SUPER_NERD #12 (SUPER_NERD, TAD); CinnabarGymSuperNerd7: call CinnabarGymSetTrainerHeader; checks EVENT_BEAT_CINNABAR_GYM_TRAINER_6; call CinnabarGymCheckWrongAnswer; checks EVENT_CINNABAR_GYM_GATE6_UNLOCKED; jp CinnabarGymPrintTrainerTextE; text .BattleText; text .EndBattleT…
  - `npc_script` CINNABARGYM_GYM_GUIDE: CinnabarGymGymGuideText: callfar CinnabarGymPrintGymGuideText; checks EVENT_BEAT_BLAINE; text .ChampInMakingText; text .BeatBlaineText; text _CinnabarGymGymGuideChampInMakingText; text _CinnabarGymGymGuideBeatBlaineText
  - `hidden_event` hidden (17,13): GymStatues SPRITE_FACING_UP
  - `hidden_event` hidden (15,7): PrintCinnabarQuiz (FALSE << 4) | 1
  - `hidden_event` hidden (10,1): PrintCinnabarQuiz (TRUE  << 4) | 2
  - `hidden_event` hidden (9,7): PrintCinnabarQuiz (TRUE  << 4) | 3
  - `hidden_event` hidden (9,13): PrintCinnabarQuiz (TRUE  << 4) | 4
  - `hidden_event` hidden (1,13): PrintCinnabarQuiz (FALSE << 4) | 5
  - `hidden_event` hidden (1,7): PrintCinnabarQuiz (TRUE  << 4) | 6
  - `map_script` 4 script states: DEFAULT, GET_OPPONENT_TEXT, OPEN_GATE, BLAINE_POST_BATTLE
- **CinnabarIsland**
  - `map_script` 2 script states: DEFAULT, PLAYER_MOVING
- **CinnabarLabFossilRoom**
  - `npc_script` CINNABARLABFOSSILROOM_SCIENTIST1: CinnabarLabFossilRoomScientist1Text: checks EVENT_GAVE_FOSSIL_TO_LAB; text .Text; call Lab4Script_GetFossilsInBag; farcall GiveFossilToCinnabarLab; text .NoFossilsText; checks EVENT_LAB_STILL_REVIVING_FOSSIL; text .GoForAWalkText; call LoadFossilItemAndMon…
  - `npc_script` CINNABARLABFOSSILROOM_SCIENTIST2: CinnabarLabFossilRoomScientist2Text: predef DoInGameTradeDialogue
- **CinnabarLabMetronomeRoom**
  - `npc_script` CINNABARLABMETRONOMEROOM_SCIENTIST1: CinnabarLabMetronomeRoomScientist1Text: checks EVENT_GOT_TM35; text .Text; gives TM_METRONOME, 1; text .ReceivedTM35Text; sets EVENT_GOT_TM35; text .TM35NoRoomText; text .TM35ExplanationText; text _CinnabarLabMetronomeRoomScientist1Text; text _CinnabarLabMetr…
- **CinnabarLabTradeRoom**
  - `npc_script` CINNABARLABTRADEROOM_GRAMPS: CinnabarLabTradeRoomGrampsText: code (no recognisable calls)
  - `npc_script` CINNABARLABTRADEROOM_BEAUTY: CinnabarLabTradeRoomBeautyText: code (no recognisable calls)
- **CinnabarPokecenter**
  - `npc_script` CINNABARPOKECENTER_LINK_RECEPTIONIST: CinnabarPokecenterLinkReceptionistText: cable club receptionist (PC: link is on Pokecenter 2F)
  - `npc_script` CINNABARPOKECENTER_CHANSEY: CinnabarPokecenterChanseyText: callfar PokecenterChanseyText
  - `hidden_event` hidden (0,4): PrintBenchGuyText SPRITE_FACING_UP
- **Colosseum**
  - `hidden_event` hidden (5,4): CableClubRightGameboy ANY_FACING
  - `hidden_event` hidden (4,4): CableClubLeftGameboy ANY_FACING
- **CopycatsHouse1F**
  - `npc_script` COPYCATSHOUSE1F_CHANSEY: CopycatsHouse1FChanseyText: text _CopycatsHouse1FChanseyText; call PlayCry
- **CopycatsHouse2F**
  - `npc_script` COPYCATSHOUSE2F_COPYCAT: CopycatsHouse2FCopycatText: checks EVENT_GOT_TM31; text .DoYouLikePokemonText; checks bag for ?; text .TM31PreReceiveText; gives TM_MIMIC, 1; text .ReceivedTM31Text; farcall RemoveItemByID; sets EVENT_GOT_TM31; text .TM31NoRoomText; text .TM31Expl…
  - `bg_script` bg TEXT_COPYCATSHOUSE2F_PC (0,1): CopycatsHouse2FPCText: text .CantSeeText; text .MySecretsText; text _CopycatsHouse2FPCMySecretsText; text _CopycatsHouse2FPCCantSeeText
- **Daycare**
  - `npc_script` DAYCARE_GENTLEMAN: DaycareGentlemanText: call SaveScreenTilesToBuffer2; jp .daycareInUse; text .IntroText; yes/no; text .ComeAgainText; jp .done; text .OnlyHaveOneMonText; text .WhichMonText; call DisplayPartyMenu; call GBPalWhiteOutWithDelay3; call RestoreScr…
- **FightingDojo**
  - `trainer_script` FIGHTINGDOJO_KARATE_MASTER: OPP_BLACKBELT #1 (BLACKBELT_T, BLACKBELT_T_TROY); FightingDojoKarateMasterText: checks EVENT_DEFEATED_FIGHTING_DOJO; jp .defeated_dojo; checks EVENT_BEAT_KARATE_MASTER; jp .defeated_master; text .Text; text .DefeatedText; call SaveEndBattleTextPointers; call EngageMapTrainer; call InitBattleEnemyPa…
  - `npc_script` FIGHTINGDOJO_HITMONLEE_POKE_BALL: FightingDojoHitmonleePokeBallText: checks EVENT_GOT_HITMONLEE; text FightingDojoBetterNotGetGreedyText; call DisplayPokedex; text .Text; yes/no; gives mon ?; hideobject TOGGLE_FIGHTING_DOJO_GIFT_1; sets EVENT_GOT_HITMONLEE, EVENT_DEFEATED_FIGHTING_DOJO; …
  - `npc_script` FIGHTINGDOJO_HITMONCHAN_POKE_BALL: FightingDojoHitmonchanPokeBallText: checks EVENT_GOT_HITMONLEE; text FightingDojoBetterNotGetGreedyText; call DisplayPokedex; text .Text; yes/no; gives mon ?; sets EVENT_GOT_HITMONCHAN, EVENT_DEFEATED_FIGHTING_DOJO; hideobject TOGGLE_FIGHTING_DOJO_GIFT_2;…
  - `hidden_event` hidden (3,9): PrintFightingDojoText SPRITE_FACING_UP
  - `hidden_event` hidden (6,9): PrintFightingDojoText SPRITE_FACING_UP
  - `hidden_event` hidden (4,0): PrintFightingDojoText2 SPRITE_FACING_UP
  - `hidden_event` hidden (5,0): PrintFightingDojoText3 SPRITE_FACING_UP
  - `map_script` 2 script states: DEFAULT, KARATE_MASTER_POST_BATTLE
- **FuchsiaCity**
  - `bg_script` bg TEXT_FUCHSIACITY_CHANSEY_SIGN (33,7): FuchsiaCityChanseySignText: text .Text; call DisplayPokedex; text _FuchsiaCityChanseySignText
  - `bg_script` bg TEXT_FUCHSIACITY_VOLTORB_SIGN (27,7): FuchsiaCityVoltorbSignText: text .Text; call DisplayPokedex; text _FuchsiaCityVoltorbSignText
  - `bg_script` bg TEXT_FUCHSIACITY_KANGASKHAN_SIGN (13,7): FuchsiaCityKangaskhanSignText: text .Text; call DisplayPokedex; text _FuchsiaCityKangaskhanSignText
  - `bg_script` bg TEXT_FUCHSIACITY_SLOWPOKE_SIGN (31,13): FuchsiaCitySlowpokeSignText: text .Text; call DisplayPokedex; text _FuchsiaCitySlowpokeSignText
  - `bg_script` bg TEXT_FUCHSIACITY_LAPRAS_SIGN (13,15): FuchsiaCityLaprasSignText: text .Text; call DisplayPokedex; text _FuchsiaCityLaprasSignText
  - `bg_script` bg TEXT_FUCHSIACITY_FOSSIL_SIGN (7,7): FuchsiaCityFossilSignText: checks EVENT_GOT_DOME_FOSSIL; checks EVENT_GOT_HELIX_FOSSIL; text .UndeterminedText; text .OmanyteText; text .KabutoText; call DisplayPokedex; text _FuchsiaCityFossilSignOmanyteText; text _FuchsiaCityFossilSignKabutoTex…
  - `cut_tree` 19 block(s): candidate cut-tree blocks (Yellow CutTreeBlockSwaps ids; most are scenery) at block coords (11,3) (8,5) (13,6) (9,9) (2,11) (3,11) (4,11) (5,11) (6,11) (7,11) (8,11) (9,11) (10,11) (13,13) (14,13) (15,13) (16,13) (6,16) (13,17); PC needs cuttree_event objects + cut block variants
- **FuchsiaGoodRodHouse**
  - `npc_script` FUCHSIAGOODRODHOUSE_FISHING_GURU: FuchsiaGoodRodHouseFishingGuruText: text .Text; yes/no; gives GOOD_ROD, 1; text .ReceivedGoodRodText; text .NoRoomText; text .ThatsSoDisappointingText; text .HowAreTheFishText; text _FuchsiaGoodRodHouseFishingGuruText; text _FuchsiaGoodRodHouseFishingGuru…
- **FuchsiaGym**
  - `trainer_script` FUCHSIAGYM_KOGA: OPP_KOGA #1 (KOGA, 1); FuchsiaGymKogaText: checks EVENT_BEAT_KOGA; checks EVENT_GOT_TM06; call FuchsiaGymReceiveTM06; call DisableWaitingAfterTextDisplay; text .PostBattleAdviceText; text .BeforeBattleText; text .ReceivedSoulBadgeText; call SaveEndBattleTextPoin…
  - `npc_script` FUCHSIAGYM_GYM_GUIDE: FuchsiaGymGymGuideText: checks EVENT_BEAT_KOGA; text .BeatKogaText; text .ChampInMakingText; text _FuchsiaGymGymGuideChampInMakingText; text _FuchsiaGymGymGuideBeatKogaText
  - `hidden_event` hidden (3,15): GymStatues SPRITE_FACING_UP
  - `hidden_event` hidden (6,15): GymStatues SPRITE_FACING_UP
  - `cut_tree` 1 block(s): candidate cut-tree blocks (Yellow CutTreeBlockSwaps ids; most are scenery) at block coords (1,7); PC needs cuttree_event objects + cut block variants
  - `map_script` 1 script states: KOGA_POST_BATTLE
- **FuchsiaPokecenter**
  - `npc_script` FUCHSIAPOKECENTER_LINK_RECEPTIONIST: FuchsiaPokecenterLinkReceptionistText: cable club receptionist (PC: link is on Pokecenter 2F)
  - `npc_script` FUCHSIAPOKECENTER_CHANSEY: FuchsiaPokecenterChanseyText: callfar PokecenterChanseyText
  - `hidden_event` hidden (0,4): PrintBenchGuyText SPRITE_FACING_UP
- **GameCorner**
  - `npc_script` GAMECORNER_CLERK: GameCornerClerkText: call GameCornerDrawCoinBox; yes/no; checks bag for ?; call Has9990Coins; call HasEnoughMoney; predef SubBCDPredef; predef AddBCDPredef; text _GameCornerClerkDoYouNeedSomeGameCoinsText; text _GameCornerClerkThanksHereAre…
  - `npc_script` GAMECORNER_FISHING_GURU1: GameCornerFishingGuru1Text: checks EVENT_GOT_10_COINS; text .WantToPlayText; checks bag for ?; call Has9990Coins; predef AddBCDPredef; sets EVENT_GOT_10_COINS; text .Received10CoinsText; text .WinsComeAndGoText; text .DontNeedMyCoinsText; text Gam…
  - `npc_script` GAMECORNER_GYM_GUIDE: GameCornerGymGuideText: checks EVENT_BEAT_ERIKA; text GameCornerGymGuideChampInMakingText; text GameCornerGymGuideTheyOfferRarePokemonText
  - `npc_script` GAMECORNER_MIDDLE_AGED_MAN2: GameCornerMiddleAgedMan2Text: checks EVENT_GOT_20_COINS_2; text .WantSomeCoinsText; checks bag for ?; call Has9990Coins; predef AddBCDPredef; sets EVENT_GOT_20_COINS_2; text .Received20CoinsText; text .INeedMoreCoinsText; text .YouHaveLotsOfCoinsTex…
  - `npc_script` GAMECORNER_FISHING_GURU2: GameCornerFishingGuru2Text: checks EVENT_GOT_20_COINS; text .ThrowingMeOffText; checks bag for ?; call Has9990Coins; predef AddBCDPredef; sets EVENT_GOT_20_COINS; text .Received20CoinsText; text .CloselyWatchTheReelsText; text .YouGotYourOwnCoinsT…
  - `trainer_script` GAMECORNER_ROCKET: OPP_ROCKET #7 (GRUNTM, GRUNTM_DOUG); GameCornerRocketText: text .ImGuardingThisPosterText; text .BattleEndText; call SaveEndBattleTextPointers; call EngageMapTrainer; call InitBattleEnemyParameters; text _GameCornerRocketImGuardingThisPosterText; text _GameCornerRocketBattleEnd…
  - `bg_script` bg TEXT_GAMECORNER_POSTER (9,4): GameCornerPosterText: text .SwitchBehindPosterText; call WaitForSoundToFinish; call PlaySound; sets EVENT_FOUND_ROCKET_HIDEOUT; predef ReplaceTileBlock; text _GameCornerPosterSwitchBehindPosterText
  - `hidden_event` hidden (18,15): StartSlotMachine ANY_FACING
  - `hidden_event` hidden (18,14): StartSlotMachine ANY_FACING
  - `hidden_event` hidden (18,13): StartSlotMachine ANY_FACING
  - `hidden_event` hidden (18,12): StartSlotMachine ANY_FACING
  - `hidden_event` hidden (18,11): StartSlotMachine ANY_FACING
  - `hidden_event` hidden (18,10): StartSlotMachine SLOTS_SOMEONESKEYS
  - `hidden_event` hidden (13,10): StartSlotMachine ANY_FACING
  - `hidden_event` hidden (13,11): StartSlotMachine ANY_FACING
  - `hidden_event` hidden (13,12): StartSlotMachine SLOTS_OUTTOLUNCH
  - `hidden_event` hidden (13,13): StartSlotMachine ANY_FACING
  - `hidden_event` hidden (13,14): StartSlotMachine ANY_FACING
  - `hidden_event` hidden (13,15): StartSlotMachine ANY_FACING
  - `hidden_event` hidden (12,15): StartSlotMachine ANY_FACING
  - `hidden_event` hidden (12,14): StartSlotMachine ANY_FACING
  - `hidden_event` hidden (12,13): StartSlotMachine ANY_FACING
  - `hidden_event` hidden (12,12): StartSlotMachine ANY_FACING
  - `hidden_event` hidden (12,11): StartSlotMachine ANY_FACING
  - `hidden_event` hidden (12,10): StartSlotMachine ANY_FACING
  - `hidden_event` hidden (7,10): StartSlotMachine ANY_FACING
  - `hidden_event` hidden (7,11): StartSlotMachine ANY_FACING
  - `hidden_event` hidden (7,12): StartSlotMachine ANY_FACING
  - `hidden_event` hidden (7,13): StartSlotMachine ANY_FACING
  - `hidden_event` hidden (7,14): StartSlotMachine ANY_FACING
  - `hidden_event` hidden (7,15): StartSlotMachine ANY_FACING
  - `hidden_event` hidden (6,15): StartSlotMachine ANY_FACING
  - `hidden_event` hidden (6,14): StartSlotMachine ANY_FACING
  - `hidden_event` hidden (6,13): StartSlotMachine ANY_FACING
  - `hidden_event` hidden (6,12): StartSlotMachine SLOTS_OUTOFORDER
  - `hidden_event` hidden (6,11): StartSlotMachine ANY_FACING
  - `hidden_event` hidden (6,10): StartSlotMachine ANY_FACING
  - `hidden_event` hidden (1,10): StartSlotMachine ANY_FACING
  - `hidden_event` hidden (1,11): StartSlotMachine ANY_FACING
  - `hidden_event` hidden (1,12): StartSlotMachine ANY_FACING
  - `hidden_event` hidden (1,13): StartSlotMachine ANY_FACING
  - `hidden_event` hidden (1,14): StartSlotMachine ANY_FACING
  - `hidden_event` hidden (1,15): StartSlotMachine ANY_FACING
  - `hidden_event` hidden (0,8): hidden coins (COIN+10)
  - `hidden_event` hidden (1,16): hidden coins (COIN+10)
  - `hidden_event` hidden (3,11): hidden coins (COIN+20)
  - `hidden_event` hidden (3,14): hidden coins (COIN+10)
  - `hidden_event` hidden (4,12): hidden coins (COIN+10)
  - `hidden_event` hidden (9,12): hidden coins (COIN+20)
  - `hidden_event` hidden (9,15): hidden coins (COIN+10)
  - `hidden_event` hidden (16,14): hidden coins (COIN+10)
  - `hidden_event` hidden (10,16): hidden coins (COIN+10)
  - `hidden_event` hidden (11,7): hidden coins (COIN+40)
  - `hidden_event` hidden (15,8): hidden coins (COIN+100)
  - `hidden_event` hidden (12,15): hidden coins (COIN+10)
  - `map_script` 3 script states: DEFAULT, ROCKET_BATTLE, ROCKET_EXIT
- **GameCornerPrizeRoom**
  - `bg_script` bg TEXT_GAMECORNERPRIZEROOM_PRIZE_VENDOR_1 (2,2): GameCornerPRizeRoomPrizeVendorText: script_prize_vendor
  - `bg_script` bg TEXT_GAMECORNERPRIZEROOM_PRIZE_VENDOR_2 (4,2): GameCornerPRizeRoomPrizeVendorText: script_prize_vendor
  - `bg_script` bg TEXT_GAMECORNERPRIZEROOM_PRIZE_VENDOR_3 (6,2): GameCornerPRizeRoomPrizeVendorText: script_prize_vendor
- **HallOfFame**
  - `map_script` 4 script states: DEFAULT, OAK_CONGRATULATIONS, RESET_EVENTS_AND_SAVE, NOOP
- **IndigoPlateau**
  - `hidden_event` hidden (8,13): PrintIndigoPlateauHQText $ff
  - `hidden_event` hidden (11,13): PrintIndigoPlateauHQText SPRITE_FACING_DOWN
- **IndigoPlateauLobby**
  - `npc_script` INDIGOPLATEAULOBBY_LINK_RECEPTIONIST: IndigoPlateauLobbyLinkReceptionistText: cable club receptionist (PC: link is on Pokecenter 2F)
  - `npc_script` INDIGOPLATEAULOBBY_CHANSEY: IndigoPlateauLobbyChanseyText: callfar PokecenterChanseyText
- **LancesRoom**
  - `map_script` 4 script states: DEFAULT, LANCE_END_BATTLE, PLAYER_IS_MOVING, NOOP
  - `coord_trigger` 5 coords: (5,1) (6,2) (5,11) (6,11) (24,16)
- **LavenderCuboneHouse**
  - `npc_script` LAVENDERCUBONEHOUSE_CUBONE: LavenderCuboneHouseCuboneText: text _LavenderCuboneHouseCuboneText; call PlayCry
  - `npc_script` LAVENDERCUBONEHOUSE_BRUNETTE_GIRL: LavenderCuboneHouseBrunetteGirlText: checks EVENT_RESCUED_MR_FUJI; text .PoorCubonesMotherText; text .TheGhostIsGoneText; text _LavenderCuboneHouseBrunetteGirlPoorCubonesMotherText; text _LavenderCuboneHouseBrunetteGirlGhostIsGoneText
- **LavenderMart**
  - `npc_script` LAVENDERMART_COOLTRAINER_M: LavenderMartCooltrainerMText: checks EVENT_RESCUED_MR_FUJI; text .ReviveText; text .NuggetText; text _LavenderMartCooltrainerMReviveText; text _LavenderMartCooltrainerMNuggetText
- **LavenderPokecenter**
  - `npc_script` LAVENDERPOKECENTER_LINK_RECEPTIONIST: LavenderPokecenterLinkReceptionistText: cable club receptionist (PC: link is on Pokecenter 2F)
  - `npc_script` LAVENDERPOKECENTER_CHANSEY: LavenderPokecenterChanseyText: callfar PokecenterChanseyText
  - `hidden_event` hidden (0,4): PrintBenchGuyText SPRITE_FACING_LEFT
- **LavenderTown**
  - `npc_script` LAVENDERTOWN_LITTLE_GIRL: LavenderTownLittleGirlText: text .DoYouBelieveInGhostsText; yes/no; text .HaHaGuessNotText; text .SoThereAreBelieversText; text _LavenderTownLittleGirlDoYouBelieveInGhostsText; text _LavenderTownLittleGirlSoThereAreBelieversText; text _LavenderTow…
  - `cut_tree` 6 block(s): candidate cut-tree blocks (Yellow CutTreeBlockSwaps ids; most are scenery) at block coords (0,8) (1,8) (2,8) (6,8) (7,8) (8,8); PC needs cuttree_event objects + cut block variants
- **LoreleisRoom**
  - `map_script` 4 script states: DEFAULT, LORELEI_END_BATTLE, PLAYER_IS_MOVING, NOOP
  - `coord_trigger` 4 coords: (4,10) (5,10) (4,11) (5,11)
- **MrFujisHouse**
  - `npc_script` MRFUJISHOUSE_SUPER_NERD: MrFujisHouseSuperNerdText: checks EVENT_RESCUED_MR_FUJI; text .MrFujiIsntHereText; text .MrFujiHadBeenPrayingText; text _MrFujisHouseSuperNerdMrFujiIsntHereText; text _MrFujisHouseSuperNerdMrFujiHadBeenPrayingText
  - `npc_script` MRFUJISHOUSE_LITTLE_GIRL: MrFujisHouseLittleGirlText: checks EVENT_RESCUED_MR_FUJI; text .ThisIsMrFujisHouseText; text .PokemonAreNiceToHugText; text _MrFujisHouseLittleGirlThisIsMrFujisHouseText; text _MrFujisHouseLittleGirlPokemonAreNiceToHugText
  - `npc_script` MRFUJISHOUSE_PSYDUCK: MrFujisHousePsyduckText: text _MrFujisHousePsyduckText; call PlayCry
  - `npc_script` MRFUJISHOUSE_NIDORINO: MrFujisHouseNidorinoText: text _MrFujisHouseNidorinoText; call PlayCry
  - `npc_script` MRFUJISHOUSE_MR_FUJI: MrFujisHouseMrFujiText: checks EVENT_GOT_POKE_FLUTE; text .IThinkThisMayHelpYourQuestText; gives POKE_FLUTE, 1; text .ReceivedPokeFluteText; sets EVENT_GOT_POKE_FLUTE; text .PokeFluteNoRoomText; text .HasMyFluteHelpedYouText; text _MrFujisHous…
- **MrPsychicsHouse**
  - `npc_script` MRPSYCHICSHOUSE_MR_PSYCHIC: MrPsychicsHouseMrPsychicText: checks EVENT_GOT_TM29; text .YouWantedThisText; gives TM_PSYCHIC_M, 1; text .ReceivedTM29Text; sets EVENT_GOT_TM29; text .TM29NoRoomText; text .TM29ExplanationText; text _MrPsychicsHouseMrPsychicYouWantedThisText; text …
- **MtMoon1F**
  - `trainer_script` MTMOON1F_HIKER: OPP_HIKER #1 (HIKER, MARCOS); MtMoon1FHikerText: code (no recognisable calls)
  - `trainer_script` MTMOON1F_YOUNGSTER1: OPP_YOUNGSTER #3 (YOUNGSTER, YOUNGSTER_ROBBY); MtMoon1FYoungster1Text: code (no recognisable calls)
  - `trainer_script` MTMOON1F_COOLTRAINER_F1: OPP_LASS #5 (LASS, MIRIAM); MtMoon1FCooltrainerF1Text: code (no recognisable calls)
  - `trainer_script` MTMOON1F_SUPER_NERD: OPP_SUPER_NERD #1 (SUPER_NERD, JOVAN); MtMoon1FSuperNerdText: code (no recognisable calls)
  - `trainer_script` MTMOON1F_COOLTRAINER_F2: OPP_LASS #6 (LASS, IRIS); MtMoon1FCooltrainerF2Text: code (no recognisable calls)
  - `trainer_script` MTMOON1F_YOUNGSTER2: OPP_BUG_CATCHER #7 (BUG_CATCHER, JOEY); MtMoon1FYoungster2Text: code (no recognisable calls)
  - `trainer_script` MTMOON1F_YOUNGSTER3: OPP_BUG_CATCHER #8 (BUG_CATCHER, DILLON); MtMoon1FYoungster3Text: code (no recognisable calls)
- **MtMoonB2F**
  - `trainer_script` MTMOONB2F_SUPER_NERD: OPP_SUPER_NERD #2 (SUPER_NERD, MIGUEL); MtMoonB2FSuperNerdText: checks EVENT_BEAT_MT_MOON_EXIT_SUPER_NERD; checks EVENT_GOT_DOME_FOSSIL; text MtMoonB2fSuperNerdEachTakeOneText; text MtMoonB2FSuperNerdTheyreBothMineText; text MtMoonB2FSuperNerdOkIllShareText; call SaveEndBattleTextPo…
  - `trainer_script` MTMOONB2F_ROCKET1: OPP_ROCKET #2 (GRUNTM, GRUNTM_GREG); MtMoonB2FRocket1Text: code (no recognisable calls)
  - `trainer_script` MTMOONB2F_ROCKET2: OPP_ROCKET #3 (GRUNTM, GRUNTM_JOSH); MtMoonB2FRocket2Text: code (no recognisable calls)
  - `trainer_script` MTMOONB2F_ROCKET3: OPP_ROCKET #1 (GRUNTM, GRUNTM_EDDIE); MtMoonB2FRocket3Text: code (no recognisable calls)
  - `npc_script` MTMOONB2F_DOME_FOSSIL: MtMoonB2FDomeFossilText: text .YouWantText; yes/no; gives DOME_FOSSIL, 1; jp MtMoonB2FYouHaveNoRoomText; call MtMoonB2FReceivedFossilText; hideobject TOGGLE_MT_MOON_B2F_FOSSIL_1; sets EVENT_GOT_DOME_FOSSIL; call MtMoonB2FSetScript; text _MtMoon…
  - `npc_script` MTMOONB2F_HELIX_FOSSIL: MtMoonB2FHelixFossilText: text .YouWantText; yes/no; gives HELIX_FOSSIL, 1; jp MtMoonB2FYouHaveNoRoomText; call MtMoonB2FReceivedFossilText; hideobject TOGGLE_MT_MOON_B2F_FOSSIL_2; sets EVENT_GOT_HELIX_FOSSIL; call MtMoonB2FSetScript; text _MtMo…
  - `map_script` 14 script states: DEFAULT, DEFEATED_SUPER_NERD, MOVE_SUPER_NERD, SUPER_NERD_TAKES_OTHER_FOSSIL, SCRIPT6, SCRIPT7, SCRIPT8, SCRIPT9, SCRIPT10, SCRIPT11, SCRIPT12, SCRIPT13, SCRIPT14, SCRIPT15
  - `coord_trigger` 24 coords: (11,5) (12,5) (13,5) (14,5) (11,6) (12,6) (13,6) (14,6) (11,7) (12,7) (13,7) (14,7) (11,8) (12,8) (13,8) (14,8) (12,7) (11,6) (12,5) (12,7) (13,7) (14,6) (14,5) (13,7)
- **MtMoonPokecenter**
  - `npc_script` MTMOONPOKECENTER_MAGIKARP_SALESMAN: MtMoonPokecenterMagikarpSalesmanText: callfar MagikarpSalesman; checks EVENT_BOUGHT_MAGIKARP; jp .alreadyBoughtMagikarp; text .IGotADealText; call DisplayTextBoxID; yes/no; jp .choseNo; call HasEnoughMoney; text .NoMoneyText; gives mon MAGIKARP, 5; predef S…
  - `npc_script` MTMOONPOKECENTER_LINK_RECEPTIONIST: MtMoonPokecenterLinkReceptionistText: cable club receptionist (PC: link is on Pokecenter 2F)
  - `npc_script` MTMOONPOKECENTER_CHANSEY: MtMoonPokecenterChanseyText: callfar PokecenterChanseyText
  - `hidden_event` hidden (0,4): PrintBenchGuyText SPRITE_FACING_LEFT
- **Museum1F**
  - `npc_script` MUSEUM1F_SCIENTIST1: Museum1FScientist1Text: farcall Museum1FPrintScientist1Text; jp .behind_counter; checks EVENT_BOUGHT_MUSEUM_TICKET; text .GoToOtherSideText; jp .done; text .TakePlentyOfTimeText; call DisplayTextBoxID; text .WouldYouLikeToComeInText; yes/no; c…
  - `npc_script` MUSEUM1F_SCIENTIST2: Museum1FScientist2Text: farcall Museum1FPrintScientist2Text; checks EVENT_GOT_OLD_AMBER; text .TakeThisToAPokemonLabText; gives OLD_AMBER, 1; sets EVENT_GOT_OLD_AMBER; hideobject TOGGLE_OLD_AMBER; text .ReceivedOldAmberText; text .YouDontHaveS…
  - `hidden_event` hidden (2,3): AerodactylFossil SPRITE_FACING_UP
  - `hidden_event` hidden (2,6): KabutopsFossil SPRITE_FACING_UP
  - `map_script` 2 script states: DEFAULT, NOOP
- **Museum2F**
  - `npc_script` MUSEUM2F_HIKER: Museum2FHikerText: code (no recognisable calls)
- **NameRatersHouse**
  - `npc_script` NAMERATERSHOUSE_NAME_RATER: NameRatersHouseNameRaterText: call SaveScreenTilesToBuffer2; text .WantMeToRateText; call NameRatersHouseYesNoScript; text .WhichPokemonText; call DisplayPartyMenu; call GBPalWhiteOutWithDelay3; call RestoreScreenTilesAndReloadTilePatterns; call Loa…
- **OaksLab**
  - `trainer_script` OAKSLAB_RIVAL: OPP_RIVAL1 #1 (BLUE_RIVAL1, RIVAL1_OAKS_LAB); OaksLabRivalText: checks EVENT_FOLLOWED_OAK_INTO_LAB_2; text .GrampsIsntAroundText; checks EVENT_GOT_STARTER; text .MyPokemonLooksStrongerText; text _OaksLabRivalGrampsIsntAroundText; text _OaksLabRivalIllGetABetterPokemonThanYou; text _…
  - `npc_script` OAKSLAB_EEVEE_POKE_BALL: OaksLabEeveePokeBallText: checks EVENT_OAK_ASKED_TO_CHOOSE_MON; text .Text; text _OaksLabThatsAPokeball
  - `npc_script` OAKSLAB_OAK1: OaksLabOak1Text: checks EVENT_PALLET_AFTER_GETTING_POKEBALLS; call CountSetBits; text .HowIsYourPokedexComingText; predef DisplayDexRating; jp .done; checks bag for ?; checks EVENT_BEAT_ROUTE22_RIVAL_1ST_BATTLE; checks EVENT_GOT_POKEDEX…
  - `hidden_event` hidden (4,0): DisplayOakLabLeftPoster SPRITE_FACING_UP
  - `hidden_event` hidden (5,0): DisplayOakLabRightPoster SPRITE_FACING_UP
  - `hidden_event` hidden (0,1): DisplayOakLabEmailText SPRITE_FACING_UP
  - `hidden_event` hidden (1,1): DisplayOakLabEmailText SPRITE_FACING_UP
  - `map_script` 23 script states: DEFAULT, OAK_ENTERS_LAB, TOGGLE_OAKS, PLAYER_ENTERS_LAB, FOLLOWED_OAK, OAK_CHOOSE_MON_SPEECH, PLAYER_DONT_GO_AWAY_SCRIPT, PLAYER_FORCED_TO_WALK_BACK_SCRIPT, CHOSE_STARTER_SCRIPT, RIVAL_TAKES_POKEBALL, PLAYER_WALKS_TO_OAK, PLAYER_RECEIVES_PIKACHU, RIVAL_CHALLENGES_PLAYER, RIVAL_START_BATTLE, RIVAL_END_BATTLE, RIVAL_STARTS_EXIT, PLAYER_WATCH_RIVAL_EXIT, PIKACHU_ESCAPES_POKEBALL, PIKACHU_DISLIKES_POKEBALLS, RIVAL_ARRIVES_AT_OAKS_REQUEST, OAK_GIVES_POKEDEX, RIVAL_LEAVES_WITH_POKEDEX, NOOP
- **PalletTown**
  - `npc_script` PALLETTOWN_OAK: PalletTownOakText: text .HeyWaitDontGoOutText; text .ThatWasCloseText; text .WhewText; text _PalletTownOakHeyWaitDontGoOutText; predef EmotionBubble; text _PalletTownOakThatWasCloseText; text _PalletTownOakWhewText
  - `bg_script` bg TEXT_PALLETTOWN_SIGN (7,9): PalletTownSignText: text .Text; text _PalletTownSignText
  - `cut_tree` 5 block(s): candidate cut-tree blocks (Yellow CutTreeBlockSwaps ids; most are scenery) at block coords (5,0) (2,2) (3,2) (6,2) (7,2); PC needs cuttree_event objects + cut block variants
  - `map_script` 10 script states: DEFAULT, OAK_HEY_WAIT, OAK_WALKS_TO_PLAYER, OAK_GREETS_PLAYER, PIKACHU_BATTLE, AFTER_PIKACHU_BATTLE, OAK_NOT_SAFE_COME_WITH_ME, PLAYER_FOLLOWS_OAK, DAISY, NOOP
- **PewterCity**
  - `npc_script` PEWTERCITY_SUPER_NERD1: PewterCitySuperNerd1Text: text .DidYouCheckOutMuseumText; yes/no; text .WerentThoseFossilsAmazingText; text .YouHaveToGoText; call GetSpritePosition2; text _PewterCitySuperNerd1DidYouCheckOutMuseumText; text _PewterCitySuperNerd1WerentThoseFossi…
  - `npc_script` PEWTERCITY_SUPER_NERD2: PewterCitySuperNerd2Text: text .DoYouKnowWhatImDoingText; yes/no; text .ThatsRightText; text .ImSprayingRepelText; text _PewterCitySuperNerd2DoYouKnowWhatImDoingText; text _PewterCitySuperNerd2ThatsRightText; text _PewterCitySuperNerd2ImSpraying…
  - `npc_script` PEWTERCITY_YOUNGSTER: PewterCityYoungsterText: text .YoureATrainerFollowMeText; call GetSpritePosition2; text _PewterCityYoungsterYoureATrainerFollowMeText
  - `cut_tree` 6 block(s): candidate cut-tree blocks (Yellow CutTreeBlockSwaps ids; most are scenery) at block coords (0,1) (13,2) (18,5) (19,5) (18,10) (19,10); PC needs cuttree_event objects + cut block variants
  - `map_script` 7 script states: DEFAULT, SUPER_NERD1_SHOWS_PLAYER_MUSEUM, HIDE_SUPER_NERD1, RESET_SUPER_NERD1, YOUNGSTER_SHOWS_PLAYER_GYM, HIDE_YOUNGSTER, RESET_YOUNGSTER
  - `coord_trigger` 4 coords: (35,17) (36,17) (37,18) (37,19)
- **PewterGym**
  - `trainer_script` PEWTERGYM_BROCK: OPP_BROCK #1 (BROCK, 1); PewterGymBrockText: checks EVENT_BEAT_BROCK; checks EVENT_GOT_TM34; call PewterGymScriptReceiveTM34; call DisableWaitingAfterTextDisplay; text .PostBattleAdviceText; text .PreBattleText; text PewterGymBrockReceivedBoulderBadgeText; call Sa…
  - `npc_script` PEWTERGYM_GYM_GUIDE: PewterGymGuideText: text PewterGymGuidePreAdviceText; yes/no; jp .pikachuIsFollowing; text PewterGymGuideBeginAdviceText; text PewterGymGuideFreeServiceText; text PewterGymGuideAdviceText; text PewterGymGuidePostBattleText; text PewterGymG…
  - `hidden_event` hidden (3,10): GymStatues SPRITE_FACING_UP
  - `hidden_event` hidden (6,10): GymStatues SPRITE_FACING_UP
  - `cut_tree` 4 block(s): candidate cut-tree blocks (Yellow CutTreeBlockSwaps ids; most are scenery) at block coords (1,1) (3,1) (3,2) (3,3); PC needs cuttree_event objects + cut block variants
  - `map_script` 1 script states: BROCK_POST_BATTLE
- **PewterNidoranHouse**
  - `npc_script` PEWTERNIDORANHOUSE_NIDORAN: PewterNidoranHouseNidoranText: text _PewterNidoranHouseNidoranText; call PlayCry; call WaitForSoundToFinish
- **PewterPokecenter**
  - `npc_script` PEWTERPOKECENTER_JIGGLYPUFF: PewterPokecenterJigglypuffText: farcall PewterJigglypuff; text .Text; call StopAllMusic; call CopyData; call PlayMusic; callfar CheckPikachuStatusCondition; call DisablePikachuFollowingPlayer; text _PewterPokecenterJigglypuffText
  - `npc_script` PEWTERPOKECENTER_LINK_RECEPTIONIST: PewterPokecenterLinkReceptionistText: cable club receptionist (PC: link is on Pokecenter 2F)
  - `npc_script` PEWTERPOKECENTER_CHANSEY: PewterPokecenterChanseyText: callfar PokecenterChanseyText
  - `hidden_event` hidden (0,4): PrintBenchGuyText SPRITE_FACING_LEFT
- **PokemonFanClub**
  - `npc_script` POKEMONFANCLUB_CLEFAIRY_FAN: PokemonFanClubClefairyFanText: sets EVENT_SEEL_FAN_BOAST; resets EVENT_PIKACHU_FAN_BOAST; text _PokemonFanClubClefairyFanNormalText; text _PokemonFanClubClefairyFanBetterText; text _PokemonFanClubClefairyFanText
  - `npc_script` POKEMONFANCLUB_SEEL_FAN: PokemonFanClubSeelFanText: sets EVENT_PIKACHU_FAN_BOAST; resets EVENT_SEEL_FAN_BOAST; text _PokemonFanClubSeelFanNormalText; text _PokemonFanClubSeelFanBetterText; text _PokemonFanClubSeelFanText
  - `npc_script` POKEMONFANCLUB_CLEFAIRY: PokemonFanClubClefairyText: text .Text; call PlayCry; call WaitForSoundToFinish; text _PokemonFanClubClefairyText
  - `npc_script` POKEMONFANCLUB_SEEL: PokemonFanClubSeelText: text .Text; call PlayCry; call WaitForSoundToFinish; text _PokemonFanClubSeelText
  - `npc_script` POKEMONFANCLUB_CHAIRMAN: PokemonFanClubChairmanText: text .PrintText1; yes/no; text .PrintText2; checks EVENT_GOT_BIKE_VOUCHER; text .IntroText; text .StoryText; gives BIKE_VOUCHER, 1; text .BikeVoucherText; sets EVENT_GOT_BIKE_VOUCHER; text .BagFullText; text .NoStoryTex…
  - `hidden_event` hidden (1,0): FanClubPicture1 SPRITE_FACING_UP
  - `hidden_event` hidden (6,0): FanClubPicture2 SPRITE_FACING_UP
  - `map_script` 2 script states: SCRIPT0, SCRIPT1
- **PokemonMansion1F**
  - `hidden_event` hidden (2,5): Mansion1Script_Switches SPRITE_FACING_UP
- **PokemonMansion2F**
  - `hidden_event` hidden (2,11): Mansion2Script_Switches SPRITE_FACING_UP
- **PokemonMansion3F**
  - `hidden_event` hidden (10,5): Mansion3Script_Switches SPRITE_FACING_UP
  - `map_script` 1 script states: DEFAULT
  - `coord_trigger` 3 coords: (16,14) (17,14) (19,14)
- **PokemonMansionB1F**
  - `missing_item` POKEMONMANSIONB1F_SECRET_KEY: item ball SECRET_KEY: PC lacks this key item
  - `hidden_event` hidden (20,3): Mansion4Script_Switches SPRITE_FACING_UP
  - `hidden_event` hidden (18,25): Mansion4Script_Switches SPRITE_FACING_UP
- **PokemonTower2F**
  - `npc_script` POKEMONTOWER2F_RIVAL: PokemonTower2FRivalText: checks EVENT_BEAT_POKEMON_TOWER_RIVAL; text .HowsYourDexText; text .WhatBringsYouHereText; text .DefeatedText; call SaveEndBattleTextPointers; text _PokemonTower2FRivalWhatBringsYouHereText; text _PokemonTower2FRivalDef…
  - `map_script` 3 script states: DEFAULT, DEFEATED_RIVAL, RIVAL_EXITS
  - `coord_trigger` 2 coords: (15,5) (14,6)
- **PokemonTower5F**
  - `map_script` 1 script states: DEFAULT
  - `coord_trigger` 4 coords: (10,8) (11,8) (10,9) (11,9)
- **PokemonTower6F**
  - `map_script` 3 script states: DEFAULT, PLAYER_MOVING, MAROWAK_BATTLE
  - `coord_trigger` 1 coords: (10,16)
- **PokemonTower7F**
  - `npc_script` POKEMONTOWER7F_MR_FUJI: PokemonTower7FMrFujiText: text .RescueText; sets EVENT_RESCUED_MR_FUJI; sets EVENT_RESCUED_MR_FUJI_2; showobject TOGGLE_MR_FUJIS_HOUSE_MR_FUJI; hideobject TOGGLE_SAFFRON_CITY_E; showobject TOGGLE_SAFFRON_CITY_F; text _PokemonTower7FMrFujiRescueT…
  - `map_script` 12 script states: SCRIPT0, SCRIPT1, SCRIPT2, SCRIPT3, SCRIPT4, SCRIPT5, SCRIPT6, SCRIPT7, SCRIPT8, SCRIPT9, SCRIPT10, WARP_TO_MR_FUJI_HOUSE
- **RedsHouse1F**
  - `npc_script` REDSHOUSE1F_MOM: RedsHouse1FMomText: callfar RedsHouse1FPrintMomText; jp RedsHouse1FMomHealScript; text .WakeUpText; text _RedsHouse1FMomWakeUpText
  - `bg_script` bg TEXT_REDSHOUSE1F_TV (3,1): RedsHouse1FTVText: callfar RedsHouse1FPrintTVText; text .WrongSideText; jp .got_text; text .StandByMeMovieText; text _RedsHouse1FTVStandByMeMovieText; text _RedsHouse1FTVWrongSideText
- **RedsHouse2F**
  - `hidden_event` hidden (3,5): PrintRedSNESText ANY_FACING
  - `map_script` 5 script states: DEFAULT0, DEFAULT1, DEFAULT2, DEFAULT3, DEFAULT4
- **RockTunnel1F**
  - `trainer_script` ROCKTUNNEL1F_HIKER1: OPP_HIKER #12 (HIKER, SEAMUS); RockTunnel1FHiker1Text: code (no recognisable calls)
  - `trainer_script` ROCKTUNNEL1F_HIKER2: OPP_HIKER #13 (HIKER, HANK); RockTunnel1FHiker2Text: code (no recognisable calls)
  - `trainer_script` ROCKTUNNEL1F_HIKER3: OPP_HIKER #14 (HIKER, IRA); RockTunnel1FHiker3Text: code (no recognisable calls)
  - `trainer_script` ROCKTUNNEL1F_SUPER_NERD: OPP_POKEMANIAC #7 (POKEMANIAC, POKEMANIAC_JACK); RockTunnel1FSuperNerdText: code (no recognisable calls)
  - `trainer_script` ROCKTUNNEL1F_COOLTRAINER_F1: OPP_JR_TRAINER_F #17 (JR_TRAINER_F, TINA); RockTunnel1FCooltrainerF1Text: code (no recognisable calls)
  - `trainer_script` ROCKTUNNEL1F_COOLTRAINER_F2: OPP_JR_TRAINER_F #18 (JR_TRAINER_F, UNA); RockTunnel1FCooltrainerF2Text: code (no recognisable calls)
  - `trainer_script` ROCKTUNNEL1F_COOLTRAINER_F3: OPP_JR_TRAINER_F #19 (JR_TRAINER_F, VERA); RockTunnel1FCooltrainerF3Text: code (no recognisable calls)
- **RockTunnelPokecenter**
  - `npc_script` ROCKTUNNELPOKECENTER_LINK_RECEPTIONIST: RockTunnelPokecenterLinkReceptionistText: cable club receptionist (PC: link is on Pokecenter 2F)
  - `npc_script` ROCKTUNNELPOKECENTER_CHANSEY: RockTunnelPokecenterChanseyText: callfar PokecenterChanseyText
  - `hidden_event` hidden (0,4): PrintBenchGuyText SPRITE_FACING_LEFT
- **RocketHideoutB2F**
  - `spinner` spinner tiles: Yellow spinner arrows are map-script driven; tiles are plain floor in the GEN1 tilesets
  - `map_script` 2 script states: DEFAULT, PLAYER_SPINNING
- **RocketHideoutB3F**
  - `spinner` spinner tiles: Yellow spinner arrows are map-script driven; tiles are plain floor in the GEN1 tilesets
  - `map_script` 2 script states: DEFAULT, PLAYER_SPINNING
- **RocketHideoutB4F**
  - `trainer_script` ROCKETHIDEOUTB4F_GIOVANNI: OPP_GIOVANNI #1 (GIOVANNI, GIOVANNI_HIDEOUT); RocketHideoutB4FGiovanniText: checks EVENT_BEAT_ROCKET_HIDEOUT_GIOVANNI; jp .beat_giovanni; text .ImpressedYouGotHereText; text .WhatCannotBeText; call SaveEndBattleTextPointers; call EngageMapTrainer; call InitBattleEnemyParameters; text RocketHide…
  - `map_script` 12 script states: DEFAULT, BEAT_GIOVANNI, SCRIPT4, SCRIPT5, SCRIPT6, SCRIPT7, SCRIPT8, SCRIPT9, SCRIPT10, SCRIPT11, SCRIPT12, SCRIPT13
- **RocketHideoutElevator**
  - `bg_script` bg TEXT_ROCKETHIDEOUTELEVATOR (1,1): RocketHideoutElevatorText: checks bag for ?; call RocketHideoutElevatorScript; predef DisplayElevatorFloorMenu; text .AppearsToNeedKeyText; text _RocketHideoutElevatorAppearsToNeedKeyText
  - `elevator` elevator: Yellow elevator menu script sets the warp destination; port to PC elevator (elevfloor tables)
- **Route1**
  - `npc_script` ROUTE1_YOUNGSTER1: Route1Youngster1Text: farcall Route1PrintYoungster1Text; text .MartSampleText; gives POTION, 1; text .GotPotionText; text .NoRoomText; text .AlsoGotPokeballsText; text _Route1Youngster1MartSampleText; text _Route1Youngster1GotPotionText; tex…
  - `cut_tree` 26 block(s): candidate cut-tree blocks (Yellow CutTreeBlockSwaps ids; most are scenery) at block coords (5,3) (6,3) (7,3) (8,3) (5,4) (6,4) (7,4) (8,4) (7,6) (8,6) (7,7) (8,7) (6,11) (7,11) (6,12) (7,12) (3,14) (4,14) (7,14) (8,14) (2,15) (3,15) (6,15) (7,15) (5,16) (5,17); PC needs cuttree_event objects + cut block variants
- **Route10**
  - `cut_tree` 35 block(s): candidate cut-tree blocks (Yellow CutTreeBlockSwaps ids; most are scenery) at block coords (2,3) (3,3) (4,3) (5,3) (6,3) (2,4) (3,4) (4,4) (5,4) (6,4) (1,7) (2,7) (3,7) (4,9) (4,10) (4,11) (4,12) (1,15) (2,15) (3,15) (4,15) (5,15) (1,24) (2,24) (3,24) (4,24) (5,24) (6,24) (7,24) (8,24) (3,29) (4,29) (1,32) (2,32) (3,32); PC needs cuttree_event objects + cut block variants
- **Route11**
  - `cut_tree` 92 block(s): candidate cut-tree blocks (Yellow CutTreeBlockSwaps ids; most are scenery) at block coords (12,0) (13,0) (14,0) (21,0) (22,0) (2,1) (6,1) (7,1) (8,1) (9,1) (10,1) (12,1) (13,1) (14,1) (16,1) (17,1) (18,1) (19,1) (21,1) (22,1) (6,2) (7,2) (8,2) (9,2) (10,2) (12,2) (13,2) (14,2) (16,2) (17,2) (18,2) (19,2) (20,2) (21,2) (22,2) (6,3) (7,3) (12,3) (13,3) (14,3) (19,3) (20,3) (21,3) (22,3) (6,4) (7,4) (9,4) (10,4) (12,4) (13,4) (14,4) (16,4) (17,4) (19,4) (20,4) (21,4) (9,5) (10,5) (16,5) (17,5) (19,5) (20,5) (21,5) (5,6) (6,6) (7,6) (8,6) (9,6) (10,6) (11,6) (12,6) (13,6) (14,6) (16,6) (17,6) (19,6) (20,6) (21,6) (6,7) (7,7) (8,7) (9,7) (10,7) (11,7) (12,7) (13,7) (14,7) (19,7) (20,7) (21,7) (16,8) (17,8); PC needs cuttree_event objects + cut block variants
- **Route11Gate2F**
  - `npc_script` ROUTE11GATE2F_YOUNGSTER: Route11Gate2FYoungsterText: predef DoInGameTradeDialogue
  - `npc_script` ROUTE11GATE2F_OAKS_AIDE: Route11Gate2FOaksAideText: checks EVENT_GOT_ITEMFINDER; call GetItemName; call CopyData; predef OaksAideScript; sets EVENT_GOT_ITEMFINDER; text .ItemfinderDescriptionText; text _Route11Gate2FOaksAideItemfinderDescriptionText
  - `bg_script` bg TEXT_ROUTE11GATE2F_LEFT_BINOCULARS (1,2): Route11Gate2FLeftBinocularsText: jp GateUpstairsScript_PrintIfFacingUp; checks EVENT_BEAT_ROUTE12_SNORLAX; text .SnorlaxText; text .NoSnorlaxText; text _Route11Gate2FLeftBinocularsSnorlaxText; text _Route11Gate2FLeftBinocularsNoSnorlaxText
  - `bg_script` bg TEXT_ROUTE11GATE2F_RIGHT_BINOCULARS (6,2): Route11Gate2FRightBinocularsText: text .Text; jp GateUpstairsScript_PrintIfFacingUp; text _Route11Gate2FRightBinocularsText
- **Route12**
  - `cut_tree` 10 block(s): candidate cut-tree blocks (Yellow CutTreeBlockSwaps ids; most are scenery) at block coords (3,44) (4,49) (2,50) (3,50) (2,51) (3,51) (2,52) (3,52) (2,53) (3,53); PC needs cuttree_event objects + cut block variants
  - `map_script` 2 script states: DEFAULT, SNORLAX_POST_BATTLE
- **Route12Gate2F**
  - `npc_script` ROUTE12GATE2F_BRUNETTE_GIRL: Route12Gate2FBrunetteGirlText: checks EVENT_GOT_TM39; text .YouCanHaveThisText; gives TM_SWIFT, 1; text .ReceivedTM39Text; sets EVENT_GOT_TM39; text .TM39NoRoomText; text .TM39ExplanationText; text _Route12Gate2FBrunetteGirlYouCanHaveThisText; text _…
  - `bg_script` bg TEXT_ROUTE12GATE2F_LEFT_BINOCULARS (1,2): Route12Gate2FLeftBinocularsText: text .Text; jp GateUpstairsScript_PrintIfFacingUp; text _Route12Gate2FLeftBinocularsText
  - `bg_script` bg TEXT_ROUTE12GATE2F_RIGHT_BINOCULARS (6,2): Route12Gate2FRightBinocularsText: text .Text; jp GateUpstairsScript_PrintIfFacingUp; text _Route12Gate2FRightBinocularsText
- **Route12SuperRodHouse**
  - `npc_script` ROUTE12SUPERRODHOUSE_FISHING_GURU: Route12SuperRodHouseFishingGuruText: text .DoYouLikeToFishText; yes/no; gives SUPER_ROD, 1; text .ReceivedSuperRodText; text .NoRoomText; text .ThatsDisappointingText; text .TryFishingText; text _Route12SuperRodHouseFishingGuruDoYouLikeToFishText; text _Ro…
- **Route13**
  - `cut_tree` 11 block(s): candidate cut-tree blocks (Yellow CutTreeBlockSwaps ids; most are scenery) at block coords (17,2) (19,2) (20,2) (21,2) (22,2) (23,2) (19,3) (20,3) (21,3) (22,3) (23,3); PC needs cuttree_event objects + cut block variants
- **Route14**
  - `cut_tree` 12 block(s): candidate cut-tree blocks (Yellow CutTreeBlockSwaps ids; most are scenery) at block coords (2,9) (3,9) (4,9) (2,10) (3,10) (4,10) (2,11) (3,11) (4,11) (2,13) (5,16) (1,21); PC needs cuttree_event objects + cut block variants
- **Route15**
  - `trainer_script` ROUTE15_COOLTRAINER_F1: OPP_JR_TRAINER_F #20 (JR_TRAINER_F, JR_TRAINER_F_WENDY); Route15CooltrainerF1Text: code (no recognisable calls)
  - `trainer_script` ROUTE15_COOLTRAINER_F2: OPP_JR_TRAINER_F #21 (JR_TRAINER_F, YOKO); Route15CooltrainerF2Text: code (no recognisable calls)
  - `trainer_script` ROUTE15_COOLTRAINER_M1: OPP_BIRD_KEEPER #6 (BIRD_KEEPER, BIRD_KEEPER_EDDIE); Route15CooltrainerM1Text: code (no recognisable calls)
  - `trainer_script` ROUTE15_COOLTRAINER_M2: OPP_BIRD_KEEPER #7 (BIRD_KEEPER, BIRD_KEEPER_GREG); Route15CooltrainerM2Text: code (no recognisable calls)
  - `trainer_script` ROUTE15_BEAUTY1: OPP_BEAUTY #9 (BEAUTY, BEAUTY_KIM); Route15Beauty1Text: code (no recognisable calls)
  - `trainer_script` ROUTE15_BEAUTY2: OPP_BEAUTY #10 (BEAUTY, LOLA); Route15Beauty2Text: code (no recognisable calls)
  - `trainer_script` ROUTE15_BIKER1: OPP_BIKER #3 (BIKER, BIKER_GENE); Route15Biker1Text: code (no recognisable calls)
  - `trainer_script` ROUTE15_BIKER2: OPP_BIKER #4 (BIKER, BIKER_ANDY); Route15Biker2Text: code (no recognisable calls)
  - `trainer_script` ROUTE15_COOLTRAINER_F3: OPP_JR_TRAINER_F #22 (JR_TRAINER_F, ZOE); Route15CooltrainerF3Text: code (no recognisable calls)
  - `trainer_script` ROUTE15_COOLTRAINER_F4: OPP_JR_TRAINER_F #23 (JR_TRAINER_F, JR_TRAINER_F_AMY); Route15CooltrainerF4Text: code (no recognisable calls)
  - `cut_tree` 11 block(s): candidate cut-tree blocks (Yellow CutTreeBlockSwaps ids; most are scenery) at block coords (9,4) (10,4) (11,4) (15,4) (16,4) (17,4) (23,4) (24,4) (26,4) (27,4) (28,4); PC needs cuttree_event objects + cut block variants
- **Route15Gate2F**
  - `npc_script` ROUTE15GATE2F_OAKS_AIDE: Route15Gate2FOaksAideText: checks EVENT_GOT_EXP_ALL; call GetItemName; call CopyData; predef OaksAideScript; sets EVENT_GOT_EXP_ALL; text .ExpAllText; text _Route15Gate2FOaksAideExpAllText
  - `bg_script` bg TEXT_ROUTE15GATE2F_BINOCULARS (6,2): Route15Gate2FBinocularsText: text .Text; jp GateUpstairsScript_PrintIfFacingUp; text _Route15Gate2FBinocularsText
  - `hidden_event` hidden (1,2): Route15GateLeftBinoculars SPRITE_FACING_UP
- **Route16**
  - `cut_tree` 9 block(s): candidate cut-tree blocks (Yellow CutTreeBlockSwaps ids; most are scenery) at block coords (14,1) (15,1) (16,1) (17,1) (14,2) (15,2) (16,2) (17,2) (17,4); PC needs cuttree_event objects + cut block variants
  - `map_script` 2 script states: DEFAULT, SNORLAX_POST_BATTLE
- **Route16FlyHouse**
  - `npc_script` ROUTE16FLYHOUSE_BRUNETTE_GIRL: Route16FlyHouseBrunetteGirlText: checks EVENT_GOT_HM02; text .HM02ExplanationText; text .Text; gives HM_FLY, 1; sets EVENT_GOT_HM02; text .ReceivedHM02Text; text .HM02NoRoomText; text _Route16FlyHouseBrunetteGirlText; text _Route16FlyHouseBrunetteGirlR…
  - `npc_script` ROUTE16FLYHOUSE_FEAROW: Route16FlyHouseFearowText: text .Text; call PlayCry; call WaitForSoundToFinish; text _Route16FlyHouseFearowText
- **Route16Gate1F**
  - `npc_script` ROUTE16GATE1F_GUARD: Route16Gate1FGuardText: call Route16Gate1FIsBicycleInBagScript; text .CyclingRoadExplanationText; text .NoPedestriansAllowedText; text _Route16Gate1FGuardNoPedestriansAllowedText; text _Route16Gate1FGuardCyclingRoadExplanationText
  - `map_script` 4 script states: DEFAULT, PLAYER_MOVING_UP, GUARD, PLAYER_MOVING_RIGHT
  - `coord_trigger` 4 coords: (4,7) (4,8) (4,9) (4,10)
- **Route16Gate2F**
  - `bg_script` bg TEXT_ROUTE16GATE2F_LEFT_BINOCULARS (1,2): Route16Gate2FLeftBinocularsText: text .Text; jp GateUpstairsScript_PrintIfFacingUp; text _Route16Gate2FLeftBinocularsText
  - `bg_script` bg TEXT_ROUTE16GATE2F_RIGHT_BINOCULARS (6,2): Route16Gate2FRightBinocularsText: text .Text; jp GateUpstairsScript_PrintIfFacingUp; text _Route16Gate2FRightBinocularsText
- **Route17**
  - `cut_tree` 18 block(s): candidate cut-tree blocks (Yellow CutTreeBlockSwaps ids; most are scenery) at block coords (6,4) (7,4) (8,4) (6,5) (7,5) (8,5) (6,6) (7,6) (8,6) (6,7) (7,7) (8,7) (6,8) (7,8) (8,8) (6,9) (7,9) (8,9); PC needs cuttree_event objects + cut block variants
- **Route18**
  - `cut_tree` 6 block(s): candidate cut-tree blocks (Yellow CutTreeBlockSwaps ids; most are scenery) at block coords (18,6) (19,6) (20,6) (18,7) (19,7) (20,7); PC needs cuttree_event objects + cut block variants
- **Route18Gate1F**
  - `npc_script` ROUTE18GATE1F_GUARD: Route18Gate1FGuardText: call Route16Gate1FIsBicycleInBagScript; text .CyclingRoadUphillText; text .YouNeedABicycleText; text _Route18Gate1FGuardYouNeedABicycleText; text _Route18Gate1FGuardCyclingRoadUphillText
  - `map_script` 4 script states: DEFAULT, PLAYER_MOVING_UP, GUARD, PLAYER_MOVING_RIGHT
  - `coord_trigger` 4 coords: (4,3) (4,4) (4,5) (4,6)
- **Route18Gate2F**
  - `npc_script` ROUTE18GATE2F_COOK: Route18Gate2FCookText: predef DoInGameTradeDialogue
  - `bg_script` bg TEXT_ROUTE18GATE2F_LEFT_BINOCULARS (1,2): Route18Gate2FLeftBinocularsText: text .Text; jp GateUpstairsScript_PrintIfFacingUp; text _Route18Gate2FLeftBinocularsText
  - `bg_script` bg TEXT_ROUTE18GATE2F_RIGHT_BINOCULARS (6,2): Route18Gate2FRightBinocularsText: text .Text; jp GateUpstairsScript_PrintIfFacingUp; text _Route18Gate2FRightBinocularsText
- **Route19**
  - `trainer_script` ROUTE19_COOLTRAINER_M1: OPP_SWIMMER #2 (SWIMMERM, TUCKER); Route19CooltrainerM1Text: code (no recognisable calls)
  - `trainer_script` ROUTE19_COOLTRAINER_M2: OPP_SWIMMER #3 (SWIMMERM, JEROME); Route19CooltrainerM2Text: code (no recognisable calls)
  - `trainer_script` ROUTE19_SWIMMER1: OPP_SWIMMER #4 (SWIMMERM, HAROLD); Route19Swimmer1Text: code (no recognisable calls)
  - `trainer_script` ROUTE19_SWIMMER2: OPP_SWIMMER #5 (SWIMMERM, SWIMMERM_PAUL); Route19Swimmer2Text: code (no recognisable calls)
  - `trainer_script` ROUTE19_SWIMMER3: OPP_SWIMMER #6 (SWIMMERM, SWIMMERM_QUINN); Route19Swimmer3Text: code (no recognisable calls)
  - `trainer_script` ROUTE19_SWIMMER4: OPP_SWIMMER #7 (SWIMMERM, SWIMMERM_RAY); Route19Swimmer4Text: code (no recognisable calls)
  - `trainer_script` ROUTE19_SWIMMER5: OPP_BEAUTY #12 (BEAUTY, NELL); Route19Swimmer5Text: code (no recognisable calls)
  - `trainer_script` ROUTE19_SWIMMER6: OPP_BEAUTY #13 (BEAUTY, OPAL); Route19Swimmer6Text: code (no recognisable calls)
  - `trainer_script` ROUTE19_SWIMMER7: OPP_SWIMMER #8 (SWIMMERM, SWIMMERM_REED); Route19Swimmer7Text: code (no recognisable calls)
  - `trainer_script` ROUTE19_SWIMMER8: OPP_BEAUTY #14 (BEAUTY, PEG); Route19Swimmer8Text: code (no recognisable calls)
- **Route2**
  - `cut_tree` 29 block(s): candidate cut-tree blocks (Yellow CutTreeBlockSwaps ids; most are scenery) at block coords (0,1) (1,1) (2,1) (3,1) (0,2) (1,2) (2,2) (3,2) (0,3) (1,3) (2,3) (3,3) (6,3) (7,3) (2,5) (0,10) (2,10) (3,10) (7,11) (2,19) (2,24) (3,24) (4,24) (2,25) (3,25) (4,25) (6,26) (6,30) (6,34); PC needs cuttree_event objects + cut block variants
- **Route20**
  - `cut_tree` 2 block(s): candidate cut-tree blocks (Yellow CutTreeBlockSwaps ids; most are scenery) at block coords (24,1) (29,3); PC needs cuttree_event objects + cut block variants
- **Route21**
  - `cut_tree` 9 block(s): candidate cut-tree blocks (Yellow CutTreeBlockSwaps ids; most are scenery) at block coords (4,2) (5,2) (6,2) (4,3) (5,3) (6,3) (4,4) (5,4) (6,4); PC needs cuttree_event objects + cut block variants
- **Route22**
  - `npc_script` ROUTE22_RIVAL1: Route22Rival1Text: farcall Route22PrintRival1Text; checks EVENT_BEAT_ROUTE22_RIVAL_1ST_BATTLE
  - `npc_script` ROUTE22_RIVAL2: Route22Rival2Text: farcall Route22PrintRival2Text; checks EVENT_BEAT_ROUTE22_RIVAL_2ND_BATTLE
  - `cut_tree` 28 block(s): candidate cut-tree blocks (Yellow CutTreeBlockSwaps ids; most are scenery) at block coords (8,4) (9,4) (10,4) (15,4) (16,4) (8,5) (9,5) (10,5) (15,5) (16,5) (1,8) (2,8) (3,8) (4,8) (5,8) (6,8) (7,8) (8,8) (9,8) (10,8) (11,8) (12,8) (13,8) (14,8) (15,8) (16,8) (17,8) (18,8); PC needs cuttree_event objects + cut block variants
  - `map_script` 8 script states: DEFAULT, RIVAL1_START_BATTLE, RIVAL1_AFTER_BATTLE, RIVAL1_EXIT, RIVAL2_START_BATTLE, RIVAL2_AFTER_BATTLE, RIVAL2_EXIT, NOOP
  - `coord_trigger` 2 coords: (29,4) (29,5)
- **Route22Gate**
  - `npc_script` ROUTE22GATE_GUARD: Route22GateGuardText: text Route22GateGuardNoBoulderbadgeText; call Route22GateMovePlayerDownScript; text Route22GateGuardGoRightAheadText
  - `map_script` 3 script states: DEFAULT, PLAYER_MOVING, NOOP
  - `coord_trigger` 2 coords: (4,2) (5,2)
- **Route23**
  - `npc_script` ROUTE23_GUARD1: Route23Guard1Text: call Route23CheckForBadgeScript
  - `npc_script` ROUTE23_GUARD2: Route23Guard2Text: call Route23CheckForBadgeScript
  - `npc_script` ROUTE23_SWIMMER1: Route23Swimmer1Text: call Route23CheckForBadgeScript
  - `npc_script` ROUTE23_SWIMMER2: Route23Swimmer2Text: call Route23CheckForBadgeScript
  - `npc_script` ROUTE23_GUARD3: Route23Guard3Text: call Route23CheckForBadgeScript
  - `npc_script` ROUTE23_GUARD4: Route23Guard4Text: call Route23CheckForBadgeScript
  - `npc_script` ROUTE23_GUARD5: Route23Guard5Text: call Route23CheckForBadgeScript
  - `map_script` 3 script states: DEFAULT, PLAYER_MOVING, RESET_TO_DEFAULT
- **Route24**
  - `trainer_script` ROUTE24_COOLTRAINER_M1: OPP_ROCKET #6 (GRUNTM, GRUNT); Route24CooltrainerM1Text: resets EVENT_NUGGET_REWARD_AVAILABLE; checks EVENT_GOT_NUGGET; text .YouBeatOurContestText; gives NUGGET, 1; sets EVENT_GOT_NUGGET; text .ReceivedNuggetText; text .JoinTeamRocketText; text .DefeatedText; call SaveEndBat…
  - `npc_script` ROUTE24_COOLTRAINER_M4: Route24CooltrainerM4Text: checks EVENT_GOT_CHARMANDER_ON_ROUTE_24; yes/no; call GetMonName; gives mon CHARMANDER, 10; call WaitForTextScrollButtonPress; sets EVENT_GOT_CHARMANDER_ON_ROUTE_24
  - `cut_tree` 8 block(s): candidate cut-tree blocks (Yellow CutTreeBlockSwaps ids; most are scenery) at block coords (9,6) (2,9) (2,10) (2,11) (2,12) (2,13) (2,14) (2,15); PC needs cuttree_event objects + cut block variants
  - `map_script` 3 script states: DEFAULT, AFTER_ROCKET_BATTLE, PLAYER_MOVING
  - `coord_trigger` 1 coords: (10,15)
- **Route25**
  - `cut_tree` 23 block(s): candidate cut-tree blocks (Yellow CutTreeBlockSwaps ids; most are scenery) at block coords (13,1) (22,1) (23,1) (1,2) (2,2) (3,2) (0,6) (1,6) (2,6) (3,6) (4,6) (5,6) (6,6) (7,6) (8,6) (9,6) (10,6) (11,6) (12,6) (13,6) (14,6) (15,6) (16,6); PC needs cuttree_event objects + cut block variants
- **Route2Gate**
  - `npc_script` ROUTE2GATE_OAKS_AIDE: Route2GateOaksAideText: checks EVENT_GOT_HM05; call GetItemName; call CopyData; predef OaksAideScript; sets EVENT_GOT_HM05; text .FlashExplanationText; text _Route2GateOaksAideFlashExplanationText
- **Route2TradeHouse**
  - `npc_script` ROUTE2TRADEHOUSE_GAMEBOY_KID: Route2TradeHouseGameboyKidText: predef DoInGameTradeDialogue
- **Route3**
  - `cut_tree` 47 block(s): candidate cut-tree blocks (Yellow CutTreeBlockSwaps ids; most are scenery) at block coords (31,2) (20,3) (30,4) (31,4) (32,4) (12,5) (13,5) (14,5) (15,5) (16,5) (17,5) (18,5) (29,5) (30,5) (31,5) (32,5) (0,6) (1,6) (2,6) (3,6) (12,6) (13,6) (14,6) (15,6) (16,6) (17,6) (18,6) (29,6) (30,6) (31,6) (32,6) (6,7) (7,7) (8,7) (9,7) (10,7) (11,7) (23,7) (24,7) (25,7) (26,7) (27,7) (28,7) (29,7) (30,7) (31,7) (32,7); PC needs cuttree_event objects + cut block variants
- **Route4**
  - `cut_tree` 46 block(s): candidate cut-tree blocks (Yellow CutTreeBlockSwaps ids; most are scenery) at block coords (32,5) (33,5) (34,5) (35,5) (36,5) (12,6) (13,6) (14,6) (15,6) (16,6) (17,6) (18,6) (19,6) (32,6) (33,6) (34,6) (35,6) (36,6) (32,7) (33,7) (34,7) (35,7) (36,7) (8,8) (9,8) (21,8) (22,8) (23,8) (24,8) (25,8) (26,8) (27,8) (28,8) (29,8) (30,8) (31,8) (32,8) (33,8) (34,8) (35,8) (36,8) (37,8) (38,8) (39,8) (40,8) (41,8); PC needs cuttree_event objects + cut block variants
- **Route5**
  - `cut_tree` 12 block(s): candidate cut-tree blocks (Yellow CutTreeBlockSwaps ids; most are scenery) at block coords (3,2) (4,2) (5,2) (6,2) (3,4) (4,4) (5,4) (6,4) (3,6) (4,6) (5,6) (6,6); PC needs cuttree_event objects + cut block variants
- **Route5Gate**
  - `npc_script` ROUTE5GATE_GUARD: SaffronGateGuardText: farcall RemoveGuardDrink; text SaffronGateGuardGeeImThirstyText; call Route5GateMovePlayerUpScript; text SaffronGateGuardGiveDrinkText; text SaffronGateGuardThanksForTheDrinkText
  - `map_script` 2 script states: DEFAULT, PLAYER_MOVING
  - `coord_trigger` 2 coords: (3,3) (4,3)
- **Route6**
  - `cut_tree` 45 block(s): candidate cut-tree blocks (Yellow CutTreeBlockSwaps ids; most are scenery) at block coords (0,7) (1,7) (3,7) (4,7) (5,7) (6,7) (0,8) (1,8) (3,8) (4,8) (5,8) (6,8) (7,8) (8,8) (9,8) (0,9) (1,9) (3,9) (4,9) (5,9) (6,9) (7,9) (8,9) (9,9) (0,10) (1,10) (9,10) (0,11) (1,11) (2,11) (3,11) (4,11) (5,11) (6,11) (7,11) (9,11) (7,12) (9,12) (7,13) (9,13) (9,14) (6,15) (7,15) (8,15) (9,15); PC needs cuttree_event objects + cut block variants
- **Route6Gate**
  - `npc_script` ROUTE6GATE_GUARD: SaffronGateGuardText: farcall RemoveGuardDrink; text SaffronGateGuardGeeImThirstyText; call Route5GateMovePlayerUpScript; text SaffronGateGuardGiveDrinkText; text SaffronGateGuardThanksForTheDrinkText
  - `map_script` 2 script states: DEFAULT, PLAYER_MOVING
  - `coord_trigger` 2 coords: (3,2) (4,2)
- **Route7**
  - `cut_tree` 7 block(s): candidate cut-tree blocks (Yellow CutTreeBlockSwaps ids; most are scenery) at block coords (4,1) (5,1) (6,1) (7,1) (4,2) (5,2) (6,2); PC needs cuttree_event objects + cut block variants
- **Route7Gate**
  - `npc_script` ROUTE7GATE_GUARD: SaffronGateGuardText: farcall RemoveGuardDrink; text SaffronGateGuardGeeImThirstyText; call Route5GateMovePlayerUpScript; text SaffronGateGuardGiveDrinkText; text SaffronGateGuardThanksForTheDrinkText
  - `map_script` 2 script states: DEFAULT, PLAYER_MOVING
  - `coord_trigger` 2 coords: (3,3) (3,4)
- **Route8**
  - `cut_tree` 36 block(s): candidate cut-tree blocks (Yellow CutTreeBlockSwaps ids; most are scenery) at block coords (16,4) (17,4) (18,4) (16,5) (17,5) (18,5) (20,5) (14,6) (16,6) (17,6) (18,6) (3,8) (4,8) (5,8) (6,8) (7,8) (8,8) (9,8) (10,8) (11,8) (12,8) (13,8) (14,8) (15,8) (16,8) (17,8) (18,8) (19,8) (20,8) (21,8) (22,8) (23,8) (24,8) (25,8) (26,8) (27,8); PC needs cuttree_event objects + cut block variants
- **Route8Gate**
  - `npc_script` ROUTE8GATE_GUARD: SaffronGateGuardText: farcall RemoveGuardDrink; text SaffronGateGuardGeeImThirstyText; call Route5GateMovePlayerUpScript; text SaffronGateGuardGiveDrinkText; text SaffronGateGuardThanksForTheDrinkText
  - `map_script` 2 script states: DEFAULT, PLAYER_MOVING
  - `coord_trigger` 2 coords: (2,3) (2,4)
- **Route9**
  - `trainer_script` ROUTE9_COOLTRAINER_F1: OPP_JR_TRAINER_F #5 (JR_TRAINER_F, JR_TRAINER_F_IRIS); Route9CooltrainerF1Text: code (no recognisable calls)
  - `trainer_script` ROUTE9_COOLTRAINER_M1: OPP_YOUNGSTER #14 (YOUNGSTER, DREW); Route9AJText: code (no recognisable calls)
  - `trainer_script` ROUTE9_COOLTRAINER_M2: OPP_JR_TRAINER_M #8 (JR_TRAINER_M, JR_TRAINER_M_DEREK); Route9CooltrainerM2Text: code (no recognisable calls)
  - `trainer_script` ROUTE9_COOLTRAINER_F2: OPP_JR_TRAINER_F #6 (JR_TRAINER_F, RELI); Route9CooltrainerF2Text: code (no recognisable calls)
  - `trainer_script` ROUTE9_HIKER1: OPP_HIKER #11 (HIKER, EOIN); Route9Hiker1Text: code (no recognisable calls)
  - `trainer_script` ROUTE9_HIKER2: OPP_HIKER #6 (HIKER, CLARKE); Route9Hiker2Text: code (no recognisable calls)
  - `trainer_script` ROUTE9_YOUNGSTER1: OPP_BUG_CATCHER #13 (BUG_CATCHER, RICK); Route9Youngster1Text: code (no recognisable calls)
  - `trainer_script` ROUTE9_HIKER3: OPP_HIKER #5 (HIKER, HIKER_DREW); Route9Hiker3Text: code (no recognisable calls)
  - `trainer_script` ROUTE9_YOUNGSTER2: OPP_BUG_CATCHER #14 (BUG_CATCHER, BUG_CATCHER_DOUG); Route9Youngster2Text: code (no recognisable calls)
  - `cut_tree` 35 block(s): candidate cut-tree blocks (Yellow CutTreeBlockSwaps ids; most are scenery) at block coords (3,1) (4,1) (5,1) (6,1) (7,1) (15,1) (16,1) (3,2) (4,2) (5,2) (6,2) (7,2) (2,4) (28,5) (29,5) (5,8) (6,8) (7,8) (8,8) (9,8) (10,8) (11,8) (14,8) (15,8) (16,8) (17,8) (18,8) (19,8) (20,8) (21,8) (22,8) (23,8) (24,8) (25,8) (26,8); PC needs cuttree_event objects + cut block variants
- **SSAnne1FRooms**
  - `npc_script` SSANNE1FROOMS_WIGGLYTUFF: SSAnne1FRoomsWigglytuffText: text _SSAnne1FRoomsWigglytuffText; call PlayCry
- **SSAnne2F**
  - `trainer_script` SSANNE2F_RIVAL: OPP_RIVAL1 #1 (BLUE_RIVAL1, RIVAL1_OAKS_LAB); SSAnne2FRivalText: text .Text; text SSAnne2FRivalDefeatedText; call SaveEndBattleTextPointers; text _SSAnne2FRivalText
  - `map_script` 5 script states: DEFAULT, RIVAL_START_BATTLE, RIVAL_AFTER_BATTLE, RIVAL_EXIT, NOOP
  - `coord_trigger` 2 coords: (36,8) (37,8)
- **SSAnne2FRooms**
  - `npc_script` SSANNE2FROOMS_GENTLEMAN3: SSAnne2FRoomsGentleman3Text: call SaveScreenTilesToBuffer1; text .Text; call LoadScreenTilesFromBuffer1; call DisplayPokedex; text _SSAnne2FRoomsGentleman3Text
- **SSAnneB1FRooms**
  - `npc_script` SSANNEB1FROOMS_MACHOKE: SSAnneB1FRoomsMachokeText: text _SSAnneB1FRoomsMachokeText; call PlayCry
- **SSAnneCaptainsRoom**
  - `npc_script` SSANNECAPTAINSROOM_CAPTAIN: SSAnneCaptainsRoomCaptainText: checks EVENT_GOT_HM01; text SSAnneCaptainsRoomRubCaptainsBackText; text SSAnneCaptainsRoomCaptainIFeelMuchBetterText; gives HM_CUT, 1; text SSAnneCaptainsRoomCaptainReceivedHM01Text; sets EVENT_GOT_HM01; text SSAnneCapt…
- **SSAnneKitchen**
  - `npc_script` SSANNEKITCHEN_COOK7: SSAnneKitchenCook7Text: text .MainCourseIsText; text .SalmonDuSaladText; text .EelsAuBarbecueText; text .PrimeBeefSteakText; text _SSAnneKitchenCook7MainCourseIsText; text SSAnneKitchenCook7SalmonDuSaladText; text SSAnneKitchenCook7EelsAuBarbe…
- **SafariZoneGate**
  - `npc_script` SAFARIZONEGATE_SAFARI_ZONE_WORKER2: SafariZoneGateSafariZoneWorker2Text: callfar SafariZoneGatePrintSafariZoneWorker2Text; text .FirstTimeHereText; yes/no; text .YoureARegularHereText; text .SafariZoneExplanationText; text _SafariZoneGateSafariZoneWorker2FirstTimeHereText; text _SafariZoneGa…
  - `map_script` 7 script states: DEFAULT, PLAYER_MOVING_RIGHT, WOULD_YOU_LIKE_TO_JOIN, PLAYER_MOVING, PLAYER_MOVING_DOWN, LEAVING_SAFARI, SET_SCRIPT_AFTER_MOVE
  - `coord_trigger` 2 coords: (3,2) (4,2)
- **SafariZoneSecretHouse**
  - `npc_script` SAFARIZONESECRETHOUSE_FISHING_GURU: SafariZoneSecretHouseFishingGuruText: checks EVENT_GOT_HM03; text .YouHaveWonText; gives HM_SURF, 1; text .ReceivedHM03Text; sets EVENT_GOT_HM03; text .HM03NoRoomText; text .HM03ExplanationText; text _SafariZoneSecretHouseFishingGuruYouHaveWonText; text _Sa…
- **SafariZoneWest**
  - `missing_item` SAFARIZONEWEST_GOLD_TEETH: item ball GOLD_TEETH: PC lacks this key item
- **SaffronCity**
  - `cut_tree` 4 block(s): candidate cut-tree blocks (Yellow CutTreeBlockSwaps ids; most are scenery) at block coords (3,2) (4,2) (6,5) (7,5); PC needs cuttree_event objects + cut block variants
- **SaffronGym**
  - `trainer_script` SAFFRONGYM_SABRINA: OPP_SABRINA #1 (SABRINA, 1); SaffronGymSabrinaText: checks EVENT_BEAT_SABRINA; checks EVENT_GOT_TM46; call SaffronGymSabrinaReceiveTM46Script; call DisableWaitingAfterTextDisplay; text .PostBattleAdviceText; text .Text; text .ReceivedMarshBadgeText; call SaveEndBattleTex…
  - `npc_script` SAFFRONGYM_GYM_GUIDE: SaffronGymGymGuideText: checks EVENT_BEAT_SABRINA; text .ChampInMakingText; text .BeatSabrinaText; text _SaffronGymGuideChampInMakingText; text _SaffronGymGuideBeatSabrinaText
  - `hidden_event` hidden (9,15): GymStatues SPRITE_FACING_UP
  - `map_script` 1 script states: SABRINA_POST_BATTLE
- **SaffronPidgeyHouse**
  - `npc_script` SAFFRONPIDGEYHOUSE_PIDGEY: SaffronPidgeyHousePidgeyText: text _SaffronPidgeyHousePidgeyText; call PlayCry
- **SaffronPokecenter**
  - `npc_script` SAFFRONPOKECENTER_LINK_RECEPTIONIST: SaffronPokecenterLinkReceptionistText: cable club receptionist (PC: link is on Pokecenter 2F)
  - `npc_script` SAFFRONPOKECENTER_CHANSEY: SaffronPokecenterChanseyText: callfar PokecenterChanseyText
  - `hidden_event` hidden (0,4): PrintBenchGuyText SPRITE_FACING_UP
- **SeafoamIslands1F**
  - `coord_trigger` 2 coords: (17,6) (24,6)
- **SeafoamIslandsB1F**
  - `coord_trigger` 2 coords: (18,6) (23,6)
- **SeafoamIslandsB2F**
  - `coord_trigger` 2 coords: (19,6) (22,6)
- **SeafoamIslandsB3F**
  - `water_warp` current warps: warps on water squares (currents): PC collision cannot trigger them; use coord events
  - `map_script` 4 script states: DEFAULT, OBJECT_MOVING1, MOVE_OBJECT, OBJECT_MOVING2
  - `coord_trigger` 2 coords: (3,16) (6,16)
- **SeafoamIslandsB4F**
  - `water_warp` current warps: warps on water squares (currents): PC collision cannot trigger them; use coord events
  - `map_script` 5 script states: DEFAULT, OBJECT_MOVING1, MOVE_OBJECT, OBJECT_MOVING2, OBJECT_MOVING3
  - `coord_trigger` 6 coords: (20,17) (21,17) (20,16) (21,16) (4,14) (5,14)
- **SilphCo10F**
  - `npc_script` SILPHCO10F_SILPH_WORKER_F: SilphCo10FSilphWorkerFText: checks EVENT_BEAT_SILPH_CO_GIOVANNI; text .QuietAboutMyCryingText; text .ImScaredText; text _SilphCo10FSilphWorkerFImScaredText; text _SilphCo10FSilphWorkerFQuietAboutMyCryingText
  - `coord_trigger` 1 coords: (5,4)
- **SilphCo11F**
  - `npc_script` SILPHCO11F_SILPH_PRESIDENT: SilphCo11FSilphPresidentText: checks EVENT_GOT_MASTER_BALL; jp .got_item; text .Text; gives MASTER_BALL, 1; text .ReceivedMasterBallText; sets EVENT_GOT_MASTER_BALL; text .NoRoomText; text .MasterBallDescriptionText; text _SilphCo11FSilphPresidentTe…
  - `trainer_script` SILPHCO11F_GIOVANNI: OPP_GIOVANNI #2 (GIOVANNI, GIOVANNI_SILPH); SilphCo11FGiovanniText: text _SilphCo11FGiovanniText
  - `npc_script` SILPHCO11F_JAMES: SilphCo11FJessieJamesText: text _SilphCoJessieJamesText1; predef EmotionBubble
  - `npc_script` SILPHCO11F_JESSIE: SilphCo11FJessieJamesText: text _SilphCoJessieJamesText1; predef EmotionBubble
  - `map_script` 13 script states: DEFAULT, GIOVANNI_AFTER_BATTLE, GIOVANNI_START_BATTLE, SCRIPT5, SCRIPT6, SCRIPT7, SCRIPT8, SCRIPT9, SCRIPT10, SCRIPT11, SCRIPT12, SCRIPT13, SCRIPT14
  - `coord_trigger` 3 coords: (3,6) (6,13) (7,12)
- **SilphCo2F**
  - `npc_script` SILPHCO2F_SILPH_WORKER_F: SilphCo2FSilphWorkerFText: checks EVENT_GOT_TM36; text .PleaseTakeThisText; gives TM_SELFDESTRUCT, 1; text .TM36NoRoomText; sets EVENT_GOT_TM36; text .ReceivedTM36Text; text .TM36ExplanationText; text SilphCo2FSilphWorkerFPleaseTakeThisText; text…
  - `coord_trigger` 2 coords: (2,2) (2,5)
- **SilphCo3F**
  - `npc_script` SILPHCO3F_SILPH_WORKER_M: SilphCo3FSilphWorkerMText: checks EVENT_BEAT_SILPH_CO_GIOVANNI; text .YouSavedUsText; text .WhatShouldIDoText; text _SilphCo3FSilphWorkerMWhatShouldIDoText; text _SilphCo3FSilphWorkerMYouSavedUsText
  - `coord_trigger` 2 coords: (4,4) (8,4)
- **SilphCo4F**
  - `npc_script` SILPHCO4F_SILPH_WORKER_M: SilphCo4FSilphWorkerMText: text .ImHidingText; call SilphCo6FBeatGiovanniPrintDEOrPrintHLScript; text _SilphCo4FSilphWorkerMImHidingText; text _SilphCo4FSilphWorkerMTeamRocketIsGoneText
  - `coord_trigger` 2 coords: (2,6) (6,4)
- **SilphCo5F**
  - `npc_script` SILPHCO5F_SILPH_WORKER_M: SilphCo5FSilphWorkerMText: text .ThatsYouRightText; call SilphCo6FBeatGiovanniPrintDEOrPrintHLScript; text _SilphCo5FSilphWorkerMThatsYouRightText; text _SilphCo5FSilphWorkerMYoureOurHeroText
  - `coord_trigger` 3 coords: (3,2) (3,6) (7,5)
- **SilphCo6F**
  - `npc_script` SILPHCO6F_SILPH_WORKER_M1: SilphCo6FSilphWorkerM1Text: text .TookOverTheBuildingText; call SilphCo6FBeatGiovanniPrintDEOrPrintHLScript; text _SilphCo6FSilphWorkerM1TookOverTheBuildingText; text _SilphCo6FSilphWorkerM1BackToWorkText
  - `npc_script` SILPHCO6F_SILPH_WORKER_M2: SilphCo6FSilphWorkerM2Text: text .HelpMePleaseText; call SilphCo6FBeatGiovanniPrintDEOrPrintHLScript; text _SilphCo6FSilphWorkerMHelpMePleaseText; text _SilphCo6FSilphWorkerMWeGotEngagedText
  - `npc_script` SILPHCO6F_SILPH_WORKER_F1: SilphCo6FSilphWorkerF1Text: text .SuchACowardText; call SilphCo6FBeatGiovanniPrintDEOrPrintHLScript; text _SilphCo6FSilphWorkerF1SuchACowardText; text _SilphCo6FSilphWorkerF1HaveToMarryHimText
  - `npc_script` SILPHCO6F_SILPH_WORKER_F2: SilphCo6FSilphWorkerF2Text: text .TeamRocketConquerWorldText; call SilphCo6FBeatGiovanniPrintDEOrPrintHLScript; text _SilphCo6FSilphWorkerF2TeamRocketConquerWorldText; text _SilphCo6FSilphWorkerF2TeamRocketRanText
  - `npc_script` SILPHCO6F_SILPH_WORKER_M3: SilphCo6FSilphWorkerM3Text: text .TargetedSilphText; call SilphCo6FBeatGiovanniPrintDEOrPrintHLScript; text _SilphCo6FSilphWorkerM3TargetedSilphText; text _SilphCo6FSilphWorkerM3WorkForSilphText
  - `coord_trigger` 1 coords: (2,6)
- **SilphCo7F**
  - `npc_script` SILPHCO7F_SILPH_WORKER_M1: SilphCo7FSilphWorkerM1Text: checks EVENT_BEAT_SILPH_CO_GIOVANNI; text .IsOurPresidentOkText; text .HaveThisPokemonText; gives mon LAPRAS, 15; call WaitForTextScrollButtonPress; text .LaprasDescriptionText; text .SavedText; text _SilphCo7FSilphWork…
  - `npc_script` SILPHCO7F_SILPH_WORKER_M2: SilphCo7FSilphWorkerM2Text: checks EVENT_BEAT_SILPH_CO_GIOVANNI; text .AfterTheMasterBallText; text .CancelledTheMasterBallText; text _SilphCo7FSilphWorkerM2AfterTheMasterBallText; text _SilphCo7FSilphWorkerM2CancelledMasterBallText
  - `npc_script` SILPHCO7F_SILPH_WORKER_M3: SilphCo7FSilphWorkerM3Text: checks EVENT_BEAT_SILPH_CO_GIOVANNI; text .ItWouldBeBadText; text .YouChasedOffTeamRocketText; text _SilphCo7FSilphWorkerM3ItWouldBeBadText; text _SilphCo7FSilphWorkerM3YouChasedOffTeamRocketText
  - `npc_script` SILPHCO7F_SILPH_WORKER_M4: SilphCo7FSilphWorkerM4Text: checks EVENT_BEAT_SILPH_CO_GIOVANNI; text .ItsReallyDangerousHereText; text .SafeAtLastText; text _SilphCo7FSilphWorkerM4ItsReallyDangerousHereText; text _SilphCo7FSilphWorkerM4SafeAtLastText
  - `map_script` 4 script states: DEFAULT, RIVAL_START_BATTLE, RIVAL_AFTER_BATTLE, RIVAL_EXIT
  - `coord_trigger` 5 coords: (5,3) (10,2) (10,6) (3,2) (3,3)
- **SilphCo8F**
  - `npc_script` SILPHCO8F_SILPH_WORKER_M: SilphCo8FSilphWorkerMText: checks EVENT_BEAT_SILPH_CO_GIOVANNI; text .ThanksForSavingUsText; text .SilphIsFinishedText; text _SilphCo8FSilphWorkerMSilphIsFinishedText; text _SilphCo8FSilphWorkerMThanksForSavingUsText
  - `coord_trigger` 1 coords: (3,4)
- **SilphCo9F**
  - `npc_script` SILPHCO9F_NURSE: SilphCo9FNurseText: checks EVENT_BEAT_SILPH_CO_GIOVANNI; text .YouLookTiredText; predef HealParty; call GBFadeOutToWhite; call GBFadeInFromWhite; text .DontGiveUpText; text .ThankYouText; text SilphCo9FNurseYouLookTiredText; text SilphCo9F…
  - `coord_trigger` 4 coords: (1,4) (9,2) (9,5) (5,6)
- **SilphCoElevator**
  - `bg_script` bg TEXT_SILPHCOELEVATOR_ELEVATOR (3,0): SilphCoElevatorElevatorText: call SilphCoElevatorCopyWarpMapsScript; predef DisplayElevatorFloorMenu
  - `elevator` elevator: Yellow elevator menu script sets the warp destination; port to PC elevator (elevfloor tables)
- **SummerBeachHouse**
  - `npc_script` SUMMERBEACHHOUSE_SURFINDUDE: SummerBeachHouseSurfinDudeText: text .SurfinDudeText4; text .SurfinDudeText1; text .SurfinDudeText3; yes/no; farcall SurfingPikachuMinigame; text .SurfinDudeText2; text _SummerBeachHouseSurfinDudeText1; text _SummerBeachHouseSurfinDudeText2; text _Sum…
  - `npc_script` SUMMERBEACHHOUSE_PIKACHU: SummerBeachHousePikachuText: text .SummerBeachHousePikachuText; call PlayCry; call WaitForSoundToFinish; text _SummerBeachHousePikachuText
  - `bg_script` bg TEXT_SUMMERBEACHHOUSE_POSTER1 (3,0): SummerBeachHousePoster1Text: text .SummerBeachHousePoster1Text2; text .SummerBeachHousePoster1Text1; text _SummerBeachHousePoster1Text1; text _SummerBeachHousePoster1Text2
  - `bg_script` bg TEXT_SUMMERBEACHHOUSE_POSTER2 (7,0): SummerBeachHousePoster2Text: text .SummerBeachHousePoster2Text2; text .SummerBeachHousePoster2Text1; text _SummerBeachHousePoster2Text1; text _SummerBeachHousePoster2Text2
  - `bg_script` bg TEXT_SUMMERBEACHHOUSE_POSTER3 (11,0): SummerBeachHousePoster3Text: text .SummerBeachHousePoster3Text2; text .SummerBeachHousePoster3Text1; text _SummerBeachHousePoster3Text1; text _SummerBeachHousePoster3Text2
  - `bg_script` bg TEXT_SUMMERBEACHHOUSE_PRINTER (13,1): SummerBeachHousePrinterText: text .SummerBeachHousePrinterText2; text .SummerBeachHousePrinterText3; yes/no; jp SummerBeachHousePrintHighScoreScript; call SaveScreenTilesToBuffer2; callfar Printer_PrepareSurfingMinigameHighScoreTileMap; call WaitFo…
- **TradeCenter**
  - `hidden_event` hidden (5,4): CableClubRightGameboy ANY_FACING
  - `hidden_event` hidden (4,4): CableClubLeftGameboy ANY_FACING
- **UndergroundPathRoute5**
  - `npc_script` UNDERGROUNDPATHROUTE5_LITTLE_GIRL: UndergroundPathRoute5LittleGirlText: predef DoInGameTradeDialogue; text UndergroundPathEntranceRoute5_TextScriptEndingText
- **VermilionCity**
  - `npc_script` VERMILIONCITY_GAMBLER1: VermilionCityGambler1Text: checks EVENT_SS_ANNE_LEFT; text .DidYouSeeText; text .SSAnneDepartedText; text _VermilionCityGambler1DidYouSeeText; text _VermilionCityGambler1SSAnneDepartedText
  - `npc_script` VERMILIONCITY_SAILOR1: VermilionCitySailor1Text: checks EVENT_SS_ANNE_LEFT; call ArePlayerCoordsInArray; text .WelcomeToSSAnneText; text .DoYouHaveATicketText; predef GetQuantityOfItemInBag; text .YouNeedATicketText; text .FlashedTicketText; text .ShipSetSailText; tex…
  - `npc_script` VERMILIONCITY_MACHOP: VermilionCityMachopText: text _VermilionCityMachopText; call PlayCry; call WaitForSoundToFinish; text .StompingTheLandFlatText; text _VermilionCityMachopStompingTheLandFlatText
  - `npc_script` VERMILIONCITY_OFFICER_JENNY: VermilionCityOfficerJennyText: farcall VermilionCityPrintOfficerJennyText; checks EVENT_GOT_SQUIRTLE_FROM_OFFICER_JENNY; yes/no; call GetMonName; gives mon SQUIRTLE, 10; call WaitForTextScrollButtonPress; sets EVENT_GOT_SQUIRTLE_FROM_OFFICER_JENNY
  - `cut_tree` 1 block(s): candidate cut-tree blocks (Yellow CutTreeBlockSwaps ids; most are scenery) at block coords (7,9); PC needs cuttree_event objects + cut block variants
  - `map_script` 5 script states: DEFAULT, PLAYER_MOVING_UP1, PLAYER_EXIT_SHIP, PLAYER_MOVING_UP2, PLAYER_ALLOWED_TO_PASS
  - `coord_trigger` 3 coords: (18,30) (19,29) (19,31)
- **VermilionGym**
  - `trainer_script` VERMILIONGYM_LT_SURGE: OPP_LT_SURGE #1 (LT_SURGE, 1); VermilionGymLTSurgeText: checks EVENT_BEAT_LT_SURGE; checks EVENT_GOT_TM24; call VermilionGymLTSurgeReceiveTM24Script; call DisableWaitingAfterTextDisplay; text .PostBattleAdviceText; text .PreBattleText; text VermilionGymLTSurgeReceivedThunder…
  - `npc_script` VERMILIONGYM_GYM_GUIDE: VermilionGymGymGuideText: text .ChampInMakingText; text .BeatLTSurgeText; text _VermilionGymGymGuideChampInMakingText; text _VermilionGymGymGuideBeatLTSurgeText
  - `hidden_event` hidden (3,14): GymStatues SPRITE_FACING_UP
  - `hidden_event` hidden (6,14): GymStatues SPRITE_FACING_UP
  - `hidden_event` hidden (1,7): GymTrashScript 0
  - `hidden_event` hidden (1,9): GymTrashScript 1
  - `hidden_event` hidden (1,11): GymTrashScript 2
  - `hidden_event` hidden (3,7): GymTrashScript 3
  - `hidden_event` hidden (3,9): GymTrashScript 4
  - `hidden_event` hidden (3,11): GymTrashScript 5
  - `hidden_event` hidden (5,7): GymTrashScript 6
  - `hidden_event` hidden (5,9): GymTrashScript 7
  - `hidden_event` hidden (5,11): GymTrashScript 8
  - `hidden_event` hidden (7,7): GymTrashScript 9
  - `hidden_event` hidden (7,9): GymTrashScript 10
  - `hidden_event` hidden (7,11): GymTrashScript 11
  - `hidden_event` hidden (9,7): GymTrashScript 12
  - `hidden_event` hidden (9,9): GymTrashScript 13
  - `hidden_event` hidden (9,11): GymTrashScript 14
  - `map_script` 1 script states: LT_SURGE_AFTER_BATTLE
- **VermilionOldRodHouse**
  - `npc_script` VERMILIONOLDRODHOUSE_FISHING_GURU: VermilionOldRodHouseFishingGuruText: text .DoYouLikeToFishText; yes/no; gives OLD_ROD, 1; text .TakeThisText; text .NoRoomText; text .ThatsSoDisappointingText; text .HowAreTheFishBitingText; text _VermilionOldRodHouseFishingGuruDoYouLikeToFishText; text _V…
- **VermilionPidgeyHouse**
  - `npc_script` VERMILIONPIDGEYHOUSE_PIDGEY: VermilionPidgeyHousePidgeyText: text _VermilionPidgeyHousePidgeyText; call PlayCry; call WaitForSoundToFinish
- **VermilionPokecenter**
  - `npc_script` VERMILIONPOKECENTER_LINK_RECEPTIONIST: VermilionPokecenterLinkReceptionistText: cable club receptionist (PC: link is on Pokecenter 2F)
  - `npc_script` VERMILIONPOKECENTER_CHANSEY: VermilionPokecenterChanseyText: callfar PokecenterChanseyText
  - `hidden_event` hidden (0,4): PrintBenchGuyText SPRITE_FACING_UP
- **VictoryRoad1F**
  - `map_script` 1 script states: DEFAULT
  - `coord_trigger` 1 coords: (17,13)
- **VictoryRoad2F**
  - `map_script` 1 script states: DEFAULT
  - `coord_trigger` 2 coords: (1,16) (9,16)
- **VictoryRoad3F**
  - `map_script` 1 script states: DEFAULT
  - `coord_trigger` 2 coords: (3,5) (23,15)
- **ViridianCity**
  - `npc_script` VIRIDIANCITY_GAMBLER1: ViridianCityGambler1Text: farcall ViridianCityPrintGambler1Text; text .GymLeaderReturnedText; checks EVENT_BEAT_VIRIDIAN_GYM_GIOVANNI; text .GymAlwaysClosedText; text _ViridianCityGambler1GymAlwaysClosedText; text _ViridianCityGambler1GymLeaderR…
  - `npc_script` VIRIDIANCITY_YOUNGSTER2: ViridianCityYoungster2Text: farcall ViridianCityPrintYoungster2Text; text .YouWantToKnowAboutText; yes/no; text .OkThenText; text .CaterpieAndWeedleDescriptionText; text _ViridianCityYoungster2YouWantToKnowAboutText; text ViridianCityYoungster2OkT…
  - `npc_script` VIRIDIANCITY_GIRL: ViridianCityGirlText: farcall ViridianCityPrintGirlText; text .WhenIGoShopText; checks EVENT_GOT_POKEDEX; text .HasntHadHisCoffeeYetText; text _ViridianCityGirlHasntHadHisCoffeeYetText; text _ViridianCityGirlWhenIGoShopText
  - `npc_script` VIRIDIANCITY_OLD_MAN_SLEEPY: ViridianCityOldManSleepyText: farcall ViridianCityPrintOldManSleepyText; text .PrivatePropertyText; call StartSimulatingJoypadStates; text _ViridianCityOldManSleepyPrivatePropertyText
  - `npc_script` VIRIDIANCITY_FISHER: ViridianCityFisherText: farcall ViridianCityPrintFisherText; checks EVENT_GOT_TM42; text .YouCanHaveThisText; gives TM_DREAM_EATER, 1; text .ReceivedTM42Text; sets EVENT_GOT_TM42; text .TM42NoRoomText; text .TM42ExplanationText; text ViridianC…
  - `npc_script` VIRIDIANCITY_OLD_MAN: ViridianCityOldManText: farcall ViridianCityPrintOldManText; text .WantMeToShowYouAgainText; yes/no; text .WatchCloselyText; text .NotGoodEnoughForYouText; text _ViridianCityOldManWantMeToShowYouAgainText; text _ViridianCityOldManWatchCloselyT…
  - `npc_script` VIRIDIANCITY_OLD_MAN2: ViridianCityOldMan2Text: checks EVENT_COMPLETED_CATCH_TRAINING; text .HadMyCoffeeNowText; text .LosingMyTouchText; text _ViridianCityOldManHadMyCoffeeNowText; text _ViridianCityOldManLosingMyTouchText
  - `cut_tree` 3 block(s): candidate cut-tree blocks (Yellow CutTreeBlockSwaps ids; most are scenery) at block coords (7,2) (0,9) (4,11); PC needs cuttree_event objects + cut block variants
  - `map_script` 11 script states: DEFAULT, AFTER_POKEDEX, POST_CATCH_TRAINING, OLD_MAN_START_CATCH_TRAINING, OLD_MAN_END_CATCH_TRAINING, PLAYER_MOVING_DOWN, PLAYER_MOVING_DOWN_POST_TRAINING, OLD_MAN_INITIAL_CATCH_TRAINING, OLD_MAN_END_INITIAL_CATCH_TRAINING, POST_INITIAL_CATCH_TRAINING, OLD_MAN_MOVING_DOWN
- **ViridianForest**
  - `trainer_script` VIRIDIANFOREST_YOUNGSTER2: OPP_BUG_CATCHER #1 (BUG_CATCHER, BUG_CATCHER_TROY); ViridianForestYoungster2Text: code (no recognisable calls)
  - `trainer_script` VIRIDIANFOREST_YOUNGSTER3: OPP_BUG_CATCHER #2 (BUG_CATCHER, VERN); ViridianForestYoungster3Text: code (no recognisable calls)
  - `trainer_script` VIRIDIANFOREST_YOUNGSTER4: OPP_BUG_CATCHER #3 (BUG_CATCHER, WYATT); ViridianForestYoungster4Text: code (no recognisable calls)
  - `trainer_script` VIRIDIANFOREST_COOLTRAINER_F: OPP_LASS #19 (LASS, ROSE); ViridianForestCooltrainerFText: code (no recognisable calls)
  - `trainer_script` VIRIDIANFOREST_YOUNGSTER5: OPP_BUG_CATCHER #15 (BUG_CATCHER, SAMMY); ViridianForestYoungster5Text: code (no recognisable calls)
  - `bg_script` bg TEXT_VIRIDIANFOREST_TRAINER_TIPS1 (24,40): ViridianForestTrainerTips1Text: text ViridianForestPrintTrainerTips1Text; jp ViridianForestSign_Common
  - `bg_script` bg TEXT_VIRIDIANFOREST_USE_ANTIDOTE_SIGN (16,32): ViridianForestUseAntidoteSignText: text ViridianForestPrintUseAntidoteSignText; jp ViridianForestSign_Common
  - `bg_script` bg TEXT_VIRIDIANFOREST_TRAINER_TIPS2 (26,17): ViridianForestTrainerTips2Text: text ViridianForestPrintTrainerTips2Text; jp ViridianForestSign_Common
  - `bg_script` bg TEXT_VIRIDIANFOREST_TRAINER_TIPS3 (4,24): ViridianForestTrainerTips3Text: text ViridianForestPrintTrainerTips3Text; jp ViridianForestSign_Common
  - `bg_script` bg TEXT_VIRIDIANFOREST_TRAINER_TIPS4 (18,45): ViridianForestTrainerTips4Text: text ViridianForestPrintTrainerTips4Text; jp ViridianForestSign_Common
  - `bg_script` bg TEXT_VIRIDIANFOREST_LEAVING_SIGN (2,1): ViridianForestLeavingSignText: text ViridianForestPrintTrainerTips1Text
- **ViridianGym**
  - `trainer_script` VIRIDIANGYM_GIOVANNI: OPP_GIOVANNI #3 (GIOVANNI, GIOVANNI_GYM); ViridianGymGiovanniText: checks EVENT_BEAT_VIRIDIAN_GYM_GIOVANNI; checks EVENT_GOT_TM27; call ViridianGymReceiveTM27; call DisableWaitingAfterTextDisplay; text .PostBattleAdviceText; hideobject TOGGLE_VIRIDIAN_GYM_GIOVANNI; text .PreBattleText;…
  - `npc_script` VIRIDIANGYM_GYM_GUIDE: ViridianGymGymGuideText: checks EVENT_BEAT_VIRIDIAN_GYM_GIOVANNI; text ViridianGymGuidePreBattleText; text ViridianGymGuidePostBattleText
  - `hidden_event` hidden (15,15): GymStatues SPRITE_FACING_UP
  - `hidden_event` hidden (18,15): GymStatues SPRITE_FACING_UP
  - `cut_tree` 3 block(s): candidate cut-tree blocks (Yellow CutTreeBlockSwaps ids; most are scenery) at block coords (2,3) (8,5) (7,7); PC needs cuttree_event objects + cut block variants
  - `spinner` spinner tiles: Yellow spinner arrows are map-script driven; tiles are plain floor in the GEN1 tilesets
  - `map_script` 3 script states: DEFAULT, GIOVANNI_POST_BATTLE, PLAYER_SPINNING
- **ViridianMart**
  - `npc_script` VIRIDIANMART_CLERK: None: no text pointer
  - `npc_script` VIRIDIANMART_YOUNGSTER: None: no text pointer
  - `npc_script` VIRIDIANMART_COOLTRAINER_M: None: no text pointer
  - `map_script` 3 script states: DEFAULT, OAKS_PARCEL, SCRIPT2
- **ViridianNicknameHouse**
  - `npc_script` VIRIDIANNICKNAMEHOUSE_SPEAROW: ViridianNicknameHouseSpearowText: text .Text; call PlayCry; call WaitForSoundToFinish; text _ViridianNicknameHouseSpearowText
- **ViridianPokecenter**
  - `npc_script` VIRIDIANPOKECENTER_LINK_RECEPTIONIST: ViridianPokecenterLinkReceptionistText: cable club receptionist (PC: link is on Pokecenter 2F)
  - `npc_script` VIRIDIANPOKECENTER_CHANSEY: ViridianPokeCenterChanseyText: callfar PokecenterChanseyText
  - `hidden_event` hidden (0,4): PrintBenchGuyText SPRITE_FACING_LEFT
- **ViridianSchoolHouse**
  - `hidden_event` hidden (3,4): PrintNotebookText ViridianSchoolNotebook
  - `hidden_event` hidden (3,0): PrintBlackboardLinkCableText ViridianSchoolBlackboard
- **WardensHouse**
  - `npc_script` WARDENSHOUSE_WARDEN: WardensHouseWardenText: checks EVENT_GOT_HM04; checks bag for ?; checks EVENT_GAVE_GOLD_TEETH; text .Gibberish1Text; yes/no; text .Gibberish3Text; text .Gibberish2Text; text .GaveTheGoldTeethText; farcall RemoveItemByID; sets EVENT_GAVE_GOLD_T…
  - `bg_script` bg TEXT_WARDENSHOUSE_DISPLAY_LEFT (4,3): WardensHouseDisplayText: text .MerchandiseText; text .PhotosAndFossilsText; text _WardensHouseDisplayPhotosAndFossilsText; text _WardensHouseDisplayMerchandiseText
  - `bg_script` bg TEXT_WARDENSHOUSE_DISPLAY_RIGHT (5,3): WardensHouseDisplayText: text .MerchandiseText; text .PhotosAndFossilsText; text _WardensHouseDisplayPhotosAndFossilsText; text _WardensHouseDisplayMerchandiseText

<!-- END GENERATED -->
