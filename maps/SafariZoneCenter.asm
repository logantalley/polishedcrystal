SafariZoneCenter_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/SafariZoneCenter.asm"

	def_coord_events

	def_bg_events
	bg_event 18, 20, BGEVENT_JUMPTEXT, .RestHouseSignText ; TEXT_SAFARIZONECENTER_REST_HOUSE_SIGN
	bg_event 14, 22, BGEVENT_JUMPTEXT, .TrainerTipsSignText ; TEXT_SAFARIZONECENTER_TRAINER_TIPS_SIGN

	def_object_events
	object_event 14, 10, SPRITE_BALL_CUT_TREE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_SAFARIZONECENTER_NUGGET, NUGGET

.Todo:
	text "TODO"
	done

.RestHouseSignText:
	text "REST HOUSE"
	done

.TrainerTipsSignText:
	text "TRAINER TIPS"
	para "Press the START"
	line "Button to check"
	cont "remaining time!"
	done
