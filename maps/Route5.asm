Route5_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/Route5.asm"

	def_coord_events

	def_bg_events
	bg_event 17, 29, BGEVENT_JUMPTEXT, .UndergroundPathSignText ; TEXT_ROUTE5_UNDERGROUND_PATH_SIGN

	def_object_events

.UndergroundPathSignText:
	text "UNDERGROUND PATH"
	line "CERULEAN CITY -"
	cont "VERMILION CITY"
	done
