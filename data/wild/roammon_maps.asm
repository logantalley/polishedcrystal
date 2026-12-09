; Placeholder Kanto route ring; Yellow has no roamers (removed in M3b).

MACRO roam_map
	map_id \1
	db _NARG - 1
	for i, 2, _NARG + 1
		map_id \<i>
	endr
	db 0
	DEF list_index += 1
ENDM

RoamMaps:
	list_start
	roam_map ROUTE_1, ROUTE_16, ROUTE_2
	roam_map ROUTE_2, ROUTE_1, ROUTE_3
	roam_map ROUTE_3, ROUTE_2, ROUTE_4
	roam_map ROUTE_4, ROUTE_3, ROUTE_5
	roam_map ROUTE_5, ROUTE_4, ROUTE_6
	roam_map ROUTE_6, ROUTE_5, ROUTE_7
	roam_map ROUTE_7, ROUTE_6, ROUTE_8
	roam_map ROUTE_8, ROUTE_7, ROUTE_9
	roam_map ROUTE_9, ROUTE_8, ROUTE_10
	roam_map ROUTE_10, ROUTE_9, ROUTE_11
	roam_map ROUTE_11, ROUTE_10, ROUTE_12
	roam_map ROUTE_12, ROUTE_11, ROUTE_13
	roam_map ROUTE_13, ROUTE_12, ROUTE_14
	roam_map ROUTE_14, ROUTE_13, ROUTE_15
	roam_map ROUTE_15, ROUTE_14, ROUTE_16
	roam_map ROUTE_16, ROUTE_15, ROUTE_1
	assert_list_length NUM_ROAMMON_MAPS
	db -1
