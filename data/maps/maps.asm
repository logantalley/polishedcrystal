MACRO map
;\1: map name: for the MapAttributes pointer (see data/maps/attributes.asm)
;\2: tileset: a TILESET_* constant
;\3: environment: TOWN, ROUTE, ISOLATED, INDOOR, GATE, CAVE, or DUNGEON
;\4: location sign: a SIGN_* constant
;\5: location: from constants/landmark_constants.asm
;\6: music: a MUSIC_* constant
;\7: phone service flag: TRUE to prevent phone calls
;\8: time of day: a PALETTE_* constant
	db \2
	dn \4, \3
	dw \1_MapAttributes
	db \5, \6
	dn \7, \8
ENDM

; Any tools generating an overworld map stitch image should include TOWN, ROUTE, and
; ISOLATED maps, minus any commented "no-stitch", plus any commented "yes-stitch".

INCLUDE "data/maps/yellow_maps.asm"
