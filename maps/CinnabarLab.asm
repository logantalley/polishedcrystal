; yellow-import: generated sha1 b954433f9d342d55f34c8f501adedc2c623742d1 (edit freely; any edit keeps --apply from overwriting it)
CinnabarLab_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  2,  7, CINNABAR_ISLAND, 3
	warp_event  3,  7, CINNABAR_ISLAND, 3
	warp_event  8,  4, CINNABAR_LAB_TRADE_ROOM, 1
	warp_event 12,  4, CINNABAR_LAB_METRONOME_ROOM, 1
	warp_event 16,  4, CINNABAR_LAB_FOSSIL_ROOM, 1

	def_coord_events

	def_bg_events
	bg_event  3,  2, BGEVENT_JUMPTEXT, CinnabarLabPhotoText
	bg_event  9,  4, BGEVENT_JUMPTEXT, CinnabarLabMeetingRoomSignText
	bg_event 13,  4, BGEVENT_JUMPTEXT, CinnabarLabRAndDSignText
	bg_event 17,  4, BGEVENT_JUMPTEXT, CinnabarLabTestingRoomSignText

	def_object_events
	object_event  1,  3, SPRITE_FISHING_GURU, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, CinnabarLabFishingGuruText, -1

	object_const_def
	const CINNABARLAB_FISHING_GURU

CinnabarLabFishingGuruText:
	text "We study #mon"
	line "extensively here."

	para "People often bring"
	line "us rare #mon"
	cont "for examination."
	done

CinnabarLabPhotoText:
	text "A photo of the"
	line "Lab's founder,"
	cont "Dr.Fuji!"
	done

CinnabarLabMeetingRoomSignText:
	text "#mon Lab"
	line "Meeting Room"
	done

CinnabarLabRAndDSignText:
	text "#mon Lab"
	line "R-and-D Room"
	done

CinnabarLabTestingRoomSignText:
	text "#mon Lab"
	line "Testing Room"
	done
