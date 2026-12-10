Route23_MapScriptHeader:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_NEWMAP, .ResetVictoryRoad

INCLUDE "data/maps/yellow_warps/Route23.asm"

	def_coord_events
	coord_event  0, 35, SCENE_ALWAYS, .Guard1Stops
	coord_event  1, 35, SCENE_ALWAYS, .Guard1Stops
	coord_event  2, 35, SCENE_ALWAYS, .Guard1Stops
	coord_event  3, 35, SCENE_ALWAYS, .Guard1Stops
	coord_event  4, 35, SCENE_ALWAYS, .Guard1Stops
	coord_event  5, 35, SCENE_ALWAYS, .Guard1Stops
	coord_event  6, 35, SCENE_ALWAYS, .Guard1Stops
	coord_event  7, 35, SCENE_ALWAYS, .Guard1Stops
	coord_event  6, 56, SCENE_ALWAYS, .Guard2Stops
	coord_event  7, 56, SCENE_ALWAYS, .Guard2Stops
	coord_event  8, 56, SCENE_ALWAYS, .Guard2Stops
	coord_event  9, 56, SCENE_ALWAYS, .Guard2Stops
	coord_event 10, 56, SCENE_ALWAYS, .Guard2Stops
	coord_event 11, 56, SCENE_ALWAYS, .Guard2Stops
	coord_event 12, 56, SCENE_ALWAYS, .Guard2Stops
	coord_event 13, 56, SCENE_ALWAYS, .Guard2Stops
	coord_event  4, 85, SCENE_ALWAYS, .Guard3Stops
	coord_event  5, 85, SCENE_ALWAYS, .Guard3Stops
	coord_event  6, 85, SCENE_ALWAYS, .Guard3Stops
	coord_event  7, 85, SCENE_ALWAYS, .Guard3Stops
	coord_event  8, 85, SCENE_ALWAYS, .Guard3Stops
	coord_event  9, 85, SCENE_ALWAYS, .Guard3Stops
	coord_event 10, 85, SCENE_ALWAYS, .Guard3Stops
	coord_event 11, 85, SCENE_ALWAYS, .Guard3Stops
	coord_event 12, 85, SCENE_ALWAYS, .Guard3Stops
	coord_event 13, 85, SCENE_ALWAYS, .Guard3Stops
	coord_event  8, 96, SCENE_ALWAYS, .Guard4Stops
	coord_event  9, 96, SCENE_ALWAYS, .Guard4Stops
	coord_event 10, 96, SCENE_ALWAYS, .Guard4Stops
	coord_event 11, 96, SCENE_ALWAYS, .Guard4Stops
	coord_event 12, 96, SCENE_ALWAYS, .Guard4Stops
	coord_event 13, 96, SCENE_ALWAYS, .Guard4Stops
	coord_event 10, 105, SCENE_ALWAYS, .Guard5Stops
	coord_event 11, 105, SCENE_ALWAYS, .Guard5Stops
	coord_event 12, 105, SCENE_ALWAYS, .Guard5Stops
	coord_event 13, 105, SCENE_ALWAYS, .Guard5Stops
	coord_event 14, 105, SCENE_ALWAYS, .Guard5Stops
	coord_event 15, 105, SCENE_ALWAYS, .Guard5Stops
	coord_event  1, 119, SCENE_ALWAYS, .Guard6Stops
	coord_event  2, 119, SCENE_ALWAYS, .Guard6Stops
	coord_event  3, 119, SCENE_ALWAYS, .Guard6Stops
	coord_event  4, 119, SCENE_ALWAYS, .Guard6Stops
	coord_event  5, 119, SCENE_ALWAYS, .Guard6Stops
	coord_event  6, 119, SCENE_ALWAYS, .Guard6Stops
	coord_event  8, 119, SCENE_ALWAYS, .Guard6Stops
	coord_event  9, 119, SCENE_ALWAYS, .Guard6Stops
	coord_event 11, 119, SCENE_ALWAYS, .Guard6Stops
	coord_event 12, 119, SCENE_ALWAYS, .Guard6Stops
	coord_event 13, 119, SCENE_ALWAYS, .Guard6Stops
	coord_event 14, 119, SCENE_ALWAYS, .Guard6Stops
	coord_event 16, 119, SCENE_ALWAYS, .Guard6Stops
	coord_event 17, 119, SCENE_ALWAYS, .Guard6Stops
	coord_event 18, 119, SCENE_ALWAYS, .Guard6Stops
	coord_event  6, 136, SCENE_ALWAYS, .Guard7Stops
	coord_event  7, 136, SCENE_ALWAYS, .Guard7Stops
	coord_event  8, 136, SCENE_ALWAYS, .Guard7Stops
	coord_event  9, 136, SCENE_ALWAYS, .Guard7Stops

	def_bg_events
	bg_event  3, 33, BGEVENT_JUMPTEXT, .VictoryRoadGateSignText ; TEXT_ROUTE23_VICTORY_ROAD_GATE_SIGN
	bg_event  9, 44, BGEVENT_ITEM + FULL_RESTORE, EVENT_ROUTE_23_HIDDEN_FULL_RESTORE ; HiddenItems
	bg_event 19, 70, BGEVENT_ITEM + ULTRA_BALL, EVENT_ROUTE_23_HIDDEN_ULTRA_BALL ; HiddenItems
	bg_event  8, 90, BGEVENT_ITEM + MAX_ETHER, EVENT_ROUTE_23_HIDDEN_MAX_ETHER ; HiddenItems

	def_object_events
	object_event 4, 35, SPRITE_OFFICER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, .Guard1Script, -1
	object_event 10, 56, SPRITE_OFFICER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, .Guard2Script, -1
	object_event 8, 85, SPRITE_SWIMMER_GUY, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, .Guard3Script, -1
	object_event 11, 96, SPRITE_SWIMMER_GUY, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, .Guard4Script, -1
	object_event 12, 105, SPRITE_OFFICER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, .Guard5Script, -1
	object_event 8, 119, SPRITE_OFFICER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, .Guard6Script, -1
	object_event 8, 136, SPRITE_OFFICER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, .Guard7Script, -1

