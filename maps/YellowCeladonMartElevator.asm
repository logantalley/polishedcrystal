YellowCeladonMartElevator_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/YellowCeladonMartElevator.asm"

	def_coord_events

	def_bg_events
	bg_event  3,  0, BGEVENT_JUMPTEXT, .Text ; TEXT_CELADONMARTELEVATOR

	def_object_events

.Text:
	text "TODO"
	done
