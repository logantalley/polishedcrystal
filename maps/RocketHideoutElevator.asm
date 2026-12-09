RocketHideoutElevator_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/RocketHideoutElevator.asm"

	def_coord_events

	def_bg_events
	bg_event  1,  1, BGEVENT_JUMPTEXT, .Todo ; TEXT_ROCKETHIDEOUTELEVATOR

	def_object_events

.Todo:
	text "TODO"
	done
