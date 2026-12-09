CeladonMansion2F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/CeladonMansion2F.asm"

	def_coord_events

	def_bg_events
	bg_event  4,  9, BGEVENT_JUMPTEXT, .MeetingRoomSignText ; TEXT_CELADONMANSION2F_MEETING_ROOM_SIGN

	def_object_events

.MeetingRoomSignText:
	text "GAME FREAK"
	line "Meeting Room"
	done
