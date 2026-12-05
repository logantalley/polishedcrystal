# Yellow on Crystal: progress

## Wave 1 (parallel)

| Track | Branch | Status |
|---|---|---|
| Importer: maps, events, text, wild data, flags | `yellow/importer` | merged (staged in `utils/yellow/out/`) |
| Tilesets: Gen 1 blocksets as PC tilesets | `yellow/tilesets` | merged |
| Cut Johto/Orange; Kanto-only engine; start in Pallet | `yellow/cut-johto` | merged |
| Trainers, species/items maps, KEP audit | `yellow/trainers` | merged (parties staged) |
| Five missing key items | `yellow/key-items` | merged |
| KEP overlap with PC | — | `docs/yellow/kep_overlap.md` |

## Wave 2

| Track | Branch | Status |
|---|---|---|
| Wire Yellow's 221 maps into the live build (`import.py --apply`), PC Kanto removed, flags/trainers/wild/marts/landmarks/spawns/roofs/scenes live, map tests | `yellow/wire-maps` | done |
| Yellow music | `yellow/music` | merged |

## Later waves

- Wave 3: story scripts in story order (parallel by area).
- Wave 4: special systems, sprites/music gaps, QA, Pikachu follower.

## Wave 4: map/data fix-ups (`yellow/fixup-maps`)

- **Cut trees:** every Yellow cut tree (tile $3D overworld / $50 gym, bottom-left
  of the square) has a `MAPCALLBACK_TILES` `changeblock` to Yellow's post-cut block
  (`CutTreeBlockSwaps`) plus `cuttree_event x, y, -1`, so trees regrow on reload as
  in Gen 1: Viridian (2), Pewter, Cerulean, Vermilion, Celadon (2), Fuchsia (4),
  Celadon Gym (3), Routes 2 (6), 8 (2), 9, 10 (4), 12 (2), 13, 14 (3), 16, 25.
  Routes 3–7, 19, 21 have none (the importer's candidate list was scenery).
- **Link receptionists:** all Pokécenters use `YellowLinkReceptionistScript`.
- **Trades:** `NPCTrades` holds Yellow's 7 used trades (PC's Johto ones are gone),
  in Yellow's `TRADE_FOR_*` order; `wTradeFlags` is `flag_array NUM_NPC_TRADES`
  (still 1 byte); `SAVE_VERSION` 14.
- **No-battle zones:** `YellowNoWildBattleZones` (engine/events/yellow/fixup_maps.asm,
  called first by `RandomEncounter`): Mt. Moon B2F fossil area, Pokémon Tower 5F
  purified zone.
- **Overcast:** none. Yellow has no weather; `GetOvercastIndex` returns
  `NOT_OVERCAST` (PC's random list kept, unreachable).
- **Town map:** landmarks checked on PC's Kanto map; Pokémon League moved onto
  Indigo Plateau, Mansion name fixed.
- **Won't fix:** Fan Club printer photo, S.S. Anne smoke scroll. Summer Beach
  House posters/printer depend on the surfing Pikachu (Pikachu phase).
