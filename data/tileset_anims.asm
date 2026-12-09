MACRO? tileframe
;\1: function pointer
;\2: "$b:xx" VRAM bank and address (optional parameter to function)
	if _NARG == 2
		assert STRLEN("\2") == STRLEN("$b:xx") && \
			STRSLICE("\2", 0, 1) === "$" && STRSLICE("\2", 2, 3) === ":", \
			"\2 is not a valid VRAM $bank:id"
		REDEF tileframe_bank EQUS STRSLICE("\2", 1, 2)
		REDEF tileframe_id EQUS STRSLICE("\2", 3, 5)
		DEF tile_bank = ${tileframe_bank}
		assert tile_bank == 0 || tile_bank == 1, "${x:tile_bank} is not a valid VRAM bank"
		DEF tile_id = ${tileframe_id}
		assert $00 <= tile_id && tile_id <= $ff, "${02x:tile_id} is not a valid tile ID"
		if tile_id < $80
			dw (vTiles2 tile tile_id) | tile_bank
		else
			dw (vTiles1 tile (tile_id - $80)) | tile_bank
		endc
	else
		dw 0
	endc
	dw \1 ; function
ENDM

INCLUDE "data/tilesets/yellow_tileset_anims.asm"
