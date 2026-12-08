YellowRoute22Gate_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  4,  7, YELLOW_ROUTE_22, 1
	warp_event  5,  7, YELLOW_ROUTE_22, 1
	warp_event  4,  0, YELLOW_ROUTE_23, 1
	warp_event  5,  0, YELLOW_ROUTE_23, 1

	def_coord_events

	def_bg_events

	def_object_events
	object_event 6, 2, SPRITE_OFFICER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_ROUTE22GATE_GUARD

.Text:
	text "TODO"
	done
