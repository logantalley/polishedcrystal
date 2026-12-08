YellowSilphCoElevator_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  1,  3, YELLOW_SILPH_CO_ELEVATOR, -1
	warp_event  2,  3, YELLOW_SILPH_CO_ELEVATOR, -1

	def_coord_events

	def_bg_events
	bg_event  3,  0, BGEVENT_JUMPTEXT, .Text ; TEXT_SILPHCOELEVATOR_ELEVATOR

	def_object_events

.Text:
	text "TODO"
	done
