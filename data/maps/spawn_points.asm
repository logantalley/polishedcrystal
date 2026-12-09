MACRO spawn
; map, x, y
	map_id \1
	db \2, \3
ENDM

SpawnPoints:
; entries correspond to SPAWN_* constants
	table_width 4

	spawn REDS_HOUSE_2F,  3,  6 ; Yellow new game

	spawn PALLET_TOWN,       5,  6
	spawn VIRIDIAN_CITY,    23, 26
	spawn PEWTER_CITY,      13, 26
	spawn ROUTE_4,          11,  6
	spawn CERULEAN_CITY,    19, 18
	spawn ROUTE_10,         11, 20
	spawn VERMILION_CITY,   11,  4
	spawn LAVENDER_TOWN,     3,  6
	spawn SAFFRON_CITY,      9, 30
	spawn CELADON_CITY,     41, 10
	spawn FUCHSIA_CITY,     19, 28
	spawn CINNABAR_ISLAND,  11, 12
	spawn INDIGO_PLATEAU,    9,  6

	spawn N_A,                        -1, -1

	assert_table_length NUM_SPAWNS + 1
