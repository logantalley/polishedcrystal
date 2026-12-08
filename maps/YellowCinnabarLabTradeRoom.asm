YellowCinnabarLabTradeRoom_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  2,  7, YELLOW_CINNABAR_LAB, 3
	warp_event  3,  7, YELLOW_CINNABAR_LAB, 3

	def_coord_events

	def_bg_events

	def_object_events
	object_event 3, 2, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_CINNABARLABTRADEROOM_SUPER_NERD
	object_event 1, 4, SPRITE_GRAMPS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_CINNABARLABTRADEROOM_GRAMPS
	object_event 5, 5, SPRITE_BEAUTY, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_CINNABARLABTRADEROOM_BEAUTY

.Text:
	text "TODO"
	done
