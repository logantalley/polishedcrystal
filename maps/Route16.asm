Route16_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/Route16.asm"

	def_coord_events

	def_bg_events
	bg_event 27, 11, BGEVENT_JUMPTEXT, .CyclingRoadSignText ; TEXT_ROUTE16_CYCLING_ROAD_SIGN
	bg_event  5, 17, BGEVENT_JUMPTEXT, .SignText ; TEXT_ROUTE16_SIGN

	def_object_events
	object_event 17, 12, SPRITE_BIKER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_ROUTE16_BIKER1, OPP_BIKER, 5
	object_event 14, 13, SPRITE_BIKER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_ROUTE16_BIKER2, OPP_CUE_BALL, 1
	object_event 11, 12, SPRITE_BIKER, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_ROUTE16_BIKER3, OPP_CUE_BALL, 2
	object_event 9, 11, SPRITE_BIKER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_ROUTE16_BIKER4, OPP_BIKER, 6
	object_event 6, 10, SPRITE_BIKER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_ROUTE16_BIKER5, OPP_CUE_BALL, 3
	object_event 3, 12, SPRITE_BIKER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_ROUTE16_BIKER6, OPP_BIKER, 7
	object_event 26, 10, SPRITE_BIG_SNORLAX, SPRITEMOVEDATA_SNORLAX, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .SnorlaxText, -1 ; TEXT_ROUTE16_SNORLAX
	cuttree_event 34, 9, -1

.Todo:
	text "TODO"
	done

.SnorlaxText:
	text "A sleeping POKéMON"
	line "blocks the way!"
	done

.CyclingRoadSignText:
	text "Enjoy the slope!"
	line "CYCLING ROAD"
	done

.SignText:
	text "ROUTE 16"
	line "CELADON CITY -"
	cont "FUCHSIA CITY"
	done
