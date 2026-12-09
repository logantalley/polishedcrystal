Route18_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/Route18.asm"

	def_coord_events

	def_bg_events
	bg_event 43,  7, BGEVENT_JUMPTEXT, .SignText ; TEXT_ROUTE18_SIGN
	bg_event 33,  5, BGEVENT_JUMPTEXT, .CyclingRoadSignText ; TEXT_ROUTE18_CYCLING_ROAD_SIGN

	def_object_events
	object_event 36, 11, SPRITE_ACE_TRAINER_M, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_ROUTE18_COOLTRAINER_M1, OPP_BIRD_KEEPER, 8
	object_event 40, 15, SPRITE_ACE_TRAINER_M, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_ROUTE18_COOLTRAINER_M2, OPP_BIRD_KEEPER, 9
	object_event 42, 13, SPRITE_ACE_TRAINER_M, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_ROUTE18_COOLTRAINER_M3, OPP_BIRD_KEEPER, 10

.Todo:
	text "TODO"
	done

.SignText:
	text "ROUTE 18"
	line "CELADON CITY -"
	cont "FUCHSIA CITY"
	done

.CyclingRoadSignText:
	text "CYCLING ROAD"
	line "No pedestrians"
	cont "permitted!"
	done
