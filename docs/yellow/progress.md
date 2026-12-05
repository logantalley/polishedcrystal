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

## Wave 3: story scripts

| Area | Maps | Status |
|---|---|---|
| 1 | Pallet → Pewter (Oak/Pikachu intro, rival, Parcel, Brock) | merged; `story_area1.md` |
| 2 | Mt. Moon → Vermilion (Misty, Bill, S.S. Anne, Surge) | merged; `story_area2.md` |
| 3 | Lavender → Celadon (Tower, Erika, Game Corner, Hideout) | merged; `story_area3.md` |
| 4 | Saffron → Fuchsia (Silph, Sabrina, Snorlax, Koga, Safari) | merged; `story_area4.md` |
| 5 | Cinnabar → League (Seafoam, Blaine, Giovanni, E4, Mewtwo) | merged; `story_area5.md` |

## Wave 4

| Track | Branch | Status |
|---|---|---|
| Map/data fix-ups (below) | `yellow/fixup-maps` | merged |
| Engine fix-ups, Johto leftovers, mechanics tests, story progression test | `yellow/fixup-engine` | merged |
| Pikachu follower, happiness, emotions | `yellow/pikachu` | merged; `pikachu.md` |

## State

The game is playable start to finish: `YELLOW_SLOW=1 python3 -m pytest -q tests/`
runs 423 tests, including `tests/test_yellow_progression.py`, which plays the
story milestones in order from Oak's lab to the Hall of Fame. 452 KB of the 2 MB
ROM is free; `SAVE_VERSION` is 15.

## Known gaps

- Trainer card shows PC's Kanto leader faces (Janine, Blue) for Koga and
  Giovanni: needs graphics.
- In-game trades use PC's dialogue sets, not Yellow's wording.
- Pikachu: no PCM cries (no sample player in PC's audio engine), no Surfing
  Pikachu minigame, some scene-specific Pikachu walks simplified, deposit/trade
  happiness changes unmapped (see `pikachu.md`).
- Unused Johto music, BP/Blue Card mart code, Pokégear code and tree/rock mon
  data are still in the ROM.
- Not yet checked by a human playthrough: balance under PC's mechanics, text
  layout in every box, and overall feel.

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

## Wave 5: title and intro (`yellow/title-intro`)

- **Opening:** PC's copyright screen, then Yellow's Game Freak shooting star
  and Pikachu movie (`engine/movie/yellow_intro.asm`, ported from pokeyellow's
  `intro.asm`, `splash.asm`, `intro_yellow.asm` and its animated object
  engine), then Yellow's title (`engine/movie/title.asm`): bouncing logo,
  "Yellow Version", Pikachu with blinking eyes, `MUSIC_TITLE_RBY`. A/B/Start
  skips the movie. Colors come from pokeyellow's CGB base palettes run through
  its DMG palette registers (`YI_UpdatePals`), so flashes and fades match its
  GBC build; the surfing and thunderbolt scenes keep its slower pace so the
  cuts stay on the music.
- **Name:** "Polished Yellow" in the ROM header (`PKPYELLOW`), initial options,
  emulator warning, diploma and crash screen; the title's top row says
  "Polished Crystal v3.2.3". ROM file names are still `polishedcrystal-*`.
- Crystal's intro, Ditto splash and Suicune title are gone.
