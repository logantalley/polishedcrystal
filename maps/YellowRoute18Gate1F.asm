YellowRoute18Gate1F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  0,  4, YELLOW_ROUTE_18, 1
	warp_event  0,  5, YELLOW_ROUTE_18, 2
	warp_event  7,  4, YELLOW_ROUTE_18, 3
	warp_event  7,  5, YELLOW_ROUTE_18, 4
	warp_event  6,  8, YELLOW_ROUTE_18_GATE_2F, 1

	def_coord_events

	def_bg_events

	def_object_events
	object_event 4, 1, SPRITE_OFFICER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_ROUTE18GATE1F_GUARD

.Text:
	text "TODO"
	done
