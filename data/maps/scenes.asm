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
	scene_var DAYCARE,                           wDayCareSceneID
	scene_var HALL_OF_FAME,                      wHallOfFameSceneID
	scene_var LANCES_ROOM,                       wLancesRoomSceneID
	scene_var LAVENDER_TOWN,                     wLavenderTownSceneID
	scene_var POWER_PLANT,                       wPowerPlantSceneID
	scene_var CERULEAN_CITY,                     wRoute24SceneID ; intentional reuse
	scene_var ROUTE_24,                          wRoute24SceneID
	scene_var TRADE_CENTER,                      wTradeCenterSceneID
	scene_var VERMILION_CITY,                    wVermilionCitySceneID
	scene_var VICTORY_ROAD_2F,                   wVictoryRoad2FSceneID
	scene_var ROCKET_HIDEOUT_B4F,                wRocketHideoutB4FSceneID
	scene_var PALLET_TOWN,                       wPalletTownSceneID
	scene_var OAKS_LAB,                          wOaksLabSceneID
	scene_var VIRIDIAN_MART,                     wViridianMartSceneID
	scene_var VIRIDIAN_CITY,                     wViridianCitySceneID
	scene_var ROUTE_22,                          wRoute22SceneID
	scene_var FIGHTING_DOJO,                     wFightingDojoSceneID
	scene_var POKEMON_TOWER_6F,                  wPokemonTower6FSceneID
	scene_var POKEMON_TOWER_7F,                  wPokemonTower7FSceneID
	scene_var MT_MOON_B2F,                       wMtMoonB2FSceneID
	scene_var SILPH_CO_11F,                      wSilphCo11FSceneID
	scene_var SILPH_CO_7F,                       wSilphCo7FSceneID
	scene_var VERMILION_DOCK,                    wVermilionDockSceneID
	scene_var SS_ANNE_2F,                        wSSAnne2FSceneID
	scene_var LORELEIS_ROOM,                      wLoreleisRoomSceneID
	scene_var AGATHAS_ROOM,                       wAgathasRoomSceneID
	scene_var CHAMPIONS_ROOM,                     wChampionsRoomSceneID
	scene_var SEAFOAM_ISLANDS_B3F,                wSeafoamSceneID
	scene_var SEAFOAM_ISLANDS_B4F,                wSeafoamSceneID
	scene_var BILLS_HOUSE,                        wBillsHouseSceneID
	scene_var POKEMON_FAN_CLUB,                   wPokemonFanClubSceneID
	db -1
