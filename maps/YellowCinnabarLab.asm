YellowCinnabarLab_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  2,  7, YELLOW_CINNABAR_ISLAND, 3
	warp_event  3,  7, YELLOW_CINNABAR_ISLAND, 3
	warp_event  8,  4, YELLOW_CINNABAR_LAB_TRADE_ROOM, 1
	warp_event 12,  4, YELLOW_CINNABAR_LAB_METRONOME_ROOM, 1
	warp_event 16,  4, YELLOW_CINNABAR_LAB_FOSSIL_ROOM, 1

	def_coord_events

	def_bg_events
	bg_event  3,  2, BGEVENT_JUMPTEXT, .Text ; TEXT_CINNABARLAB_PHOTO
	bg_event  9,  4, BGEVENT_JUMPTEXT, .Text ; TEXT_CINNABARLAB_MEETING_ROOM_SIGN
	bg_event 13,  4, BGEVENT_JUMPTEXT, .Text ; TEXT_CINNABARLAB_R_AND_D_SIGN
	bg_event 17,  4, BGEVENT_JUMPTEXT, .Text ; TEXT_CINNABARLAB_TESTING_ROOM_SIGN

	def_object_events
	object_event 1, 3, SPRITE_FISHING_GURU, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_CINNABARLAB_FISHING_GURU

.Text:
	text "TODO"
	done
