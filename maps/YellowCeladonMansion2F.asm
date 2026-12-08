YellowCeladonMansion2F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/YellowCeladonMansion2F.asm"

	def_coord_events

	def_bg_events
	bg_event  4,  9, BGEVENT_JUMPTEXT, .Text ; TEXT_CELADONMANSION2F_MEETING_ROOM_SIGN

	def_object_events

.Text:
	text "TODO"
	done
