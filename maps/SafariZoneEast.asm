SafariZoneEast_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/SafariZoneEast.asm"

	def_coord_events

	def_bg_events
	bg_event 26, 10, BGEVENT_JUMPTEXT, .RestHouseSignText ; TEXT_SAFARIZONEEAST_REST_HOUSE_SIGN
	bg_event  6,  4, BGEVENT_JUMPTEXT, .TrainerTipsText ; TEXT_SAFARIZONEEAST_TRAINER_TIPS
	bg_event  5, 23, BGEVENT_JUMPTEXT, .SignText ; TEXT_SAFARIZONEEAST_SIGN

	def_object_events
	object_event 21, 10, SPRITE_BALL_CUT_TREE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_SAFARIZONEEAST_FULL_RESTORE, FULL_RESTORE
	object_event 3, 7, SPRITE_BALL_CUT_TREE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_SAFARIZONEEAST_MAX_RESTORE, MAX_POTION
	object_event 20, 13, SPRITE_BALL_CUT_TREE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_SAFARIZONEEAST_CARBOS, CARBOS
	object_event 15, 12, SPRITE_BALL_CUT_TREE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_SAFARIZONEEAST_TM_EGG_BOMB, TM_EGG_BOMB

.Todo:
	text "TODO"
	done

.RestHouseSignText:
	text "REST HOUSE"
	done

.TrainerTipsText:
	text "TRAINER TIPS"
	para "The remaining time"
	line "declines only"
	cont "while you walk!"
	done

.SignText:
	text "CENTER AREA"
	line "NORTH: AREA 2"
	done
