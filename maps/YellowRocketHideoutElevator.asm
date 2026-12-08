YellowRocketHideoutElevator_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/YellowRocketHideoutElevator.asm"

	def_coord_events

	def_bg_events
	bg_event  1,  1, BGEVENT_JUMPTEXT, .Text ; TEXT_ROCKETHIDEOUTELEVATOR

	def_object_events

.Text:
	text "TODO"
	done
