CeladonMartElevator_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/CeladonMartElevator.asm"

	def_coord_events

	def_bg_events
	bg_event  3,  0, BGEVENT_JUMPTEXT, .Todo ; TEXT_CELADONMARTELEVATOR

	def_object_events

.Todo:
	text "TODO"
	done
