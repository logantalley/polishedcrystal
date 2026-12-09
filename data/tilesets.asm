SECTION "Tileset Headers", ROMX

MACRO tileset
	dbas \1Meta, \1Coll, \1Attr
	dba \1GFX0, \1GFX1, \1GFX2
	fardw \1Anim
ENDM

Tilesets::
; entries correspond to TILESET_* constants (see constants/tileset_constants.asm)
	table_width TILESET_LENGTH
	farbank _AnimateTileset
INCLUDE "data/tilesets/yellow_tileset_table.asm"
	assert_table_length NUM_TILESETS

INCLUDE "data/tilesets/yellow_tilesets.asm"
