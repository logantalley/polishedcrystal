Route12_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/Route12.asm"

	def_coord_events

	def_bg_events
	bg_event 13, 13, BGEVENT_JUMPTEXT, .SignText ; TEXT_ROUTE12_SIGN
	bg_event 11, 63, BGEVENT_JUMPTEXT, .SportFishingSignText ; TEXT_ROUTE12_SPORT_FISHING_SIGN

	def_object_events
	object_event 10, 62, SPRITE_BIG_SNORLAX, SPRITEMOVEDATA_SNORLAX, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .SnorlaxText, -1 ; TEXT_ROUTE12_SNORLAX
	object_event 14, 31, SPRITE_FISHER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_ROUTE12_FISHER1, OPP_FISHER, 3
	object_event 5, 39, SPRITE_FISHER, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_ROUTE12_FISHER2, OPP_FISHER, 4
	object_event 11, 92, SPRITE_ACE_TRAINER_M, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_ROUTE12_COOLTRAINER_M, OPP_JR_TRAINER_M, 9
	object_event 14, 76, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_ROUTE12_SUPER_NERD, OPP_ROCKER, 2
	object_event 12, 40, SPRITE_FISHER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_ROUTE12_FISHER3, OPP_FISHER, 5
	object_event 9, 52, SPRITE_FISHER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_ROUTE12_FISHER4, OPP_FISHER, 6
	object_event 6, 87, SPRITE_FISHER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_ROUTE12_FISHER5, OPP_FISHER, 11
	object_event 14, 35, SPRITE_BALL_CUT_TREE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_ROUTE12_TM_PAY_DAY, TM_PAY_DAY
	object_event 5, 89, SPRITE_BALL_CUT_TREE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_ROUTE12_IRON, IRON
	cuttree_event 7, 88, -1
	cuttree_event 9, 99, -1

.SnorlaxText:
	text "A sleeping POKéMON"
	line "blocks the way!"
	done

.Todo:
	text "TODO"
	done

.SignText:
	text "ROUTE 12 "
	line "North to LAVENDER"
	done

.SportFishingSignText:
	text "SPORT FISHING AREA"
	done
