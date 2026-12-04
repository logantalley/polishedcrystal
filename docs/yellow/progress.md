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
