Route3_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/Route3.asm"

	def_coord_events

	def_bg_events
	bg_event 59,  9, BGEVENT_JUMPTEXT, .SignText ; TEXT_ROUTE3_SIGN

	def_object_events
	object_event 57, 11, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .SuperNerdText, -1 ; TEXT_ROUTE3_SUPER_NERD
	object_event 10, 6, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_ROUTE3_YOUNGSTER1, OPP_BUG_CATCHER, 4
	object_event 14, 4, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_ROUTE3_YOUNGSTER2, OPP_YOUNGSTER, 1
	object_event 16, 9, SPRITE_ACE_TRAINER_F, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_ROUTE3_COOLTRAINER_F1, OPP_LASS, 1
	object_event 19, 5, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_ROUTE3_YOUNGSTER3, OPP_BUG_CATCHER, 5
	object_event 23, 4, SPRITE_ACE_TRAINER_F, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_ROUTE3_COOLTRAINER_F2, OPP_LASS, 2
	object_event 22, 9, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_ROUTE3_YOUNGSTER4, OPP_YOUNGSTER, 2
	object_event 24, 6, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_ROUTE3_YOUNGSTER5, OPP_BUG_CATCHER, 6
	object_event 33, 10, SPRITE_ACE_TRAINER_F, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_ROUTE3_COOLTRAINER_F3, OPP_LASS, 3

.SuperNerdText:
	text "Whew... I better"
	line "take a rest..."
	cont "Groan..."
	para "That tunnel from"
	line "CERULEAN takes a"
	cont "lot out of you!"
	done

.Todo:
	text "TODO"
	done

.SignText:
	text "ROUTE 3"
	line "MT.MOON AHEAD"
	done
