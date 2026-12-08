YellowGameCornerPrizeRoom_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  4,  7, YELLOW_CELADON_CITY, 10
	warp_event  5,  7, YELLOW_CELADON_CITY, 10

	def_coord_events

	def_bg_events
	bg_event  2,  2, BGEVENT_JUMPTEXT, .Text ; TEXT_GAMECORNERPRIZEROOM_PRIZE_VENDOR_1
	bg_event  4,  2, BGEVENT_JUMPTEXT, .Text ; TEXT_GAMECORNERPRIZEROOM_PRIZE_VENDOR_2
	bg_event  6,  2, BGEVENT_JUMPTEXT, .Text ; TEXT_GAMECORNERPRIZEROOM_PRIZE_VENDOR_3

	def_object_events
	object_event 1, 4, SPRITE_POKEFAN_M, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_GAMECORNERPRIZEROOM_BALDING_GUY
	object_event 7, 3, SPRITE_GRAMPS, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 2, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_GAMECORNERPRIZEROOM_GAMBLER

.Text:
	text "TODO"
	done
