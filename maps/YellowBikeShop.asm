YellowBikeShop_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  2,  7, YELLOW_CERULEAN_CITY, 5
	warp_event  3,  7, YELLOW_CERULEAN_CITY, 5

	def_coord_events

	def_bg_events

	def_object_events
	object_event 6, 2, SPRITE_CLERK, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_BIKESHOP_CLERK
	object_event 5, 6, SPRITE_POKEFAN_F, SPRITEMOVEDATA_WALK_UP_DOWN, 2, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_BIKESHOP_MIDDLE_AGED_WOMAN
	object_event 1, 3, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_BIKESHOP_YOUNGSTER

.Text:
	text "TODO"
	done
