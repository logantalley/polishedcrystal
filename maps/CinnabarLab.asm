CinnabarLab_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/CinnabarLab.asm"

	def_coord_events

	def_bg_events
	bg_event  3,  2, BGEVENT_JUMPTEXT, .PhotoText ; TEXT_CINNABARLAB_PHOTO
	bg_event  9,  4, BGEVENT_JUMPTEXT, .MeetingRoomSignText ; TEXT_CINNABARLAB_MEETING_ROOM_SIGN
	bg_event 13,  4, BGEVENT_JUMPTEXT, .RAndDSignText ; TEXT_CINNABARLAB_R_AND_D_SIGN
	bg_event 17,  4, BGEVENT_JUMPTEXT, .TestingRoomSignText ; TEXT_CINNABARLAB_TESTING_ROOM_SIGN

	def_object_events
	object_event 1, 3, SPRITE_FISHING_GURU, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .FishingGuruText, -1 ; TEXT_CINNABARLAB_FISHING_GURU

.FishingGuruText:
	text "We study POKéMON"
	line "extensively here."
	para "People often bring"
	line "us rare POKéMON"
	cont "for examination."
	done

.PhotoText:
	text "A photo of the"
	line "LAB's founder,"
	cont "DR.FUJI!"
	done

.MeetingRoomSignText:
	text "POKéMON LAB"
	line "Meeting Room"
	done

.RAndDSignText:
	text "POKéMON LAB"
	line "R-and-D Room"
	done

.TestingRoomSignText:
	text "POKéMON LAB"
	line "Testing Room"
	done
