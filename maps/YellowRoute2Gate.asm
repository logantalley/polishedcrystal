YellowRoute2Gate_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  4,  0, YELLOW_ROUTE_2, 4
	warp_event  5,  0, YELLOW_ROUTE_2, 4
	warp_event  4,  7, YELLOW_ROUTE_2, 5
	warp_event  5,  7, YELLOW_ROUTE_2, 5

	def_coord_events

	def_bg_events

	def_object_events
	object_event 1, 4, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_ROUTE2GATE_OAKS_AIDE
	object_event 5, 4, SPRITE_YOUNGSTER, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 2, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_ROUTE2GATE_YOUNGSTER

.Text:
	text "TODO"
	done
