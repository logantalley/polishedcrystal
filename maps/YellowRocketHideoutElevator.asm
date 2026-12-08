YellowRocketHideoutElevator_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  2,  1, YELLOW_ROCKET_HIDEOUT_B1F, 3
	warp_event  3,  1, YELLOW_ROCKET_HIDEOUT_B1F, 5

	def_coord_events

	def_bg_events
	bg_event  1,  1, BGEVENT_JUMPTEXT, .Text ; TEXT_ROCKETHIDEOUTELEVATOR

	def_object_events

.Text:
	text "TODO"
	done
