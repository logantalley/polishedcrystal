YellowRoute5_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event 10, 29, YELLOW_ROUTE_5_GATE, 3
	warp_event  9, 29, YELLOW_ROUTE_5_GATE, 3
	warp_event 10, 33, YELLOW_ROUTE_5_GATE, 1
	warp_event 17, 27, YELLOW_UNDERGROUND_PATH_ROUTE_5, 1
	warp_event 10, 21, YELLOW_DAYCARE, 1

	def_coord_events

	def_bg_events
	bg_event 17, 29, BGEVENT_JUMPTEXT, .Text ; TEXT_ROUTE5_UNDERGROUND_PATH_SIGN

	def_object_events

.Text:
	text "TODO"
	done
