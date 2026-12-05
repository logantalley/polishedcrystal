MACRO overcast_area
	assert const_value < $ff, "overcast_area overflow"
	const \1
	for x, 2, _NARG + 1
		map_id \<x>
	endr
	db -1 ; terminator
ENDM

RandomAliasedOvercastMapGroups:
	const_def NUM_MAP_GROUPS + 1 ; aliased groups start after normal groups

MACRO overcast_map
	const_skip
	if !DEF(GROUP_\1) && STRFIND("\1", "AREA_") == 0
		db \1, 0
	else
		map_id \1
	endc
ENDM

; Yellow port: no map is overcast (Yellow has no weather); GetOvercastIndex
; (engine/events/overcast.asm) always returns NOT_OVERCAST. To bring PC's
; random daily overcast back, remove its early return; this list is Yellow's
; Kanto towns and routes.
RandomOvercastMaps:
	const_def
	overcast_map CELADON_CITY
	overcast_map CERULEAN_CITY
	overcast_map CINNABAR_ISLAND
	overcast_map FUCHSIA_CITY
	overcast_map INDIGO_PLATEAU
	overcast_map LAVENDER_TOWN
	overcast_map PALLET_TOWN
	overcast_map PEWTER_CITY
	overcast_map ROUTE_1
	overcast_map ROUTE_3
	overcast_map ROUTE_4
	overcast_map ROUTE_5
	overcast_map ROUTE_6
	overcast_map ROUTE_7
	overcast_map ROUTE_8
	overcast_map ROUTE_9
	overcast_map ROUTE_11
	overcast_map ROUTE_13
	overcast_map ROUTE_14
	overcast_map ROUTE_15
	overcast_map ROUTE_19
	overcast_map ROUTE_20
	overcast_map ROUTE_21
	overcast_map ROUTE_22
	overcast_map ROUTE_23
	overcast_map ROUTE_24
	overcast_map ROUTE_25
	overcast_map SAFFRON_CITY
	overcast_map VERMILION_CITY
	overcast_map VIRIDIAN_CITY
	overcast_map ROUTE_2
	overcast_map ROUTE_10
	overcast_map ROUTE_12
	overcast_map ROUTE_16
	overcast_map ROUTE_17
	overcast_map ROUTE_18
	DEF NUM_OVERCAST_MAPS EQU const_value
