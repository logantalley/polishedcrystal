; Tilesets indexes (see data/tilesets.asm)
	const_def 1
INCLUDE "constants/yellow_tileset_constants.asm"
DEF NUM_TILESETS EQU const_value - 1

; wTileset struct size
DEF TILESET_LENGTH EQU 18

; coast sand tile IDs in vTiles4
	const_def $f0
	const COAST_SAND_TILE         ; $f0
	const COAST_SAND_TILE_FOOT_V1 ; $f1
	const COAST_SAND_TILE_FOOT_V2 ; $f2
	const COAST_SAND_TILE_FOOT_H1 ; $f3
	const COAST_SAND_TILE_FOOT_H2 ; $f4
	const COAST_SAND_TILE_BIKE_H  ; $f5
	const COAST_SAND_TILE_BIKE_V  ; $f6
DEF NUM_COAST_SAND_TILES EQU const_value - COAST_SAND_TILE

; bg palette values
; TilesetBGPalette indexes (see gfx/tilesets/bg_tiles.pal)
	const_def
	const PAL_BG_GRAY   ; 0
	const PAL_BG_RED    ; 1
	const PAL_BG_GREEN  ; 2
	const PAL_BG_WATER  ; 3
	const PAL_BG_YELLOW ; 4
	const PAL_BG_BROWN  ; 5
	const PAL_BG_ROOF   ; 6
	const PAL_BG_TEXT   ; 7
