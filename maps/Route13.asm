Route13_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/Route13.asm"

	def_coord_events

	def_bg_events
	bg_event 15, 13, BGEVENT_JUMPTEXT, .TrainerTips1Text ; TEXT_ROUTE13_TRAINER_TIPS1
	bg_event 33,  5, BGEVENT_JUMPTEXT, .TrainerTips2Text ; TEXT_ROUTE13_TRAINER_TIPS2
	bg_event 31, 11, BGEVENT_JUMPTEXT, .SignText ; TEXT_ROUTE13_SIGN

	def_object_events
	object_event 49, 10, SPRITE_ACE_TRAINER_M, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_ROUTE13_COOLTRAINER_M1, OPP_BIRD_KEEPER, 1
	object_event 48, 10, SPRITE_ACE_TRAINER_F, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_ROUTE13_COOLTRAINER_F1, OPP_JR_TRAINER_F, 12
	object_event 27, 9, SPRITE_ACE_TRAINER_F, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_ROUTE13_COOLTRAINER_F2, OPP_JR_TRAINER_F, 13
	object_event 23, 10, SPRITE_ACE_TRAINER_F, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_ROUTE13_COOLTRAINER_F3, OPP_JR_TRAINER_F, 14
	object_event 50, 5, SPRITE_ACE_TRAINER_F, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_ROUTE13_COOLTRAINER_F4, OPP_JR_TRAINER_F, 15
	object_event 12, 4, SPRITE_ACE_TRAINER_M, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_ROUTE13_COOLTRAINER_M2, OPP_BIRD_KEEPER, 2
	object_event 33, 6, SPRITE_BEAUTY, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_ROUTE13_BEAUTY1, OPP_BEAUTY, 4
	object_event 32, 6, SPRITE_BEAUTY, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_ROUTE13_BEAUTY2, OPP_BEAUTY, 5
	object_event 10, 7, SPRITE_BIKER, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_ROUTE13_BIKER, OPP_BIKER, 1
	object_event 7, 13, SPRITE_ACE_TRAINER_M, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_ROUTE13_COOLTRAINER_M3, OPP_BIRD_KEEPER, 3
	cuttree_event 34, 4, -1

.Todo:
	text "TODO"
	done

.TrainerTips1Text:
	text "TRAINER TIPS"
	para "Look to the left"
	line "of that post!"
	done

.TrainerTips2Text:
	text "TRAINER TIPS"
	para "Use SELECT to"
	line "switch items in"
	cont "the ITEM window!"
	done

.SignText:
	text "ROUTE 13"
	line "North to SILENCE"
	cont "BRIDGE"
	done
