; Kanto spawn points from Yellow fly warps (generated)
; x, y as in Yellow special_warps.asm

SpawnPoints:
; entries correspond to SPAWN_* constants
	table_width 4

	spawn REDS_HOUSE_2F,             3,  6 ; SPAWN_HOME (Yellow NewGameWarp)
	spawn PALLET_TOWN,                5,  6 ; SPAWN_PALLET
	spawn VIRIDIAN_CITY,             23, 26 ; SPAWN_VIRIDIAN
	spawn PEWTER_CITY,               13, 26 ; SPAWN_PEWTER
	spawn CERULEAN_CITY,             19, 18 ; SPAWN_CERULEAN
	spawn LAVENDER_TOWN,              3,  6 ; SPAWN_LAVENDER
	spawn VERMILION_CITY,            11,  4 ; SPAWN_VERMILION
	spawn CELADON_CITY,              41, 10 ; SPAWN_CELADON
	spawn FUCHSIA_CITY,              19, 28 ; SPAWN_FUCHSIA
	spawn CINNABAR_ISLAND,           11, 12 ; SPAWN_CINNABAR
	spawn INDIGO_PLATEAU,             9,  6 ; SPAWN_INDIGO
	spawn SAFFRON_CITY,               9, 30 ; SPAWN_SAFFRON
	spawn ROUTE_4,                   11,  6 ; SPAWN_MT_MOON
	spawn ROUTE_10,                  11, 20 ; SPAWN_ROCK_TUNNEL

	spawn N_A,                       -1, -1
	assert_table_length NUM_SPAWNS + 1
