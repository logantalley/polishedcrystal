# Proposals: Yellow on Polished Crystal

Two ways to bring Pokémon Yellow's content onto Polished Crystal's engine:

- **A. Yellow on Crystal.** Port Yellow's maps, trainers and sprites into
  Polished Crystal, as a separate `make yellow` build.
- **B. A data-driven engine.** Turn Polished Crystal into an engine where a
  hack supplies only content (maps, routes, trainers and parties, wild data,
  scripts, text, sprites), then port Yellow onto it as a second content pack.

The source data comes from [pokeyellow](https://github.com/logantalley/pokeyellow)
(a pret pokeyellow fork). Estimates are in **person-weeks (pw)** for someone
experienced with RGBDS. One pw is about one to two PR-sized agent sessions.

**Recommendation:** do A, plus the two pieces of B that A needs anyway: the map
manifest generator (B1) and a separate event-flag table per build (B6-lite).
That costs about **43–75 pw** for a game that can be finished, against about
**63–115 pw** for all of B followed by Yellow. The rest of B pays off only if
more content packs follow or upstream wants the refactor.

## 1. What each side has

### Yellow (pokeyellow)

| Content | Size | Where |
|---|---|---|
| Maps | ~227 real (249 constants, 22 unused) | `constants/map_constants.asm`, `data/maps/{headers,objects}`, `maps/*.blk` |
| Tilesets | 25 constants over 20 graphics/blocksets, 96 tiles each | `gfx/tilesets`, `gfx/blocksets`, `data/tilesets` |
| GBC tile palettes | every tileset | `data/gbc/map_palette_assignments.asm`, `map_palette_sets.asm` (from pokered-gbc) |
| Map scripts | 251 files, 29.7k lines of hand-written Z80 state machines | `scripts/` |
| Text | ~17k lines | `text/`, `data/text` |
| Event flags | 522 | `constants/event_constants.asm` |
| Trainers | 47 classes, 396 parties (level + species), 329 placed, custom movesets | `data/trainers/parties.asm`, `special_moves.asm` |
| Items | 111 item balls, 55 hidden items, 13 hidden coin spots | objects, `data/events/hidden_*` |
| Wild data | 60 maps, 10 slots each | `data/wild/` |
| Overworld sprites | 79 PNGs, same 16×96 layout as Crystal, no palettes | `gfx/sprites` |
| Pikachu | follower engine 4.2k lines, 33 emotions, 61 portraits, 42 PCM cries; Surfing Pikachu 2.9k lines | `engine/pikachu`, `data/pikachu`, `engine/minigame` |
| Music | 51 tracks (Gen 1 engine); Yellow-only: intro, Jessie & James, Surfing Pikachu, printer | `audio/music` |

Its biggest scripts are `OaksLab` (1,153 lines), `MtMoonB2F` (654),
`SilphCo11F` (594), `CinnabarGym` (564) and `GameCorner` (539).

Gen 1 blocks are 4×4 tiles, the same as Crystal's, but have no attribute layer.
Gen 1 has no coordinate events: step triggers are coordinate lists checked in
each map's script.

### Polished Crystal

| Content | Size | Where |
|---|---|---|
| Maps | 613 in 41 groups | `data/maps/maps.asm`, `attributes.asm`, `maps/*.asm`, `maps/*.ablk` |
| Tilesets | 53, up to 255 blocks, with attributes and time-of-day palettes | `data/tilesets`, `gfx/tilesets` |
| Script engine | 224 bytecode commands, 166 specials | `macros/scripts/events.asm`, `engine/overworld/scripting.asm` |
| Event flags | 2303, **about 7 free** | `constants/event_flags.asm` |
| Trainers | 961 parties, 156 classes (about 99 IDs free), items/moves/DVs/EVs/natures | `data/trainers/parties.asm` |
| Overworld sprites | 219, about 18 IDs free, 28 palettes | `constants/sprite_constants.asm` |
| Species | all 251 plus later evolutions and forms, 16-bit IDs | `constants/pokemon_constants.asm` |
| ROM | MBC3 + RTC, 2 MB (`tools/bankends.c`: `BANKS 128`); `pocket` is MBC5 | `Makefile`, `layout.link` |
| Tests | none; CI builds only | `.github/workflows/build.yml` |

PC already has most of Kanto, but it's Crystal's post-game Kanto with PC's own
additions:

- **Missing:** S.S. Anne, Pokémon Tower (replaced by the Radio Tower and Soul
  House), Silph Co. 4F–11F and its elevator, Pokémon Mansion 2F–3F, Cinnabar
  Gym and Mart, the Route 7–8 Underground Path, the Route 4 Pokémon Center and
  the Route 5 Day-Care.
- **Different layout:** Safari Zone, Seafoam Islands, Victory Road and many map
  sizes (Route 1 is 12×18).
- **Missing trainer classes:** Jr. Trainer M/F, Channeler, Gambler, Cue Ball,
  Rocker.

So Yellow's Kanto replaces PC's rather than merging into it.

### Where PC's engine depends on its own content

About 85 files in `engine/` and `home/` (about 620 lines) name specific maps,
flags, regions, badges or trainers. Most become tables easily. Three don't:

1. **Three regions are hard-coded.** `RegionCheck` (`home/map.asm:1813`) works
   out Johto/Kanto/Orange from landmark ranges (`KANTO_LANDMARK`,
   `SHAMOUTI_LANDMARK`). About 15 files branch on the result: wild tables,
   Pokédex area, Pokégear town map bounds, radio, bike and battle music,
   Pokémon Center palettes.
2. **Badges are 8 + 8.** `wJohtoBadges`/`wKantoBadges`
   (`constants/ram_constants.asm`), `Script_givebadge` asserts 8 Johto badges,
   obedience caps are per Johto badge (`engine/battle/effect_commands.asm`
   ~808), HM badge checks are in `engine/events/overworld.asm`, and the trainer
   card has two pages.
3. **The save is a raw copy of WRAM** whose size depends on content (flags,
   scene bytes, phone counters). `SAVE_VERSION` is 11 and `bsp/` patchers use
   fixed offsets.

The rest:

- map special cases: weather, overcast, map name signs, roamer start maps, Soul
  House ghosts;
- event flags used in engine code (`RespawnOneOffs`, Unown walls, decorations,
  fly unlocks, bug contest);
- about 18k lines of content that lives in `engine/`: phone (45 scripts), radio,
  Mom, Kurt, Celebi, bug contest, Battle Tower, Magnet Train, cable car;
- fixed spawns and the intro professor (`SPAWN_NEW_BARK`, `PROF_ELM`);
- gym leader palettes and music;
- the Huffman text model, trained on PC's text.

## 2. Proposal A: Yellow on Crystal (`make yellow`)

### Approach

- **A build goal, not a merge.** `make yellow` adds `-D YELLOW` and a `-yellow`
  suffix, like `faithful` and `pocket`. Plain `make` stays byte-identical.
  Yellow content lives in new files (`maps/yellow/`, `data/yellow/`) and
  generated includes, so rebasing on PC master stays manageable.
- **4 MB MBC5.** PC is near 2 MB already. Yellow has no clock, so losing the RTC
  costs little; time of day can use PC's no-RTC fallback from `pocket`.
- **A re-runnable importer**, `utils/yellow_import.py`, in the spirit of
  pokeyellow's `tools/kep_import.py`. It reads pokeyellow's headers, objects,
  `.blk` files, wild data, parties, text and map constants, and writes PC map
  entries, event tables, item balls, `trainer` headers, wild tables and text.
- **Import Gen 1 tilesets as PC tilesets.** Gen 1 tiles go to `vram0`, block
  definitions become `metatiles.bin`, `map_palette_assignments.asm` gives
  `attributes.bin`, and Gen 1 collision lists become PC collision. The `.blk`
  files then work unchanged as `.ablk`, with no per-map redrawing. A later art
  pass onto PC's Kanto tilesets is optional (about +10–16 pw).
- **Rewrite map scripts by hand** in PC's bytecode. The state machines (WRAM
  script indexes, joypad simulation, `CheckEvent`) can't be translated safely by
  a tool; their data can. Step triggers become `coord_event`s. Where PC's Kanto
  gyms and towns already script the same thing, start from those.
