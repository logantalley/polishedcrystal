MACRO scene_var
; db group, map
; dw address
	map_id \1
	dw \2
ENDM

MapScenes::
	scene_var BRUNOS_ROOM,                       wBrunosRoomSceneID
	scene_var CERULEAN_CAVE_1F,                  wCeruleanCave1FSceneID
	scene_var CERULEAN_GYM,                      wCeruleanGymSceneID
	scene_var CINNABAR_LAB,                      wCinnabarLabSceneID
	scene_var COLOSSEUM,                         wColosseumSceneID
	scene_var HALL_OF_FAME,                      wHallOfFameSceneID
	scene_var INDIGO_PLATEAU_POKECENTER_1F,      wAlways0SceneID
	scene_var KARENS_ROOM,                       wKarensRoomSceneID
	scene_var KOGAS_ROOM,                        wKogasRoomSceneID
	scene_var LANCES_ROOM,                       wLancesRoomSceneID
	scene_var LAVENDER_TOWN,                     wLavenderTownSceneID
	scene_var MOUNT_MOON_1F,                     wMountMoon1FSceneID
	scene_var POKECENTER_2F,                     wPokecenter2FSceneID
	scene_var POKEMON_LEAGUE_GATE,               wPokemonLeagueGateSceneID
	scene_var POWER_PLANT,                       wPowerPlantSceneID
	scene_var ROUTE_10_NORTH,                    wRoute10NorthSceneID
	scene_var ROUTE_16_17_GATE,                  wAlways0SceneID
	scene_var ROUTE_18_GATE,                     wAlways0SceneID
	scene_var ROUTE_18_WEST,                     wAlways0SceneID
	scene_var ROUTE_23_NORTH,                    wRoute23SceneID
	scene_var ROUTE_23_SOUTH,                    wRoute23SceneID
	scene_var CERULEAN_CITY,                     wRoute24SceneID ; intentional reuse
	scene_var ROUTE_24,                          wRoute24SceneID
	scene_var TRADE_CENTER,                      wTradeCenterSceneID
	scene_var VERMILION_CITY,                    wVermilionCitySceneID
	scene_var VICTORY_ROAD_2F,                   wVictoryRoad2FSceneID
	scene_var WILLS_ROOM,                        wWillsRoomSceneID
	scene_var ROCKET_HIDEOUT_B4F,                wRocketHideoutB4FSceneID
	db -1
