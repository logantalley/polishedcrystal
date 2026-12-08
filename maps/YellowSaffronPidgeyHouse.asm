YellowSaffronPidgeyHouse_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  2,  7, YELLOW_SAFFRON_CITY, 4
	warp_event  3,  7, YELLOW_SAFFRON_CITY, 4

	def_coord_events

	def_bg_events

	def_object_events
	object_event 2, 3, SPRITE_LASS, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_SAFFRONPIDGEYHOUSE_BRUNETTE_GIRL
	pokemon_event 0, 4, PIDGEY, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_BROWN, .Text, -1 ; TEXT_SAFFRONPIDGEYHOUSE_PIDGEY
	object_event 4, 1, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_SAFFRONPIDGEYHOUSE_YOUNGSTER
	object_event 3, 3, SPRITE_BOOK_PAPER_POKEDEX, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_SAFFRONPIDGEYHOUSE_PAPER

.Text:
	text "TODO"
	done
