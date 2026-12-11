MACRO special_bg_pal
	if "\1" === "map"
		db PAL_FOR_MAP
		map_id \2 ; map id
		shift
	elif "\1" === "landmark"
		db PAL_FOR_LANDMARK
		db \2 ; landmark
		shift
	elif "\1" === "tileset"
		db PAL_FOR_TILESET
		db \2 ; tileset
		shift
	elif "\1" === "overcast"
		db PAL_FOR_OVERCAST
	elif "\1" === "darkness"
		db PAL_FOR_DARKNESS
	else
		fail "Invalid constraint for 'special_bg_pal'."
	endc
	db (PALTYPE_\2 << 6) | (PAL_BG_\3 << 3) | (\4 - 1) ; type, first pal, pal count
	dw \5 ; source
ENDM

if !DEF(MONOCHROME)
INCLUDE "data/maps/yellow_tileset_palettes.asm"
endc

SpecialBGPalettes:
	special_bg_pal darkness,                                   SINGLE,      GRAY,   7, DarknessBGPalette
	special_bg_pal overcast,                                   TIMEOFDAY,   GRAY,   8, OvercastBGPalette
if !DEF(MONOCHROME)
	yellow_tileset_bg_pals
endc
	db 0 ; end

BlindingFlashPalette:
if !DEF(MONOCHROME)
	RGB 31, 31, 31
	RGB 08, 19, 28
	RGB 05, 05, 16
	RGB 00, 00, 00
else
	MONOCHROME_RGB_FOUR
endc

LinkTradePalette:
if !DEF(MONOCHROME)
INCLUDE "gfx/tilesets/link_trade.pal"
else
rept 6
	RGB_MONOCHROME_BLACK
	RGB_MONOCHROME_DARK
	RGB_MONOCHROME_LIGHT
	RGB_MONOCHROME_WHITE
endr
endc

DarknessBGPalette:
if !DEF(MONOCHROME)
INCLUDE "gfx/tilesets/darkness.pal"
else
	RGB_MONOCHROME BLACK, BLACK, BLACK, BLACK ; gray
	RGB_MONOCHROME BLACK, BLACK, BLACK, BLACK ; red
	RGB_MONOCHROME BLACK, BLACK, BLACK, BLACK ; green
	RGB_MONOCHROME BLACK, BLACK, BLACK, BLACK ; water
	RGB_MONOCHROME WHITE, BLACK, BLACK, BLACK ; yellow
	RGB_MONOCHROME BLACK, BLACK, BLACK, BLACK ; brown
	RGB_MONOCHROME BLACK, BLACK, BLACK, BLACK ; roof
endc

OvercastBGPalette:
INCLUDE "gfx/tilesets/bg_tiles_overcast.pal"
