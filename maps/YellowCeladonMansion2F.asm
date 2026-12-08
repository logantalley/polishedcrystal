YellowCeladonMansion2F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  6,  1, YELLOW_CELADON_MANSION_3F, 1
	warp_event  7,  1, YELLOW_CELADON_MANSION_1F, 4
	warp_event  2,  1, YELLOW_CELADON_MANSION_1F, 5
	warp_event  4,  1, YELLOW_CELADON_MANSION_3F, 4

	def_coord_events

	def_bg_events
	bg_event  4,  9, BGEVENT_JUMPTEXT, .Text ; TEXT_CELADONMANSION2F_MEETING_ROOM_SIGN

	def_object_events

.Text:
	text "TODO"
	done