.ResetVictoryRoad:
	clearevent EVENT_VICTORY_ROAD_2_BOULDER_ON_SWITCH1
	clearevent EVENT_VICTORY_ROAD_2_BOULDER_ON_SWITCH2
	clearevent EVENT_VICTORY_ROAD_3_BOULDER_ON_SWITCH1
	clearevent EVENT_VICTORY_ROAD_3_BOULDER_ON_SWITCH2
	clearevent EVENT_HIDE_VICTORY_ROAD_3F_BOULDER
	setevent EVENT_HIDE_VICTORY_ROAD_2F_BOULDER
	endcallback

; Yellow checks the guard's whole row: these are its passable cells.
	badge_guard 1, EVENT_PASSED_EARTHBADGE_CHECK, ENGINE_EARTHBADGE, EARTHBADGE
	badge_guard 2, EVENT_PASSED_VOLCANOBADGE_CHECK, ENGINE_VOLCANOBADGE, VOLCANOBADGE
	badge_guard 3, EVENT_PASSED_MARSHBADGE_CHECK, ENGINE_MARSHBADGE, MARSHBADGE
	badge_guard 4, EVENT_PASSED_SOULBADGE_CHECK, ENGINE_SOULBADGE, SOULBADGE
	badge_guard 5, EVENT_PASSED_RAINBOWBADGE_CHECK, ENGINE_RAINBOWBADGE, RAINBOWBADGE
	badge_guard 6, EVENT_PASSED_THUNDERBADGE_CHECK, ENGINE_THUNDERBADGE, THUNDERBADGE
	badge_guard 7, EVENT_PASSED_CASCADEBADGE_CHECK, ENGINE_CASCADEBADGE, CASCADEBADGE

.VictoryRoadGateSignText:
	text "VICTORY ROAD GATE"
	line "- POKéMON LEAGUE"
	done
