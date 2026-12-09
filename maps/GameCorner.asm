GameCorner_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/GameCorner.asm"

	def_coord_events

	def_bg_events
	bg_event  9,  4, BGEVENT_JUMPTEXT, .Todo ; TEXT_GAMECORNER_POSTER

	def_object_events
	object_event 2, 6, SPRITE_BEAUTY, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Beauty1Text, -1 ; TEXT_GAMECORNER_BEAUTY1
	object_event 5, 6, SPRITE_CLERK, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_GAMECORNER_CLERK
	object_event 2, 10, SPRITE_POKEFAN_M, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .MiddleAgedMan1Text, -1 ; TEXT_GAMECORNER_MIDDLE_AGED_MAN1
	object_event 2, 13, SPRITE_BEAUTY, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Beauty2Text, -1 ; TEXT_GAMECORNER_BEAUTY2
	object_event 5, 11, SPRITE_FISHING_GURU, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_GAMECORNER_FISHING_GURU1
	object_event 8, 11, SPRITE_POKEFAN_F, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .MiddleAgedWomanText, -1 ; TEXT_GAMECORNER_MIDDLE_AGED_WOMAN
	object_event 8, 14, SPRITE_GYM_GUY, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_GAMECORNER_GYM_GUIDE
	object_event 11, 15, SPRITE_GRAMPS, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .GamblerText, -1 ; TEXT_GAMECORNER_GAMBLER
	object_event 14, 11, SPRITE_POKEFAN_M, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_GAMECORNER_MIDDLE_AGED_MAN2
	object_event 17, 13, SPRITE_FISHING_GURU, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_GAMECORNER_FISHING_GURU2
	object_event 9, 5, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_GAMECORNER_ROCKET, OPP_ROCKET, 7

.Beauty1Text:
	text "Welcome!"
	para "You can exchange"
	line "your coins for"
	cont "fabulous prizes"
	cont "next door."
	done

.Todo:
	text "TODO"
	done

.MiddleAgedMan1Text:
	text "Keep this quiet."
	para "It's rumored that"
	line "this place is run"
	cont "by TEAM ROCKET."
	done

.Beauty2Text:
	text "I think these"
	line "machines have"
	cont "different odds."
	done

.MiddleAgedWomanText:
	text "I'm having a"
	line "wonderful time!"
	done

.GamblerText:
	text "Games are scary!"
	line "It's so easy to"
	cont "get hooked!"
	done