- **Its own event-flag table** under `YELLOW`. Engine code that names Johto
  flags gets them aliased to one unused flag.
- **Johto and Orange stay compiled in but unreachable** at first (no warps in,
  the intro spawns in Pallet), and are left out with `if !DEF(YELLOW)` later to
  get space back.
- **Music:** reuse PC's Crystal-format Kanto tracks; convert only the
  Yellow-only ones.
- **Pikachu last:** PC has no follower engine. Port it after the game can be
  finished.

### Work breakdown

| # | Package | pw | Notes |
|---|---|---|---|
| A1 | `yellow` goal, MBC5 4 MB layout, CI job, check that `make` is unchanged | 1–2 | |
| A2 | Importer | 3–5 | Reuses pokeyellow's `tests/maps.py` and randomizer decoders |
| A3 | Tilesets: 20 blocksets, palettes, collision, animated water and flowers | 3–5 | |
| A4 | Map wiring: Kanto replaced, landmarks, fly and spawn points, town map, Pokégear trimmed, music | 3–5 | |
| A5a | Text into PC's text macros and charmap | 2–3 | Mechanical, then review |
| A5b | **Map scripts:** 251 files | **14–24** | 0.3–0.6 days per average map, 2–4 days for each big one |
| A6 | Trainers: 396 parties as `def_trainer`, 5 new classes with pics, sight ranges, the rival's Eevee branches, Jessie & James | 2–4 | |
| A7 | Overworld sprites, palettes, trainer pics | 1–3 | Most map onto PC's existing 219 |
| A8 | Wild data, fishing, hidden items and coins, item balls, 7 trades | 1–2 | Mostly generated |
| A9 | Special systems: S.S. Anne, Silph card keys, Marowak ghost and Silph Scope, Gen 1 Safari rules, Cinnabar quiz, fossils, Fan Club, Pikachu intro battle | 4–8 | Some need small engine additions |
| A10 | Yellow flag and scene tables, save version | 1–2 | |
| A11 | Yellow-only music | 1–2 | |
| A12 | QA: playthrough checklist, map-walk tests, balance for PC's mechanics | 3–5 | |
| | **Core: finishable, no follower** | **39–70** | |
| A13 | Pikachu follower: following, talking to it, happiness | 3–5 | Optional |
| A14 | Emotions and PCM cries | 3–5 | Optional; PCM costs a lot of ROM |
| A15 | Surfing Pikachu minigame | 4–6 | Optional; suggest skipping |
| A16 | Leave Johto and Orange out of the build | 2–4 | Optional at 4 MB |
| | **Everything** | **~50–90** | |

