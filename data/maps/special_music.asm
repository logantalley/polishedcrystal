; Functions are defined in home/audio.asm.
; Specifying GetMapMusic makes the Bicycle and Surf music not play.

MACRO music_map
	map_id \1
	dw \2
ENDM

SpecialMusicMaps:
	music_map ROUTE_23_NORTH,              GetMapMusic
	music_map ROUTE_23_SOUTH,              GetMapMusic
	music_map INDIGO_PLATEAU,              GetMapMusic
	music_map ROUTE_17_NORTH,              GetCyclingRoadMusic
	music_map ROUTE_17_SOUTH,              GetCyclingRoadMusic
	music_map ROUTE_18_WEST,               GetCyclingRoadMusic
	db 0 ; end
