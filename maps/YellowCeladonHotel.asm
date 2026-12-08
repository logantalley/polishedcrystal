YellowCeladonHotel_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  3,  7, YELLOW_CELADON_CITY, 13
	warp_event  4,  7, YELLOW_CELADON_CITY, 13

	def_coord_events

	def_bg_events

	def_object_events
	object_event 3, 1, SPRITE_GRANNY, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_CELADONHOTEL_GRANNY
	object_event 2, 4, SPRITE_BEAUTY, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_CELADONHOTEL_BEAUTY
	object_event 8, 4, SPRITE_SUPER_NERD, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 2, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_CELADONHOTEL_SUPER_NERD

.Text:
	text "TODO"
	done
