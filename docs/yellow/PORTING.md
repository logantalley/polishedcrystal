# Yellow on Crystal: porting brief

This branch turns Polished Crystal into a remake of Pokémon Yellow (Proposal A in
`docs/yellow_port_proposals.md`), with one change from the proposal: **Johto and
the Orange Islands are cut outright** instead of being kept behind a build
flag. Plain `make` builds the Yellow game; there is no byte-identical gate.

Source data: `/home/user/pokeyellow` (pret pokeyellow fork; read it, never edit
it from this work). Build it with `make -j4` there if you need its `.sym`.

## Decisions

- **Maps:** the final map set is Yellow's ~227 maps with Gen 1 layouts. PC's
  Kanto maps are replaced (same constant names where they match, e.g.
  `PALLET_TOWN`, `ROUTE_1`); PC-only Kanto maps (Celadon University, Cerulean
  Cape, Dim Cave, …) and all Johto/Orange maps are removed.
- **Tilesets:** Yellow's blocksets are imported as new PC tilesets named
  `TILESET_GEN1_<pokeyellow tileset const>` (e.g. `TILESET_GEN1_OVERWORLD`,
  `TILESET_GEN1_REDS_HOUSE_1`), with attributes from pokeyellow's
  `data/gbc/map_palette_assignments.asm`. `.blk` files become `.ablk` unchanged.
- **Map names:** use pokeyellow's labels (`PalletTown`, `ViridianForest`,
  `SilphCo7F`) and constants (`PALLET_TOWN`, `SILPH_CO_7F`).
- **Scripts:** PC's script bytecode in `maps/<Name>.asm`. Anything data-shaped
  (warps, signs, NPC talk text, item balls, hidden items, trainers with
  seen/beaten/after text) is generated; story state machines are hand-written.
- **Mechanics:** PC's battle engine as is (abilities, natures, Fairy type,
  physical/special split).
- **Species:** PC's 16-bit species. KEP (Kanto Expansion Pak) species and forms
  that PC already has may be used; see `docs/yellow/kep_audit.md`.
- **Badges:** 8 Kanto badges only. Johto badges, gyms and their checks go.
- **Cut:** phone, radio, bug contest, Battle Tower/Factory, Magnet Train, cable
  car, Mom's savings, Kurt, Celebi, Unown/Ruins, roamers, Hidden Grottoes, Johto
  and Orange story features. Keep generic systems (Pokédex, PC boxes, bag,
  trainer card, town map/fly, Safari game, Game Corner, day/night).
- **Pikachu follower:** wave 4, see `docs/yellow/pikachu.md`.

## Shared mapping files (`utils/yellow/`)

The importer reads these; each has one owner. Others read them, never edit.

| File | Maps | Owner |
|---|---|---|
| `tileset_map.json` | Yellow tileset const → PC `TILESET_*` | tilesets |
| `sprite_map.json` | Yellow `SPRITE_*` → PC sprite const (+ palette) | importer |
| `music_map.json` | Yellow `MUSIC_*` → PC music const | importer |
| `trainer_class_map.json` | Yellow trainer class → PC class | trainers |
| `species_map.json` | Yellow species const → PC species const | trainers |
| `item_map.json` | Yellow item const → PC item const | trainers |

## Build and test

- RGBDS 1.0.4 is installed in `/usr/local/bin`. `make -j4` builds
  `polishedcrystal-3.2.3.gbc` in about 30 s; the last line prints free space.
- Baseline before this work: free space 79115 / 2097152 bytes, MBC3 2 MB.
  Moving to MBC5 4 MB is allowed if space runs out (Makefile `-m`,
  `tools/bankends.c` `BANKS`, `layout.link`).
- Python tools: `python3`, `pyboy` 2.9.0 and `pytest` are installed.
  pokeyellow's `tests/emu.py`, `tests/maps.py` and `tests/test_maps.py` are the
  model for tests here; put this repo's tests in `tests/` and Python tools in
  `utils/yellow/`.

## Working rules for agents

- Work in your own git worktree (given in your task) on your own branch; commit
  in small steps with clear messages. The orchestrator merges.
- The build must pass at every commit you hand back (unless your task says your
  output is staged only).
- Only edit the files your task assigns. If you need a change elsewhere, note
  it in your final report.
- End your report with: what's done, what's not, files touched, and anything the
  next wave needs to know.
- Commit messages end with the attribution lines the orchestrator gives you.

## Progress

See `docs/yellow/progress.md`.
