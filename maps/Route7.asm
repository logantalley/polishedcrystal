Route7_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/Route7.asm"

	def_coord_events

	def_bg_events
	bg_event  3, 13, BGEVENT_JUMPTEXT, .UndergroundPathSignText ; TEXT_ROUTE7_UNDERGROUND_PATH_SIGN

	def_object_events

.UndergroundPathSignText:
	text "UNDERGROUND PATH"
	line "CELADON CITY -"
	cont "LAVENDER TOWN"
	done
