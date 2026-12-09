GameCornerPrizeRoom_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/GameCornerPrizeRoom.asm"

	def_coord_events

	def_bg_events
	bg_event  2,  2, BGEVENT_JUMPTEXT, .Todo ; TEXT_GAMECORNERPRIZEROOM_PRIZE_VENDOR_1
	bg_event  4,  2, BGEVENT_JUMPTEXT, .Todo ; TEXT_GAMECORNERPRIZEROOM_PRIZE_VENDOR_2
	bg_event  6,  2, BGEVENT_JUMPTEXT, .Todo ; TEXT_GAMECORNERPRIZEROOM_PRIZE_VENDOR_3

	def_object_events
	object_event 1, 4, SPRITE_POKEFAN_M, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .BaldingGuyText, -1 ; TEXT_GAMECORNERPRIZEROOM_BALDING_GUY
	object_event 7, 3, SPRITE_GRAMPS, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 2, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .GamblerText, -1 ; TEXT_GAMECORNERPRIZEROOM_GAMBLER

.BaldingGuyText:
	text "I sure do fancy"
	line "that PORYGON!"
	para "But, it's hard to"
	line "win at slots!"
	done

.GamblerText:
	text "I had a major"
	line "haul today!"
	done

.Todo:
	text "TODO"
	done
