YellowRoute12Gate1F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  4,  0, YELLOW_ROUTE_12, 1
	warp_event  5,  0, YELLOW_ROUTE_12, 2
	warp_event  4,  7, YELLOW_ROUTE_12, 3
	warp_event  5,  7, YELLOW_ROUTE_12, 3
	warp_event  8,  6, YELLOW_ROUTE_12_GATE_2F, 1

	def_coord_events

	def_bg_events

	def_object_events
	object_event 1, 3, SPRITE_OFFICER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_ROUTE12GATE1F_GUARD

.Text:
	text "TODO"
	done
