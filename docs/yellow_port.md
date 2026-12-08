# Yellow on Crystal

Port of Pokémon Yellow (source: the GBC-colorized pokeyellow fork,
`logantalley/pokeyellow`) into the Polished Crystal engine, with all Johto
content removed. Each milestone goes through the Negative Nancy Loop
(`.nnl/`: Actor → Doomsayer → Judge → Critic, ≤3 iterations).

Importers live in `tools/yellow/` and read a pokeyellow checkout:

```bash
tools/yellow/import_tilesets.py ../pokeyellow .
```

## Milestones

1. **Tilesets** (done). `import_tilesets.py` converts Yellow's 25 tilesets to
   `TILESET_YELLOW_*` (appended after Crystal's, so they skip roof loading):
   tiles from `gfx/tilesets/*.png`, blocks from `gfx/blocksets/*.bst`,
   per-tile palettes from `data/gbc/map_palette_assignments.asm` (slot order
   matches PC's `PAL_BG_*`), collision from the bottom-left tile of each
   quadrant (passable list, doors, warps, counters, bookshelves, ledges,
   grass, water/shore, warp pads, holes). Tiles past $5f become PC's blank
   `$7f`. Water/flower animate with the Kanto tile animations.
   Deferred to map import: warp carpets (map-specific in Gen 1), cut trees
   (objects in PC), spinner tiles, tile-pair elevation collisions, Yellow's
   per-tileset palette sets and town roof colors.
   Indoor exit mats are `WARP_CARPET_DOWN`, other warps `LADDER`, outdoor
   doors (Overworld, Plateau, Forest) `DOOR`; shore tiles use the new
   `COLL_SHORE_WATER` (surfable, no encounters); Cut works on overworld
   grass via generated `CutGrassBlockPointers` rows.
2. **Maps**: import Yellow map blocks, sizes, connections, warps, signs and
   object positions into PC map headers (`maps/`, `data/maps/`), using the
   M1 tilesets. PC collision is per block only, so per-map collision goes
   through `import_tilesets.py --variants` (extra blocks, ids after the
   base ones). The map importer must:
   - give edge/mat warps a `WARP_CARPET_*` block variant;
   - give spinner coordinates `SPIN_*` variants;
   - add side walls for elevation pairs that cross block edges;
   - turn cut trees into cuttable-tree objects;
   - override Facility floor tile $11, which imports as `HOLE` (Gen 1's
     hole table), wherever a warp sits on plain floor;
   - check overworld `DOOR` tiles without a warp (PC pushes the player out);
   - add cut-grass rows for any grass block variants.
3. **Cut Johto**: new game starts in Pallet Town; remove Johto maps, scripts,
   tilesets, wild data, trainers, phone contacts, flags and events; free ROM.
4. **Story scripts**: Yellow events, text and trainers on PC's script engine
   (Pikachu starter, Oak's lab, rival, gyms, Team Rocket, Elite Four).
5. **Pikachu follower** and Yellow-specific features (happiness, beach).
6. **Wild data, trainers, items, marts** from Yellow.
7. **Polish**: Yellow palettes/roofs, music, title, credits.
