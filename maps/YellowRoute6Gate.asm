YellowRoute6Gate_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  3,  5, YELLOW_ROUTE_6, 3
	warp_event  4,  5, YELLOW_ROUTE_6, 3
	warp_event  3,  0, YELLOW_ROUTE_6, 2
	warp_event  4,  0, YELLOW_ROUTE_6, 2

	def_coord_events

	def_bg_events

	def_object_events
	object_event 6, 2, SPRITE_OFFICER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_ROUTE6GATE_GUARD

.Text:
	text "TODO"
	done
