MACRO newgroup
	DEF const_value += 1
	DEF __map_value__ = 1
ENDM

MACRO map_const
;\1: map id
;\2: width: in blocks
;\3: height: in blocks
	DEF GROUP_\1 EQU const_value
	DEF MAP_\1 EQU __map_value__
	DEF __map_value__ += 1
	DEF \1_WIDTH  EQU \2
	DEF \1_HEIGHT EQU \3
ENDM

; map group ids
; `newgroup` indexes are for:
; - MapGroupPointers (see data/maps/maps.asm)
; - MapGroupRoofs (see data/maps/roofs.asm)
; - RoofPals (see gfx/tilesets/roofs.pal)
; `map_const` indexes are for the sub-tables of MapGroupPointers (see data/maps/maps.asm)
; Each map also has associated data:
; - attributes (see data/maps/attributes.asm)
; - blocks (see data/maps/blocks.asm)
; - scripts and events (see data/maps/scripts.asm)
	const_def

	newgroup                                                     ;  1
	map_const DIGLETTS_CAVE,                              21, 19 ;  1
	map_const MOUNT_MOON_1F,                              15, 13 ;  2
	map_const MOUNT_MOON_B1F,                             16, 14 ;  3
	map_const MOUNT_MOON_B2F,                             16, 17 ;  4
	map_const UNDERGROUND_PATH,                            3, 25 ;  5
	map_const ROCK_TUNNEL_1F,                             15, 14 ;  6
	map_const ROCK_TUNNEL_B1F,                            15, 14 ;  7
	map_const ROCK_TUNNEL_2F,                             15, 14 ;  8
	map_const VICTORY_ROAD_1F,                            12, 13 ;  9
	map_const VICTORY_ROAD_2F,                            14, 11 ; 10
	map_const VICTORY_ROAD_3F,                            12,  9 ; 11

	newgroup                                                     ;  2
	map_const CINNABAR_POKECENTER_1F,                      6,  4 ;  1
	map_const SEAFOAM_ISLANDS_1F,                          5, 10 ;  2
	map_const SEAFOAM_ISLANDS_B1F,                        20, 10 ;  3
	map_const SEAFOAM_ISLANDS_B2F,                        20, 10 ;  4
	map_const SEAFOAM_ISLANDS_B3F,                        20, 10 ;  5
	map_const SEAFOAM_ISLANDS_B4F,                        20, 10 ;  6
	map_const ROUTE_19,                                   10, 29 ;  7
	map_const ROUTE_20,                                   55,  9 ;  8
	map_const ROUTE_21,                                   10, 48 ;  9
	map_const CINNABAR_ISLAND,                            12, 11 ; 10
	map_const POKEMON_MANSION_1F,                         15, 14 ; 11
	map_const POKEMON_MANSION_B1F,                        17, 16 ; 12
	map_const CINNABAR_LAB,                               16,  9 ; 13
	map_const ROUTE_19_BEACH_HOUSE,                        4,  4 ; 14

	newgroup                                                     ;  3
	map_const CERULEAN_GYM_BADGE_SPEECH_HOUSE,             4,  4 ;  1
	map_const CERULEAN_POLICE_STATION,                     4,  4 ;  2
	map_const CERULEAN_TRADE_SPEECH_HOUSE,                 4,  4 ;  3
	map_const CERULEAN_POKECENTER_1F,                      6,  4 ;  4
	map_const CERULEAN_GYM,                                5,  8 ;  5
	map_const CERULEAN_MART,                               6,  4 ;  6
	map_const ROUTE_10_POKECENTER_1F,                      6,  4 ;  7
	map_const POWER_PLANT,                                10,  9 ;  8
	map_const BILLS_HOUSE,                                 4,  4 ;  9
	map_const ROUTE_4,                                    33, 10 ; 10
	map_const ROUTE_24,                                   14, 20 ; 11
	map_const ROUTE_25,                                   17, 20 ; 12
	map_const CERULEAN_CITY,                              20, 15 ; 13
	map_const CERULEAN_CAVE_1F,                           17, 12 ; 14
	map_const CERULEAN_CAVE_2F,                           17, 11 ; 15
	map_const CERULEAN_CAVE_B1F,                          17, 11 ; 16
	map_const CERULEAN_BIKE_SHOP,                          4,  4 ; 17

	newgroup                                                     ;  4
	map_const ROUTE_6,                                    15, 18 ;  1
	map_const ROUTE_11,                                   26,  9 ;  2
	map_const VERMILION_CITY,                             20, 18 ;  3
	map_const VERMILION_HOUSE_FISHING_SPEECH_HOUSE,        4,  4 ;  4
	map_const VERMILION_POKECENTER_1F,                     6,  4 ;  5
	map_const POKEMON_FAN_CLUB,                            5,  4 ;  6
	map_const VERMILION_MAGNET_TRAIN_SPEECH_HOUSE,         4,  4 ;  7
	map_const VERMILION_MART,                              6,  4 ;  8
	map_const VERMILION_HOUSE_DIGLETTS_CAVE_SPEECH_HOUSE,  4,  4 ;  9
	map_const VERMILION_GYM,                               5,  9 ; 10
	map_const ROUTE_6_SAFFRON_GATE,                        5,  4 ; 11
	map_const ROUTE_6_UNDERGROUND_PATH_ENTRANCE,           4,  4 ; 12
	map_const ROUTE_11_GATE,                               5,  5 ; 13
	map_const ROUTE_11_GATE_2F,                            4,  4 ; 14

	newgroup                                                     ;  5
	map_const ROUTE_1,                                    12, 18 ;  1
	map_const PALLET_TOWN,                                10,  9 ;  2
	map_const REDS_HOUSE_1F,                               4,  4 ;  3
	map_const REDS_HOUSE_2F,                               4,  4 ;  4
	map_const BLUES_HOUSE_1F,                              4,  4 ;  5
	map_const BLUES_HOUSE_2F,                              4,  4 ;  6
	map_const OAKS_LAB,                                    5,  6 ;  7

	newgroup                                                     ;  6
	map_const ROUTE_2_NORTH,                              10, 18 ;  1
	map_const ROUTE_3,                                    38, 13 ;  2
	map_const PEWTER_CITY,                                20, 19 ;  3
	map_const PEWTER_NIDORAN_SPEECH_HOUSE,                 4,  4 ;  4
	map_const PEWTER_GYM,                                  5,  7 ;  5
	map_const PEWTER_MART,                                 6,  4 ;  6
	map_const PEWTER_POKECENTER_1F,                        6,  4 ;  7
	map_const PEWTER_SNOOZE_SPEECH_HOUSE,                  4,  4 ;  8
	map_const PEWTER_MUSEUM_OF_SCIENCE_1F,                10,  4 ;  9
	map_const PEWTER_MUSEUM_OF_SCIENCE_2F,                 7,  4 ; 10

	newgroup                                                     ;  7
	map_const ROUTE_22,                                   19,  9 ;  1
	map_const ROUTE_23_NORTH,                             12, 38 ;  2
	map_const ROUTE_23_SOUTH,                             12, 32 ;  3
	map_const INDIGO_PLATEAU,                             12, 13 ;  4
	map_const INDIGO_PLATEAU_POKECENTER_1F,                8,  7 ;  5
	map_const WILLS_ROOM,                                  5,  9 ;  6
	map_const KOGAS_ROOM,                                  5,  9 ;  7
	map_const BRUNOS_ROOM,                                 5,  9 ;  8
	map_const KARENS_ROOM,                                 5,  9 ;  9
	map_const LANCES_ROOM,                                 7, 12 ; 10
	map_const HALL_OF_FAME,                                5,  7 ; 11

	newgroup                                                     ;  8
	map_const ROUTE_12_SOUTH,                             10, 44 ;  1
	map_const ROUTE_13,                                   35, 10 ;  2
	map_const ROUTE_14,                                    9, 19 ;  3
	map_const ROUTE_15,                                   20,  9 ;  4
	map_const ROUTE_18_EAST,                              12, 11 ;  5
	map_const FUCHSIA_CITY,                               20, 18 ;  6
	map_const FUCHSIA_MART,                                6,  4 ;  7
	map_const FUCHSIA_GYM,                                 5,  9 ;  8
	map_const FUCHSIA_BILL_SPEECH_HOUSE,                   4,  4 ;  9
	map_const FUCHSIA_FISHING_SPEECH_HOUSE,                4,  4 ; 10
	map_const FUCHSIA_SAFARI_BALL_HOUSE,                   4,  4 ; 11
	map_const FUCHSIA_POKECENTER_1F,                       6,  4 ; 12
	map_const SAFARI_ZONE_WARDENS_HOME,                    5,  4 ; 13
	map_const SAFARI_ZONE_FUCHSIA_GATE,                    5,  4 ; 14
	map_const ROUTE_12_GATE,                               5,  5 ; 15
	map_const ROUTE_12_GATE_2F,                            4,  4 ; 16
	map_const ROUTE_15_FUCHSIA_GATE,                       5,  5 ; 17
	map_const ROUTE_15_FUCHSIA_GATE_2F,                    4,  4 ; 18
	map_const ROUTE_19_FUCHSIA_GATE,                       5,  4 ; 19
	map_const ROUTE_12_SUPER_ROD_HOUSE,                    4,  4 ; 20

	newgroup                                                     ;  9
	map_const ROUTE_8,                                    26, 11 ;  1
	map_const ROUTE_8_SAFFRON_GATE,                        5,  4 ;  2
	map_const ROUTE_10_SOUTH,                             10,  9 ;  3
	map_const ROUTE_12_NORTH,                             10,  9 ;  4
	map_const LAVENDER_TOWN,                              10, 10 ;  5
	map_const LAVENDER_POKECENTER_1F,                      6,  4 ;  6
	map_const MR_FUJIS_HOUSE,                              5,  4 ;  7
	map_const LAVENDER_TOWN_SPEECH_HOUSE,                  4,  4 ;  8
	map_const LAVENDER_NAME_RATER,                         4,  4 ;  9
	map_const LAVENDER_MART,                               6,  4 ; 10
	map_const ROUTE_16_WEST,                              31, 13 ; 11

	newgroup                                                     ; 10
	map_const POKECENTER_2F,                               8,  4 ;  1
	map_const TRADE_CENTER,                                5,  4 ;  2
	map_const COLOSSEUM,                                   5,  4 ;  3

	newgroup                                                     ; 11
	map_const ROUTE_7,                                    10,  7 ;  1
	map_const ROUTE_16_EAST,                               6,  6 ;  2
	map_const ROUTE_17_NORTH,                              9, 10 ;  3
	map_const ROUTE_17_SOUTH,                             10, 62 ;  4
	map_const ROUTE_18_WEST,                              12,  9 ;  5
	map_const CELADON_CITY,                               22, 18 ;  6
	map_const CELADON_DEPT_STORE_1F,                       8,  4 ;  7
	map_const CELADON_DEPT_STORE_2F,                       8,  4 ;  8
	map_const CELADON_DEPT_STORE_3F,                       8,  4 ;  9
	map_const CELADON_DEPT_STORE_4F,                       8,  4 ; 10
	map_const CELADON_DEPT_STORE_5F,                       8,  4 ; 11
	map_const CELADON_DEPT_STORE_ROOF,                    13,  6 ; 12
	map_const CELADON_DEPT_STORE_ELEVATOR,                 2,  2 ; 13
	map_const CELADON_MANSION_1F,                          4,  5 ; 14
	map_const CELADON_MANSION_2F,                          4,  5 ; 15
	map_const CELADON_MANSION_3F,                          4,  5 ; 16
	map_const CELADON_MANSION_ROOF,                        9,  7 ; 17
	map_const CELADON_MANSION_ROOF_HOUSE,                  4,  4 ; 18
	map_const CELADON_POKECENTER_1F,                       6,  4 ; 19
	map_const CELADON_GAME_CORNER,                        10,  7 ; 20
	map_const CELADON_GAME_CORNER_PRIZE_ROOM,              4,  4 ; 21
	map_const CELADON_GYM,                                 5,  9 ; 22
	map_const CELADON_CAFE,                                6,  4 ; 23
	map_const CELADON_CHIEF_HOUSE,                         4,  4 ; 24
	map_const CELADON_HOTEL_1F,                            9,  4 ; 25
	map_const ROUTE_16_FUCHSIA_SPEECH_HOUSE,               4,  4 ; 26
	map_const ROUTE_16_GATE,                               5,  4 ; 27
	map_const ROUTE_16_17_GATE,                            5,  5 ; 28
	map_const ROUTE_16_17_GATE_2F,                         4,  4 ; 29
	map_const ROUTE_7_SAFFRON_GATE,                        5,  4 ; 30
	map_const ROUTE_18_GATE,                               5,  5 ; 31
	map_const ROUTE_18_GATE_2F,                            4,  4 ; 32
	map_const ROCKET_HIDEOUT_B1F,                         11, 14 ; 33
	map_const ROCKET_HIDEOUT_B2F,                         15, 11 ; 34
	map_const ROCKET_HIDEOUT_B3F,                         11, 12 ; 35
	map_const ROCKET_HIDEOUT_B4F,                         11, 12 ; 36
	map_const ROCKET_HIDEOUT_ELEVATOR,                     2,  2 ; 37

	newgroup                                                     ; 12
	map_const ROUTE_2_SOUTH,                              12, 18 ;  1
	map_const VIRIDIAN_CITY,                              20, 18 ;  2
	map_const VIRIDIAN_GYM,                                7, 22 ;  3
	map_const VIRIDIAN_NICKNAME_SPEECH_HOUSE,              4,  4 ;  4
	map_const VIRIDIAN_SCHOOL_HOUSE,                       4,  5 ;  5
	map_const VIRIDIAN_MART,                               6,  4 ;  6
	map_const VIRIDIAN_POKECENTER_1F,                      6,  4 ;  7
	map_const ROUTE_2_NUGGET_SPEECH_HOUSE,                 4,  4 ;  8
	map_const ROUTE_2_GATE,                                5,  4 ;  9
	map_const POKEMON_LEAGUE_GATE,                        11,  9 ; 10
	map_const VIRIDIAN_FOREST,                            19, 26 ; 11
	map_const VIRIDIAN_FOREST_VIRIDIAN_GATE,               5,  4 ; 12
	map_const VIRIDIAN_FOREST_PEWTER_GATE,                 5,  4 ; 13
	map_const ROUTE_1_VIRIDIAN_GATE,                       5,  4 ; 14

	newgroup                                                     ; 13
	map_const FIGHTING_DOJO,                               5,  6 ;  1
	map_const SAFFRON_GYM,                                10,  9 ;  2
	map_const SAFFRON_MART,                                6,  4 ;  3
	map_const SAFFRON_POKECENTER_1F,                       6,  4 ;  4
	map_const MR_PSYCHICS_HOUSE,                           4,  4 ;  5
	map_const SILPH_CO_1F,                                 8,  5 ;  6
	map_const SILPH_CO_2F,                                 8,  5 ;  7
	map_const SILPH_CO_3F,                                 8,  5 ;  8
	map_const COPYCATS_HOUSE_1F,                           4,  4 ;  9
	map_const COPYCATS_HOUSE_2F,                           4,  3 ; 10
	map_const ROUTE_5,                                    10, 17 ; 11
	map_const ROUTE_5_UNDERGROUND_PATH_ENTRANCE,           4,  4 ; 12
	map_const ROUTE_5_SAFFRON_CITY_GATE,                   5,  4 ; 13
	map_const SAFFRON_BOOK_SPEECH_HOUSE,                   4,  4 ; 14

	newgroup                                                     ; 14
	map_const ROUTE_9,                                    26,  9 ;  1
	map_const ROUTE_10_NORTH,                             10, 29 ;  2

	newgroup                                                     ; 15
	map_const SAFARI_ZONE_HUB,                            17, 16 ;  1
	map_const SAFARI_ZONE_EAST,                           17, 15 ;  2
	map_const SAFARI_ZONE_NORTH,                          22, 20 ;  3
	map_const SAFARI_ZONE_WEST,                           17, 15 ;  4
	map_const SAFARI_ZONE_HUB_REST_HOUSE,                  4,  4 ;  5
	map_const SAFARI_ZONE_EAST_REST_HOUSE,                 4,  4 ;  6
	map_const SAFARI_ZONE_NORTH_REST_HOUSE,                4,  4 ;  7
	map_const SAFARI_ZONE_WEST_REST_HOUSE_1,               4,  4 ;  8
	map_const SAFARI_ZONE_WEST_REST_HOUSE_2,               4,  4 ;  9

	newgroup                                                     ; 16
	map_const SAFFRON_CITY,                               20, 19 ;  1

	newgroup                                                     ; 17
	map_const ROUTE_16_NORTH,                             11,  5 ;  1

DEF NUM_MAP_GROUPS EQU const_value ; 17