Map scripts are about a third of the core, and there's no shortcut: the cost is
roughly linear in maps.

### Risks

- **Johto code firing in Kanto.** Phone calls, radio, Mom and roamers can still
  run. Each needs a `YELLOW` guard until A16.
- **Upstream drift.** The build touches `maps.asm`, `attributes.asm`, event
  flags and the Makefile. Generated includes (B1) keep conflicts small.
- **Difficulty.** PC's battle engine (physical/special split, abilities, Fairy
  type) changes Yellow's balance, so parties will need retuning.
- **Credits and licensing** for the pokered-gbc palette assignments and Yellow's
  assets.

## 3. Proposal B: a data-driven engine

### Phases

Each refactor must leave the SHA-1 of the `crystal`, `faithful`, `pocket` and
`debug` ROMs unchanged. Where moving code makes that impossible (B4, B6), the
gate is behavioural tests plus a `.sym` diff of the content tables.

| # | Phase | pw | Gate |
|---|---|---|---|
| B0 | Split `engine/`/`home/` from `content/polishedcrystal/`; `CONTENT=` Makefile variable | 2–4 | SHA-1 |
| B1 | One manifest per map; a Python generator writes map constants, `maps.asm`, `attributes.asm`, `blocks.asm`, `scripts.asm`, `scenes.asm` and landmarks | 4–7 | SHA-1 (generated lists diffed against the hand-written ones) |
| B2 | Region table (landmark ranges, town map, wild tables, music, palettes) replaces `RegionCheck`'s ranges | 3–5 | SHA-1 |
| B3 | Badge table: count, names, graphics, obedience caps, HM requirements, trainer card pages | 2–4 | SHA-1 |
| B4 | Feature flags for phone, radio and Pokégear pages, Mom, Kurt, Celebi, bug contest, Battle Tower, Magnet Train, cable car | 6–10 | SHA-1 with all on; builds with each off |
| B5 | Map special cases become per-map attribute flags or tables | 2–3 | Equivalent |
| B6 | Auto-allocated flags and scene variables; save layout with a fixed engine region and a content region versioned per pack; `bsp/` patchers read symbols | 3–5 | Save round-trip; PC saves still load |
| B7 | Generated `layout.link` with an MBC5 option | 1–3 | Equivalent |
| B8 | Content-author guide; pyboy test harness; SHA-1 gate in CI | 3–5 | CI green |
| | Overhead of tracking an active upstream through a several-hundred-file refactor | +15–20% | |
| | **Total** | **~30–55** | |

