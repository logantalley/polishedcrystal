YellowRoute7_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/YellowRoute7.asm"

	def_coord_events

	def_bg_events
	bg_event  3, 13, BGEVENT_JUMPTEXT, .Text ; TEXT_ROUTE7_UNDERGROUND_PATH_SIGN

	def_object_events

.Text:
	text "TODO"
	done
