YellowCeladonMart2F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event 12,  1, YELLOW_CELADON_MART_1F, 5
	warp_event 16,  1, YELLOW_CELADON_MART_3F, 2
	warp_event  1,  1, YELLOW_CELADON_MART_ELEVATOR, 1

	def_coord_events

	def_bg_events
	bg_event 14,  1, BGEVENT_JUMPTEXT, .Text ; TEXT_CELADONMART2F_CURRENT_FLOOR_SIGN

	def_object_events
	object_event 5, 3, SPRITE_CLERK, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_CELADONMART2F_CLERK1
	object_event 6, 3, SPRITE_CLERK, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_CELADONMART2F_CLERK2
	object_event 19, 5, SPRITE_POKEFAN_M, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_CELADONMART2F_MIDDLE_AGED_MAN
	object_event 14, 4, SPRITE_LASS, SPRITEMOVEDATA_WALK_UP_DOWN, 2, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_CELADONMART2F_GIRL

.Text:
	text "TODO"
	done
