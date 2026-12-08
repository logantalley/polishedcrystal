YellowRoute5Gate_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  3,  5, YELLOW_ROUTE_5, 3
	warp_event  4,  5, YELLOW_ROUTE_5, 3
	warp_event  3,  0, YELLOW_ROUTE_5, 2
	warp_event  4,  0, YELLOW_ROUTE_5, 1

	def_coord_events

	def_bg_events

	def_object_events
	object_event 1, 3, SPRITE_OFFICER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_ROUTE5GATE_GUARD

.Text:
	text "TODO"
	done
