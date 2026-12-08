YellowSeafoamIslandsB2F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  5,  3, YELLOW_SEAFOAM_ISLANDS_B1F, 1
	warp_event  5, 13, YELLOW_SEAFOAM_ISLANDS_B3F, 1
	warp_event 13,  7, YELLOW_SEAFOAM_ISLANDS_B1F, 3
	warp_event 19, 15, YELLOW_SEAFOAM_ISLANDS_B1F, 4
	warp_event 25,  3, YELLOW_SEAFOAM_ISLANDS_B3F, 4
	warp_event 25, 11, YELLOW_SEAFOAM_ISLANDS_B1F, 6
	warp_event 25, 14, YELLOW_SEAFOAM_ISLANDS_B3F, 5

	def_coord_events

	def_bg_events

	def_object_events
	strengthboulder_event 18, 6 ; TEXT_SEAFOAMISLANDSB2F_BOULDER1
	strengthboulder_event 23, 6 ; TEXT_SEAFOAMISLANDSB2F_BOULDER2

.Text:
	text "TODO"
	done
