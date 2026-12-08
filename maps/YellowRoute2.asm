YellowRoute2_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event 12,  9, YELLOW_DIGLETTS_CAVE_ROUTE_2, 1
	warp_event  3, 11, YELLOW_VIRIDIAN_FOREST_NORTH_GATE, 2
	warp_event 15, 19, YELLOW_ROUTE_2_TRADE_HOUSE, 1
	warp_event 16, 35, YELLOW_ROUTE_2_GATE, 2
	warp_event 15, 39, YELLOW_ROUTE_2_GATE, 3
	warp_event  3, 43, YELLOW_VIRIDIAN_FOREST_SOUTH_GATE, 3
	warp_event 17, 35, YELLOW_ROUTE_2_GATE, 2

	def_coord_events

	def_bg_events
	bg_event  5, 65, BGEVENT_JUMPTEXT, .Text ; TEXT_ROUTE2_SIGN
	bg_event 11, 11, BGEVENT_JUMPTEXT, .Text ; TEXT_ROUTE2_DIGLETTS_CAVE_SIGN

	def_object_events
	object_event 13, 54, SPRITE_BALL_CUT_TREE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_ROUTE2_MOON_STONE, MOON_STONE
	object_event 13, 45, SPRITE_BALL_CUT_TREE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_ROUTE2_HP_UP, HP_UP
	cuttree_event 5, 10, -1
	cuttree_event 15, 22, -1
	cuttree_event 5, 38, -1
	cuttree_event 12, 52, -1
	cuttree_event 12, 60, -1
	cuttree_event 12, 68, -1

.Text:
	text "TODO"
	done
