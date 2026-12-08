YellowCeladonMartElevator_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  1,  3, YELLOW_CELADON_MART_1F, 6
	warp_event  2,  3, YELLOW_CELADON_MART_1F, 6

	def_coord_events

	def_bg_events
	bg_event  3,  0, BGEVENT_JUMPTEXT, .Text ; TEXT_CELADONMARTELEVATOR

	def_object_events

.Text:
	text "TODO"
	done
