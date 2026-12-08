YellowSafariZoneNorth_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/YellowSafariZoneNorth.asm"

	def_coord_events

	def_bg_events
	bg_event 36,  4, BGEVENT_JUMPTEXT, .Text ; TEXT_SAFARIZONENORTH_REST_HOUSE_SIGN
	bg_event  4, 25, BGEVENT_JUMPTEXT, .Text ; TEXT_SAFARIZONENORTH_TRAINER_TIPS_1
	bg_event 13, 31, BGEVENT_JUMPTEXT, .Text ; TEXT_SAFARIZONENORTH_SIGN
	bg_event 19, 33, BGEVENT_JUMPTEXT, .Text ; TEXT_SAFARIZONENORTH_TRAINER_TIPS_2
	bg_event 26, 28, BGEVENT_JUMPTEXT, .Text ; TEXT_SAFARIZONENORTH_TRAINER_TIPS_3

	def_object_events
	object_event 25, 1, SPRITE_BALL_CUT_TREE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_SAFARIZONENORTH_PROTEIN, PROTEIN
	object_event 19, 7, SPRITE_BALL_CUT_TREE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_SAFARIZONENORTH_TM_SKULL_BASH, TM_SKULL_BASH

.Text:
	text "TODO"
	done
