MACRO map_attributes
; label, map, border block
	REDEF CURRENT_MAP_ID EQUS "\2"
	DEF CURRENT_MAP_WIDTH = \2_WIDTH
	DEF CURRENT_MAP_HEIGHT = \2_HEIGHT
\1_MapAttributes::
	db \3, \2_HEIGHT, \2_WIDTH
	dba \1_BlockData, \1_MapScriptHeader
	db MAP_CONNECTIONS_\2
	DEF MAP_CONNECTIONS_\2 = 0
ENDM

MACRO fake_connection
; This is a no-op dummy macro to aid any tools generating an overworld map stitch image,
; since (a) adjacent maps may not have an in-game `connection`, and (b) maps may overlap
; with some shared duplicated blocks.
;\1: direction
;\2: map name
;\3: map id
;\4: offset of the target map relative to the current map
;    (x offset for east/west, y offset for north/south)
;\5: distance of the target map relative to the current map, if specified
;    (negative for overlap, with the target map underneath the current map)
; The offset and distance may have a .5 to indicate adjustments by 16px instead of 32px.
	assert _NARG == 4 || _NARG == 5
	assert "\1" === "north" || "\1" === "south" || "\1" === "west" || "\1" === "east"
	assert DEF(GROUP_\3) && DEF(MAP_\3)
ENDM

INCLUDE "data/maps/yellow_attributes.asm"
