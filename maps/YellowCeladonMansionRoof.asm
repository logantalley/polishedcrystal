YellowCeladonMansionRoof_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  6,  1, YELLOW_CELADON_MANSION_3F, 2
	warp_event  2,  1, YELLOW_CELADON_MANSION_3F, 3
	warp_event  2,  7, YELLOW_CELADON_MANSION_ROOF_HOUSE, 1

	def_coord_events

	def_bg_events
	bg_event  3,  7, BGEVENT_JUMPTEXT, .Text ; TEXT_CELADONMANSIONROOF_HOUSE_SIGN

	def_object_events

.Text:
	text "TODO"
	done
