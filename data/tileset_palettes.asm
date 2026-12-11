TilesetBGPalette::
	table_width 1 palettes
INCLUDE "gfx/tilesets/bg_tiles.pal"
	assert_table_length 8 * 5 ; morn, day, nite, eve, indoor
INCLUDE "gfx/tilesets/bg_dungeon_water.pal"
	assert_table_length 8 * 5 + 4 ; morn, day, nite, eve, indoor, water

RoofPals: ; ROOF_* rows start at 1
OvercastRoofPals: ; Kanto has no overcast weather
	table_width COLOR_SIZE * 2 * 3
INCLUDE "gfx/tilesets/roofs.pal"
	assert_table_length NUM_ROOFS - 1

INCLUDE "data/maps/roofs.asm"
