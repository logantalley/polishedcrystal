YellowRoute7_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event 18,  9, YELLOW_ROUTE_7_GATE, 3
	warp_event 18, 10, YELLOW_ROUTE_7_GATE, 3
	warp_event 11,  9, YELLOW_ROUTE_7_GATE, 1
	warp_event 11, 10, YELLOW_ROUTE_7_GATE, 1
	warp_event  5, 13, YELLOW_UNDERGROUND_PATH_ROUTE_7, 1

	def_coord_events

	def_bg_events
	bg_event  3, 13, BGEVENT_JUMPTEXT, .Text ; TEXT_ROUTE7_UNDERGROUND_PATH_SIGN

	def_object_events

.Text:
	text "TODO"
	done
