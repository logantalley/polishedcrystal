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
