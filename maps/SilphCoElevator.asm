SilphCoElevator_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/SilphCoElevator.asm"

	def_coord_events

	def_bg_events
	bg_event  3,  0, BGEVENT_JUMPTEXT, .Todo ; TEXT_SILPHCOELEVATOR_ELEVATOR

	def_object_events

.Todo:
	text "TODO"
	done
