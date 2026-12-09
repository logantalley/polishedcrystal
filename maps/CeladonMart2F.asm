CeladonMart2F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/CeladonMart2F.asm"

	def_coord_events

	def_bg_events
	bg_event 14,  1, BGEVENT_JUMPTEXT, .CurrentFloorSignText ; TEXT_CELADONMART2F_CURRENT_FLOOR_SIGN

	def_object_events
	object_event 5, 3, SPRITE_CLERK, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_CELADONMART2F_CLERK1
	object_event 6, 3, SPRITE_CLERK, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_CELADONMART2F_CLERK2
	object_event 19, 5, SPRITE_POKEFAN_M, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .MiddleAgedManText, -1 ; TEXT_CELADONMART2F_MIDDLE_AGED_MAN
	object_event 14, 4, SPRITE_LASS, SPRITEMOVEDATA_WALK_UP_DOWN, 2, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .GirlText, -1 ; TEXT_CELADONMART2F_GIRL

.Todo:
	text "TODO"
	done

.MiddleAgedManText:
	text "SUPER REPEL keeps"
	line "weak POKéMON at"
	cont "bay..."
	para "Hmm, it's a more"
	line "powerful REPEL!"
	done

.GirlText:
	text "For long outings,"
	line "you should buy"
	cont "REVIVE."
	done

.CurrentFloorSignText:
	text "Top Grade Items"
	line "for Trainers!"
	para "2F: TRAINER'S"
	line "    MARKET"
	done
