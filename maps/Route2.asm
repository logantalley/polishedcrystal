Route2_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/Route2.asm"

	def_coord_events

	def_bg_events
	bg_event  5, 65, BGEVENT_JUMPTEXT, .SignText ; TEXT_ROUTE2_SIGN
	bg_event 11, 11, BGEVENT_JUMPTEXT, .DiglettsCaveSignText ; TEXT_ROUTE2_DIGLETTS_CAVE_SIGN

	def_object_events
	object_event 13, 54, SPRITE_BALL_CUT_TREE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_ROUTE2_MOON_STONE, MOON_STONE
	object_event 13, 45, SPRITE_BALL_CUT_TREE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_ROUTE2_HP_UP, HP_UP
	cuttree_event 5, 10, -1
	cuttree_event 15, 22, -1
	cuttree_event 5, 38, -1
	cuttree_event 12, 52, -1
	cuttree_event 12, 60, -1
	cuttree_event 12, 68, -1

.Todo:
	text "TODO"
	done

.SignText:
	text "ROUTE 2"
	line "VIRIDIAN CITY -"
	cont "PEWTER CITY"
	done

.DiglettsCaveSignText:
	text "DIGLETT's CAVE"
	done
