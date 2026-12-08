YellowRoute8Gate_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  0,  3, YELLOW_ROUTE_8, 2
	warp_event  0,  4, YELLOW_ROUTE_8, 2
	warp_event  5,  3, YELLOW_ROUTE_8, 4
	warp_event  5,  4, YELLOW_ROUTE_8, 4

	def_coord_events

	def_bg_events

	def_object_events
	object_event 2, 1, SPRITE_OFFICER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_ROUTE8GATE_GUARD

.Text:
	text "TODO"
	done
