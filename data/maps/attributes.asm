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

	map_attributes PewterCity, PEWTER_CITY, $f
	connection south, Route2North, ROUTE_2_NORTH, 5
	connection east, Route3, ROUTE_3, 4

	map_attributes Route2North, ROUTE_2_NORTH, $f
	connection north, PewterCity, PEWTER_CITY, -5
	connection south, Route2South, ROUTE_2_SOUTH, -2

	map_attributes Route2South, ROUTE_2_SOUTH, $f
	connection north, Route2North, ROUTE_2_NORTH, 2
	connection south, ViridianCity, VIRIDIAN_CITY, -3
	connection east, Route16West, ROUTE_16_WEST, 7

	map_attributes ViridianCity, VIRIDIAN_CITY, $f
	connection north, Route2South, ROUTE_2_SOUTH, 3
	connection south, Route1, ROUTE_1, 5
	connection west, Route22, ROUTE_22, 4

	map_attributes Route22, ROUTE_22, $2c
	connection east, ViridianCity, VIRIDIAN_CITY, -4
	fake_connection north, Route23South, ROUTE_23_SOUTH, -7, 2

	map_attributes Route1, ROUTE_1, $f
	connection north, ViridianCity, VIRIDIAN_CITY, -5
	connection south, PalletTown, PALLET_TOWN, 1

	map_attributes PalletTown, PALLET_TOWN, $f
	connection north, Route1, ROUTE_1, -1
	connection south, Route21, ROUTE_21, 0

	map_attributes Route21, ROUTE_21, $0
	connection north, PalletTown, PALLET_TOWN, 0
	connection south, CinnabarIsland, CINNABAR_ISLAND, 0

	map_attributes CinnabarIsland, CINNABAR_ISLAND, $0
	connection north, Route21, ROUTE_21, 0
	connection east, Route20, ROUTE_20, 2

	map_attributes Route20, ROUTE_20, $0
	connection west, CinnabarIsland, CINNABAR_ISLAND, -2
	connection east, Route19, ROUTE_19, -20

	map_attributes Route19, ROUTE_19, $0
	connection north, FuchsiaCity, FUCHSIA_CITY, 0
	connection west, Route20, ROUTE_20, 20

	map_attributes FuchsiaCity, FUCHSIA_CITY, $f
	connection south, Route19, ROUTE_19, 0
	connection west, Route18East, ROUTE_18_EAST, 7
	connection east, Route15, ROUTE_15, 9

	map_attributes Route18East, ROUTE_18_EAST, $0
	connection west, Route18West, ROUTE_18_WEST, 0
	connection east, FuchsiaCity, FUCHSIA_CITY, -7

	map_attributes Route18West, ROUTE_18_WEST, $0
	connection north, Route17South, ROUTE_17_SOUTH, 0
	connection east, Route18East, ROUTE_18_EAST, 0

	map_attributes Route17South, ROUTE_17_SOUTH, $0
	connection north, Route17North, ROUTE_17_NORTH, 0
	connection south, Route18West, ROUTE_18_WEST, 0

	map_attributes Route17North, ROUTE_17_NORTH, $f
	connection south, Route17South, ROUTE_17_SOUTH, 0

	map_attributes Route16East, ROUTE_16_EAST, $f
	connection east, CeladonCity, CELADON_CITY, -10

	map_attributes Route16North, ROUTE_16_NORTH, $f
	connection west, Route16West, ROUTE_16_WEST, 0
	fake_connection east, Route16East, ROUTE_16_EAST, 1, -3
	fake_connection south, Route17North, ROUTE_17_NORTH, 3, -2

	map_attributes Route16West, ROUTE_16_WEST, $f
	connection west, Route2South, ROUTE_2_SOUTH, -7
	connection east, Route16North, ROUTE_16_NORTH, 0

	map_attributes CeladonCity, CELADON_CITY, $f
	connection west, Route16East, ROUTE_16_EAST, 10
	connection east, Route7, ROUTE_7, 5

	map_attributes Route7, ROUTE_7, $f
	connection west, CeladonCity, CELADON_CITY, -5
	connection east, SaffronCity, SAFFRON_CITY, -6

	map_attributes Route15, ROUTE_15, $f
	connection west, FuchsiaCity, FUCHSIA_CITY, -9
	connection east, Route14, ROUTE_14, -10

	map_attributes Route14, ROUTE_14, $0
	connection north, Route13, ROUTE_13, 0
	connection west, Route15, ROUTE_15, 10

	map_attributes Route13, ROUTE_13, $0
	connection north, Route12South, ROUTE_12_SOUTH, 25
	connection south, Route14, ROUTE_14, 0

	map_attributes Route12North, ROUTE_12_NORTH, $0
	connection north, LavenderTown, LAVENDER_TOWN, 0
	connection south, Route12South, ROUTE_12_SOUTH, 0

	map_attributes Route12South, ROUTE_12_SOUTH, $0
	connection north, Route12North, ROUTE_12_NORTH, 0
	connection south, Route13, ROUTE_13, -25
	connection west, Route11, ROUTE_11, 17

	map_attributes Route11, ROUTE_11, $f
	connection west, VermilionCity, VERMILION_CITY, -3
	connection east, Route12South, ROUTE_12_SOUTH, -17

	map_attributes LavenderTown, LAVENDER_TOWN, $2c
	connection north, Route10South, ROUTE_10_SOUTH, 0
	connection south, Route12North, ROUTE_12_NORTH, 0
	connection west, Route8, ROUTE_8, 0

	map_attributes VermilionCity, VERMILION_CITY, $0
	connection north, Route6, ROUTE_6, 2
	connection east, Route11, ROUTE_11, 3

	map_attributes Route6, ROUTE_6, $f
	connection north, SaffronCity, SAFFRON_CITY, -2
	connection south, VermilionCity, VERMILION_CITY, -2

	map_attributes SaffronCity, SAFFRON_CITY, $f
	connection north, Route5, ROUTE_5, 5
	connection south, Route6, ROUTE_6, 2
	connection west, Route7, ROUTE_7, 6
	connection east, Route8, ROUTE_8, 4

	map_attributes Route5, ROUTE_5, $f
	connection north, CeruleanCity, CERULEAN_CITY, -5
	connection south, SaffronCity, SAFFRON_CITY, -5

	map_attributes CeruleanCity, CERULEAN_CITY, $f
	connection north, Route24, ROUTE_24, 0
	connection south, Route5, ROUTE_5, 5
	connection west, Route4, ROUTE_4, 1
	connection east, Route9, ROUTE_9, 3

	map_attributes Route24, ROUTE_24, $2c
	connection south, CeruleanCity, CERULEAN_CITY, 0
	connection east, Route25, ROUTE_25, 0

	map_attributes Route25, ROUTE_25, $2c
	connection west, Route24, ROUTE_24, 0

	map_attributes Route3, ROUTE_3, $2c
	connection west, PewterCity, PEWTER_CITY, -4

	map_attributes Route4, ROUTE_4, $2c
	connection east, CeruleanCity, CERULEAN_CITY, -1

	map_attributes Route8, ROUTE_8, $2c
	connection west, SaffronCity, SAFFRON_CITY, -4
	connection east, LavenderTown, LAVENDER_TOWN, 0

	map_attributes Route9, ROUTE_9, $2c
	connection west, CeruleanCity, CERULEAN_CITY, -3
	connection east, Route10North, ROUTE_10_NORTH, -6

	map_attributes Route10North, ROUTE_10_NORTH, $2c
	connection west, Route9, ROUTE_9, 6

	map_attributes Route10South, ROUTE_10_SOUTH, $2c
	connection south, LavenderTown, LAVENDER_TOWN, 0

	map_attributes Route23North, ROUTE_23_NORTH, $2c
	connection north, IndigoPlateau, INDIGO_PLATEAU, 0
	connection south, Route23South, ROUTE_23_SOUTH, 0

	map_attributes Route23South, ROUTE_23_SOUTH, $2c
	connection north, Route23North, ROUTE_23_NORTH, 0

	map_attributes IndigoPlateau, INDIGO_PLATEAU, $2c
	connection south, Route23North, ROUTE_23_NORTH, 0

	map_attributes DiglettsCave, DIGLETTS_CAVE, $9
	map_attributes MountMoon1F, MOUNT_MOON_1F, $9
	map_attributes MountMoonB1F, MOUNT_MOON_B1F, $9
	map_attributes MountMoonB2F, MOUNT_MOON_B2F, $9
	map_attributes UndergroundPath, UNDERGROUND_PATH, $0
	map_attributes RockTunnel1F, ROCK_TUNNEL_1F, $9
	map_attributes RockTunnelB1F, ROCK_TUNNEL_B1F, $9
	map_attributes RockTunnel2F, ROCK_TUNNEL_2F, $9
	map_attributes VictoryRoad1F, VICTORY_ROAD_1F, $9
	map_attributes VictoryRoad2F, VICTORY_ROAD_2F, $9
	map_attributes VictoryRoad3F, VICTORY_ROAD_3F, $9
	map_attributes CinnabarPokeCenter1F, CINNABAR_POKECENTER_1F, $0
	map_attributes Route19FuchsiaGate, ROUTE_19_FUCHSIA_GATE, $0
	map_attributes SeafoamIslands1F, SEAFOAM_ISLANDS_1F, $9
	map_attributes SeafoamIslandsB1F, SEAFOAM_ISLANDS_B1F, $9
	map_attributes SeafoamIslandsB2F, SEAFOAM_ISLANDS_B2F, $9
	map_attributes SeafoamIslandsB3F, SEAFOAM_ISLANDS_B3F, $9
	map_attributes SeafoamIslandsB4F, SEAFOAM_ISLANDS_B4F, $9
	map_attributes CeruleanGymBadgeSpeechHouse, CERULEAN_GYM_BADGE_SPEECH_HOUSE, $0
	map_attributes CeruleanPoliceStation, CERULEAN_POLICE_STATION, $0
	map_attributes CeruleanTradeSpeechHouse, CERULEAN_TRADE_SPEECH_HOUSE, $0
	map_attributes CeruleanPokeCenter1F, CERULEAN_POKECENTER_1F, $0
	map_attributes CeruleanGym, CERULEAN_GYM, $0
	map_attributes CeruleanMart, CERULEAN_MART, $0
	map_attributes CeruleanBikeShop, CERULEAN_BIKE_SHOP, $0
	map_attributes Route10PokeCenter1F, ROUTE_10_POKECENTER_1F, $0
	map_attributes PowerPlant, POWER_PLANT, $0
	map_attributes BillsHouse, BILLS_HOUSE, $0
	map_attributes VermilionHouseFishingSpeechHouse, VERMILION_HOUSE_FISHING_SPEECH_HOUSE, $0
	map_attributes VermilionPokeCenter1F, VERMILION_POKECENTER_1F, $0
	map_attributes PokemonFanClub, POKEMON_FAN_CLUB, $0
	map_attributes VermilionMagnetTrainSpeechHouse, VERMILION_MAGNET_TRAIN_SPEECH_HOUSE, $0
	map_attributes VermilionMart, VERMILION_MART, $0
	map_attributes VermilionHouseDiglettsCaveSpeechHouse, VERMILION_HOUSE_DIGLETTS_CAVE_SPEECH_HOUSE, $0
	map_attributes VermilionGym, VERMILION_GYM, $0
	map_attributes Route6SaffronGate, ROUTE_6_SAFFRON_GATE, $0
	map_attributes Route6UndergroundPathEntrance, ROUTE_6_UNDERGROUND_PATH_ENTRANCE, $0
	map_attributes Route11Gate, ROUTE_11_GATE, $0
	map_attributes Route11Gate2F, ROUTE_11_GATE_2F, $0
	map_attributes RedsHouse1F, REDS_HOUSE_1F, $0
	map_attributes RedsHouse2F, REDS_HOUSE_2F, $0
	map_attributes BluesHouse1F, BLUES_HOUSE_1F, $0
	map_attributes BluesHouse2F, BLUES_HOUSE_2F, $0
	map_attributes OaksLab, OAKS_LAB, $0
	map_attributes PewterNidoranSpeechHouse, PEWTER_NIDORAN_SPEECH_HOUSE, $0
	map_attributes PewterGym, PEWTER_GYM, $0
	map_attributes PewterMart, PEWTER_MART, $0
	map_attributes PewterPokeCenter1F, PEWTER_POKECENTER_1F, $0
	map_attributes PewterSnoozeSpeechHouse, PEWTER_SNOOZE_SPEECH_HOUSE, $0
	map_attributes IndigoPlateauPokecenter1F, INDIGO_PLATEAU_POKECENTER_1F, $0
	map_attributes WillsRoom, WILLS_ROOM, $0
	map_attributes KogasRoom, KOGAS_ROOM, $0
	map_attributes BrunosRoom, BRUNOS_ROOM, $0
	map_attributes KarensRoom, KARENS_ROOM, $0
	map_attributes LancesRoom, LANCES_ROOM, $0
	map_attributes HallOfFame, HALL_OF_FAME, $0
	map_attributes FuchsiaMart, FUCHSIA_MART, $0
	map_attributes FuchsiaGym, FUCHSIA_GYM, $0
	map_attributes FuchsiaBillSpeechHouse, FUCHSIA_BILL_SPEECH_HOUSE, $0
	map_attributes FuchsiaFishingSpeechHouse, FUCHSIA_FISHING_SPEECH_HOUSE, $0
	map_attributes FuchsiaSafariBallHouse, FUCHSIA_SAFARI_BALL_HOUSE, $0
	map_attributes FuchsiaPokeCenter1F, FUCHSIA_POKECENTER_1F, $0
	map_attributes SafariZoneWardensHome, SAFARI_ZONE_WARDENS_HOME, $0
	map_attributes Route12Gate, ROUTE_12_GATE, $0
	map_attributes Route12Gate2F, ROUTE_12_GATE_2F, $0
	map_attributes Route15FuchsiaGate, ROUTE_15_FUCHSIA_GATE, $0
	map_attributes Route15FuchsiaGate2F, ROUTE_15_FUCHSIA_GATE_2F, $0
	map_attributes LavenderPokeCenter1F, LAVENDER_POKECENTER_1F, $0
	map_attributes MrFujisHouse, MR_FUJIS_HOUSE, $0
	map_attributes LavenderTownSpeechHouse, LAVENDER_TOWN_SPEECH_HOUSE, $0
	map_attributes LavenderNameRater, LAVENDER_NAME_RATER, $0
	map_attributes LavenderMart, LAVENDER_MART, $0
	map_attributes Route8SaffronGate, ROUTE_8_SAFFRON_GATE, $0
	map_attributes Route12SuperRodHouse, ROUTE_12_SUPER_ROD_HOUSE, $0
	map_attributes PokeCenter2F, POKECENTER_2F, $0
	map_attributes TradeCenter, TRADE_CENTER, $0
	map_attributes Colosseum, COLOSSEUM, $0
	map_attributes CeladonDeptStore1F, CELADON_DEPT_STORE_1F, $0
	map_attributes CeladonDeptStore2F, CELADON_DEPT_STORE_2F, $0
	map_attributes CeladonDeptStore3F, CELADON_DEPT_STORE_3F, $0
	map_attributes CeladonDeptStore4F, CELADON_DEPT_STORE_4F, $0
	map_attributes CeladonDeptStore5F, CELADON_DEPT_STORE_5F, $0
	map_attributes CeladonDeptStoreRoof, CELADON_DEPT_STORE_ROOF, $1
	map_attributes CeladonDeptStoreElevator, CELADON_DEPT_STORE_ELEVATOR, $0
	map_attributes CeladonMansion1F, CELADON_MANSION_1F, $0
	map_attributes CeladonMansion2F, CELADON_MANSION_2F, $0
	map_attributes CeladonMansion3F, CELADON_MANSION_3F, $0
	map_attributes CeladonMansionRoof, CELADON_MANSION_ROOF, $1
	map_attributes CeladonMansionRoofHouse, CELADON_MANSION_ROOF_HOUSE, $0
	map_attributes CeladonPokeCenter1F, CELADON_POKECENTER_1F, $0
	map_attributes CeladonGameCorner, CELADON_GAME_CORNER, $0
	map_attributes CeladonGameCornerPrizeRoom, CELADON_GAME_CORNER_PRIZE_ROOM, $0
	map_attributes CeladonGym, CELADON_GYM, $0
	map_attributes CeladonCafe, CELADON_CAFE, $0
	map_attributes CeladonChiefHouse, CELADON_CHIEF_HOUSE, $0
	map_attributes CeladonHotel1F, CELADON_HOTEL_1F, $0
	map_attributes Route16FuchsiaSpeechHouse, ROUTE_16_FUCHSIA_SPEECH_HOUSE, $0
	map_attributes Route16Gate, ROUTE_16_GATE, $0
	map_attributes Route1617Gate, ROUTE_16_17_GATE, $0
	map_attributes Route1617Gate2F, ROUTE_16_17_GATE_2F, $0
	map_attributes Route7SaffronGate, ROUTE_7_SAFFRON_GATE, $0
	map_attributes Route18Gate, ROUTE_18_GATE, $0
	map_attributes Route18Gate2F, ROUTE_18_GATE_2F, $0
	map_attributes RocketHideoutB1F, ROCKET_HIDEOUT_B1F, $0
	map_attributes RocketHideoutB2F, ROCKET_HIDEOUT_B2F, $0
	map_attributes RocketHideoutB3F, ROCKET_HIDEOUT_B3F, $0
	map_attributes RocketHideoutB4F, ROCKET_HIDEOUT_B4F, $0
	map_attributes RocketHideoutElevator, ROCKET_HIDEOUT_ELEVATOR, $0
	map_attributes ViridianGym, VIRIDIAN_GYM, $0
	map_attributes ViridianNicknameSpeechHouse, VIRIDIAN_NICKNAME_SPEECH_HOUSE, $0
	map_attributes ViridianSchoolHouse, VIRIDIAN_SCHOOL_HOUSE, $0
	map_attributes ViridianMart, VIRIDIAN_MART, $0
	map_attributes ViridianPokeCenter1F, VIRIDIAN_POKECENTER_1F, $0
	map_attributes Route2NuggetSpeechHouse, ROUTE_2_NUGGET_SPEECH_HOUSE, $0
	map_attributes Route2Gate, ROUTE_2_GATE, $0
	map_attributes PokemonLeagueGate, POKEMON_LEAGUE_GATE, $0
	map_attributes FightingDojo, FIGHTING_DOJO, $0
	map_attributes SaffronGym, SAFFRON_GYM, $0
	map_attributes SaffronMart, SAFFRON_MART, $0
	map_attributes SaffronPokeCenter1F, SAFFRON_POKECENTER_1F, $0
	map_attributes MrPsychicsHouse, MR_PSYCHICS_HOUSE, $0
	map_attributes SilphCo1F, SILPH_CO_1F, $0
	map_attributes SilphCo2F, SILPH_CO_2F, $0
	map_attributes SilphCo3F, SILPH_CO_3F, $0
	map_attributes CopycatsHouse1F, COPYCATS_HOUSE_1F, $0
	map_attributes CopycatsHouse2F, COPYCATS_HOUSE_2F, $0
	map_attributes Route5UndergroundPathEntrance, ROUTE_5_UNDERGROUND_PATH_ENTRANCE, $0
	map_attributes Route5SaffronCityGate, ROUTE_5_SAFFRON_CITY_GATE, $0
	map_attributes SaffronBookSpeechHouse, SAFFRON_BOOK_SPEECH_HOUSE, $0
	map_attributes PewterMuseumOfScience1F, PEWTER_MUSEUM_OF_SCIENCE_1F, $0
	map_attributes PewterMuseumOfScience2F, PEWTER_MUSEUM_OF_SCIENCE_2F, $0
	map_attributes ViridianForest, VIRIDIAN_FOREST, $45
	map_attributes ViridianForestViridianGate, VIRIDIAN_FOREST_VIRIDIAN_GATE, $0
	map_attributes ViridianForestPewterGate, VIRIDIAN_FOREST_PEWTER_GATE, $0
	map_attributes Route1ViridianGate, ROUTE_1_VIRIDIAN_GATE, $0
	map_attributes CeruleanCave1F, CERULEAN_CAVE_1F, $9
	map_attributes CeruleanCave2F, CERULEAN_CAVE_2F, $9
	map_attributes CeruleanCaveB1F, CERULEAN_CAVE_B1F, $9
	map_attributes SafariZoneFuchsiaGate, SAFARI_ZONE_FUCHSIA_GATE, $0
	map_attributes SafariZoneHub, SAFARI_ZONE_HUB, $0
	fake_connection east, SafariZoneEast, SAFARI_ZONE_EAST, -6, 1
	fake_connection west, SafariZoneWest, SAFARI_ZONE_WEST, -6, 1
	fake_connection north, SafariZoneNorth, SAFARI_ZONE_NORTH, -2.5, 7
	map_attributes SafariZoneEast, SAFARI_ZONE_EAST, $0
	map_attributes SafariZoneNorth, SAFARI_ZONE_NORTH, $0
	map_attributes SafariZoneWest, SAFARI_ZONE_WEST, $0
	map_attributes SafariZoneHubRestHouse, SAFARI_ZONE_HUB_REST_HOUSE, $0
	map_attributes SafariZoneEastRestHouse, SAFARI_ZONE_EAST_REST_HOUSE, $0
	map_attributes SafariZoneNorthRestHouse, SAFARI_ZONE_NORTH_REST_HOUSE, $0
	map_attributes SafariZoneWestRestHouse1, SAFARI_ZONE_WEST_REST_HOUSE_1, $0
	map_attributes SafariZoneWestRestHouse2, SAFARI_ZONE_WEST_REST_HOUSE_2, $0
	map_attributes PokemonMansion1F, POKEMON_MANSION_1F, $0
	map_attributes PokemonMansionB1F, POKEMON_MANSION_B1F, $45
	map_attributes CinnabarLab, CINNABAR_LAB, $0
	map_attributes Route19BeachHouse, ROUTE_19_BEACH_HOUSE, $0