What an author supplies on the finished engine:

```
content/<pack>/
  pack.asm        ; regions, badges, features, start spawn, intro professor
  maps/<Map>/     ; manifest (size, tileset, env, music, landmark,
                  ; connections), .ablk, events and scripts
  trainers/       ; classes and parties
  wild/           ; grass, water, fishing
  gfx/            ; tilesets, sprites, trainer pics
  text/
```

### Yellow as content pack #2

| A package | On the B engine | pw |
|---|---|---|
| A1 build | Pack scaffold | 0.5–1 |
| A2 importer | Writes manifests: simpler | 2–3 |
| A3 tilesets | Same | 3–5 |
| A4 wiring | Region and badge config only | 1–2 |
| A5 text and scripts | Same, slightly faster with automatic flags | 15–25 |
| A6–A9, A11 | Same | 9–19 |
| A10 flags and save | Done by B6 | 0–0.5 |
| A12 QA | Harness already exists | 2–4 |
| **Yellow on B** | | **33–60** |

### Risks

- **Upstream acceptance.** If upstream won't take it, the fork carries every
  refactor, and the B0 directory move makes upstream cherry-picks painful. Ask
  first.
- **Byte-identical gates may not hold** for B4 and B6.
- **Text compression** must be retrained per pack (`utils/huffman.py`) as a
  build step.
- **Existing PC saves** must survive B6.

## 4. Comparison

| | A core | B, then Yellow | Recommended |
|---|---|---|---|
| Engine work | — | 30–55 | B1 + B6-lite: 6–10 |
| Yellow content | 39–70 | 33–60 | 37–65 |
| **Total (pw)** | **39–70** | **63–115** | **43–75** |
| With Pikachu follower (A13–A14) | 45–80 | 69–125 | 49–85 |
| Next content pack | Another fork | Content only | Partly content only |

About 75–80% of A is content work that costs the same on either path: scripts,
text, tilesets, trainers, sprites, special systems and QA. B saves 6–10 pw on
Yellow but costs 30–55 pw first.

### Recommended order

1. `yellow` goal and a CI SHA-1 gate for the existing builds.
2. B1: map manifests and generator, with `make` unchanged.
3. Importer: maps and events only.
4. Tileset import.
5. Pallet Town, Route 1 and Viridian City walkable, under a map-walk test.
6. Scripts in story order, with trainers, items and wild data alongside.
7. Special systems, then QA.
8. Pikachu follower (A13–A14), if wanted.

Revisit B2–B5 and B7 only when a second content pack is planned.

## 5. Verification

- **Byte-identical builds.** CI builds `crystal`, `faithful`, `pocket` and
  `debug` and compares SHA-1s against the base commit. This gates A1 and every
  B refactor.
- **Map-walk tests.** Port pokeyellow's `tests/emu.py` and `tests/test_maps.py`
  (pyboy and pytest, symbols from the `.sym`): warp to every map, walk its edges,
  and check tiles, palettes, warps and connections.
- **Importer counts.** The output must match the source: 396 parties, 329
  trainers, 111 item balls, 55 hidden items, 60 wild maps. Diff a sample of
  trainer and wild tables decoded from both ROMs, using pokeyellow's
  `tools/randomizer` decoders on the Yellow side.
- **Story checkpoints.** Save states at Oak's Lab, Brock, Mt. Moon, S.S. Anne,
  Silph Co. and the Elite Four, plus an audit that every Yellow flag is both set
  and checked somewhere.
- **Saves.** Save and load round-trip; a mismatched version is rejected.

## 6. Open questions

1. **Name.** "Polished Yellow" is taken by pokeyellow's `POLISHED_YELLOW=1`
   build. "Yellow on Crystal" and `make yellow` are placeholders.
2. **Art.** Keep Gen 1 tilesets (with GBC palettes), or redraw on PC's Kanto
   tilesets (+10–16 pw)?
3. **Mechanics.** PC's battle engine as is, or a Gen 1-faithful option? Retune
   parties for PC's difficulty?
4. **Post-game.** Kanto only, or Johto reachable after the Elite Four?
5. **ROM.** Is 4 MB MBC5 without an RTC acceptable?
6. **Pikachu.** Follower only, follower with emotions and cries, or the
   minigame too?
7. **Upstream.** Offer B to upstream polishedcrystal, or keep it in a fork? This
   decides whether B is worth doing.
8. **Credits** for pokered-gbc palettes and Yellow's assets.
