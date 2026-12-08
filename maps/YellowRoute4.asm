YellowRoute4_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/YellowRoute4.asm"

	def_coord_events

	def_bg_events
	bg_event 12,  5, BGEVENT_JUMPTEXT, .Text ; TEXT_ROUTE4_POKECENTER_SIGN
	bg_event 17,  7, BGEVENT_JUMPTEXT, .Text ; TEXT_ROUTE4_MT_MOON_SIGN
	bg_event 27,  7, BGEVENT_JUMPTEXT, .Text ; TEXT_ROUTE4_SIGN

	def_object_events
	object_event 9, 8, SPRITE_ACE_TRAINER_F, SPRITEMOVEDATA_WANDER, 2, 2, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_ROUTE4_COOLTRAINER_F1
	object_event 63, 3, SPRITE_ACE_TRAINER_F, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_ROUTE4_COOLTRAINER_F2, OPP_LASS, 4
	object_event 57, 3, SPRITE_BALL_CUT_TREE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_ROUTE4_TM_WHIRLWIND, TM_WHIRLWIND

.Text:
	text "TODO"
	done
