TilesetBGPalette::
	table_width 1 palettes
INCLUDE "gfx/tilesets/bg_tiles.pal"
	assert_table_length 8 * 5 ; morn, day, nite, eve, indoor
INCLUDE "gfx/tilesets/bg_dungeon_water.pal"
	assert_table_length 8 * 5 + 4 ; morn, day, nite, eve, indoor, water

RoofPals:
	table_width COLOR_SIZE * 2 * 3
INCLUDE "gfx/tilesets/roofs.pal"
	assert_table_length NUM_MAP_GROUPS + 1

OvercastRoofPals:
	table_width COLOR_SIZE * 2 * 3
INCLUDE "gfx/tilesets/roofs_overcast.pal"
	assert_table_length NUM_MAP_GROUPS + 1

; The palettes below are used by `paletteswap` callbacks.

INCLUDE "gfx/tilesets/palette-swap/snow.pal"

INCLUDE "gfx/tilesets/palette-swap/game-corner.pal"

INCLUDE "gfx/tilesets/palette-swap/barn-roof.pal"

INCLUDE "gfx/tilesets/palette-swap/pewter-museum.pal"

INCLUDE "gfx/tilesets/palette-swap/goldenrod-museum.pal"

INCLUDE "gfx/tilesets/palette-swap/goldenrod-bike-shop.pal"

INCLUDE "gfx/tilesets/palette-swap/plant-vendor.pal"

INCLUDE "gfx/tilesets/palette-swap/doll-vendor.pal"

INCLUDE "gfx/tilesets/palette-swap/pokemon-fan-club-roof.pal"

INCLUDE "gfx/tilesets/palette-swap/silph-co.pal"

INCLUDE "gfx/tilesets/palette-swap/celadon-hotel.pal"

INCLUDE "gfx/tilesets/palette-swap/power-plant.pal"

INCLUDE "gfx/tilesets/palette-swap/lavender-radio-tower-roof.pal"

INCLUDE "gfx/tilesets/palette-swap/mr-pokemon-roof.pal"

INCLUDE "gfx/tilesets/palette-swap/mr-psychic-roof.pal"

INCLUDE "gfx/tilesets/palette-swap/steel-wing-roof.pal"

INCLUDE "gfx/tilesets/palette-swap/nugget-bridge.pal"

INCLUDE "gfx/tilesets/palette-swap/seagallop-ferry-roof.pal"
