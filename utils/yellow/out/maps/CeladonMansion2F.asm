CeladonMansion2F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  6,  1, CELADON_MANSION_3F, 1
	warp_event  7,  1, CELADON_MANSION_1F, 4
	warp_event  2,  1, CELADON_MANSION_1F, 5
	warp_event  4,  1, CELADON_MANSION_3F, 4

	def_coord_events

	def_bg_events
	bg_event  4,  9, BGEVENT_JUMPTEXT, CeladonMansion2FMeetingRoomSignText
	bg_event  0,  5, BGEVENT_JUMPSTD, pcscript

	def_object_events

CeladonMansion2FMeetingRoomSignText:
	text "Game Freak"
	line "Meeting Room"
	done
