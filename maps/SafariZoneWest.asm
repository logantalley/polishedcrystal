SafariZoneWest_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/SafariZoneWest.asm"

	def_coord_events

	def_bg_events
	bg_event 12, 12, BGEVENT_JUMPTEXT, .RestHouseSignText ; TEXT_SAFARIZONEWEST_REST_HOUSE_SIGN
	bg_event 17,  3, BGEVENT_JUMPTEXT, .FindWardensTeethSignText ; TEXT_SAFARIZONEWEST_FIND_WARDENS_TEETH_SIGN
	bg_event 26,  4, BGEVENT_JUMPTEXT, .TrainerTipsText ; TEXT_SAFARIZONEWEST_TRAINER_TIPS
	bg_event 24, 22, BGEVENT_JUMPTEXT, .SignText ; TEXT_SAFARIZONEWEST_SIGN

	def_object_events
	object_event 8, 20, SPRITE_BALL_CUT_TREE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_SAFARIZONEWEST_MAX_POTION, MAX_POTION
	object_event 9, 7, SPRITE_BALL_CUT_TREE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_SAFARIZONEWEST_TM_DOUBLE_TEAM, TM_DOUBLE_TEAM
	object_event 18, 18, SPRITE_BALL_CUT_TREE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_SAFARIZONEWEST_MAX_REVIVE, MAX_REVIVE
	object_event 19, 7, SPRITE_BALL_CUT_TREE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_SAFARIZONEWEST_GOLD_TEETH, GOLD_TEETH

.Todo:
	text "TODO"
	done

.RestHouseSignText:
	text "REST HOUSE"
	done

.FindWardensTeethSignText:
	text "REQUEST NOTICE"
	para "Please find the"
	line "SAFARI WARDEN's"
	cont "lost GOLD TEETH."
	cont "They're around"
	cont "here somewhere."
	para "Reward offered!"
	line "Contact: WARDEN"
	done

.TrainerTipsText:
	text "TRAINER TIPS"
	para "Zone Exploration"
	line "Campaign!"
	para "The Search for"
	line "the SECRET HOUSE!"
	done

.SignText:
	text "AREA 3"
	line "EAST: CENTER AREA"
	done
