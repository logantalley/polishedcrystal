Route4_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/Route4.asm"

	def_coord_events

	def_bg_events
	bg_event 12,  5, BGEVENT_JUMPTEXT, .Todo ; TEXT_ROUTE4_POKECENTER_SIGN
	bg_event 17,  7, BGEVENT_JUMPTEXT, .MtMoonSignText ; TEXT_ROUTE4_MT_MOON_SIGN
	bg_event 27,  7, BGEVENT_JUMPTEXT, .SignText ; TEXT_ROUTE4_SIGN

	def_object_events
	object_event 9, 8, SPRITE_ACE_TRAINER_F, SPRITEMOVEDATA_WANDER, 2, 2, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .CooltrainerF1Text, -1 ; TEXT_ROUTE4_COOLTRAINER_F1
	object_event 63, 3, SPRITE_ACE_TRAINER_F, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_ROUTE4_COOLTRAINER_F2, OPP_LASS, 4
	object_event 57, 3, SPRITE_BALL_CUT_TREE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_ROUTE4_TM_WHIRLWIND, TM_WHIRLWIND

.CooltrainerF1Text:
	text "Ouch! I tripped"
	line "over a rocky"
	cont "POKéMON, GEODUDE!"
	done

.Todo:
	text "TODO"
	done

.MtMoonSignText:
	text "MT.MOON"
	line "Tunnel Entrance"
	done

.SignText:
	text "ROUTE 4"
	line "MT.MOON -"
	cont "CERULEAN CITY"
	done
