SafariZoneNorth_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/SafariZoneNorth.asm"

	def_coord_events

	def_bg_events
	bg_event 36,  4, BGEVENT_JUMPTEXT, .RestHouseSignText ; TEXT_SAFARIZONENORTH_REST_HOUSE_SIGN
	bg_event  4, 25, BGEVENT_JUMPTEXT, .TrainerTips1Text ; TEXT_SAFARIZONENORTH_TRAINER_TIPS_1
	bg_event 13, 31, BGEVENT_JUMPTEXT, .SignText ; TEXT_SAFARIZONENORTH_SIGN
	bg_event 19, 33, BGEVENT_JUMPTEXT, .TrainerTips2Text ; TEXT_SAFARIZONENORTH_TRAINER_TIPS_2
	bg_event 26, 28, BGEVENT_JUMPTEXT, .TrainerTips3Text ; TEXT_SAFARIZONENORTH_TRAINER_TIPS_3

	def_object_events
	object_event 25, 1, SPRITE_BALL_CUT_TREE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_SAFARIZONENORTH_PROTEIN, PROTEIN
	object_event 19, 7, SPRITE_BALL_CUT_TREE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_SAFARIZONENORTH_TM_SKULL_BASH, TM_SKULL_BASH

.Todo:
	text "TODO"
	done

.RestHouseSignText:
	text "REST HOUSE"
	done

.TrainerTips1Text:
	text "TRAINER TIPS"
	para "The SECRET HOUSE"
	line "is still ahead!"
	done

.SignText:
	text "AREA 2"
	done

.TrainerTips2Text:
	text "TRAINER TIPS"
	para "POKéMON hide in"
	line "tall grass!"
	para "Zigzag through"
	line "grassy areas to"
	cont "flush them out."
	done

.TrainerTips3Text:
	text "TRAINER TIPS"
	para "Win a free HM for"
	line "finding the"
	cont "SECRET HOUSE!"
	done
