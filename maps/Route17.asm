Route17_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/Route17.asm"

	def_coord_events

	def_bg_events
	bg_event  9, 51, BGEVENT_JUMPTEXT, .NoticeSign1Text ; TEXT_ROUTE17_NOTICE_SIGN1
	bg_event  9, 63, BGEVENT_JUMPTEXT, .TrainerTips1Text ; TEXT_ROUTE17_TRAINER_TIPS1
	bg_event  9, 75, BGEVENT_JUMPTEXT, .TrainerTips2Text ; TEXT_ROUTE17_TRAINER_TIPS2
	bg_event  9, 87, BGEVENT_JUMPTEXT, .SignText ; TEXT_ROUTE17_SIGN
	bg_event  9, 111, BGEVENT_JUMPTEXT, .NoticeSign2Text ; TEXT_ROUTE17_NOTICE_SIGN2
	bg_event  9, 141, BGEVENT_JUMPTEXT, .CyclingRoadEndsSignText ; TEXT_ROUTE17_CYCLING_ROAD_ENDS_SIGN

	def_object_events
	object_event 12, 19, SPRITE_BIKER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_ROUTE17_BIKER1, OPP_CUE_BALL, 4
	object_event 11, 16, SPRITE_BIKER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_ROUTE17_BIKER2, OPP_CUE_BALL, 5
	object_event 4, 18, SPRITE_BIKER, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_ROUTE17_BIKER3, OPP_BIKER, 8
	object_event 7, 32, SPRITE_BIKER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_ROUTE17_BIKER4, OPP_BIKER, 9
	object_event 14, 34, SPRITE_BIKER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_ROUTE17_BIKER5, OPP_BIKER, 10
	object_event 17, 58, SPRITE_BIKER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_ROUTE17_BIKER6, OPP_CUE_BALL, 6
	object_event 2, 68, SPRITE_BIKER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_ROUTE17_BIKER7, OPP_CUE_BALL, 7
	object_event 14, 98, SPRITE_BIKER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_ROUTE17_BIKER8, OPP_CUE_BALL, 8
	object_event 5, 98, SPRITE_BIKER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_ROUTE17_BIKER9, OPP_BIKER, 11
	object_event 10, 118, SPRITE_BIKER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_ROUTE17_BIKER10, OPP_BIKER, 12

.Todo:
	text "TODO"
	done

.NoticeSign1Text:
	text "It's a notice!"
	para "Watch out for"
	line "discarded items!"
	done

.TrainerTips1Text:
	text "TRAINER TIPS"
	para "All POKéMON are"
	line "unique."
	para "Even POKéMON of"
	line "the same type and"
	cont "level grow at"
	cont "different rates."
	done

.TrainerTips2Text:
	text "TRAINER TIPS"
	para "Press the A or B"
	line "Button to stay in"
	cont "place while on a"
	cont "slope."
	done

.SignText:
	text "ROUTE 17"
	line "CELADON CITY -"
	cont "FUCHSIA CITY"
	done

.NoticeSign2Text:
	text "It's a notice!"
	para "Don't throw the"
	line "game, throw POKé"
	cont "BALLs instead!"
	done

.CyclingRoadEndsSignText:
	text "CYCLING ROAD"
	line "Slope ends here!"
	done
