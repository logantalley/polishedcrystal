YellowVermilionPidgeyHouse_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  2,  7, YELLOW_VERMILION_CITY, 5
	warp_event  3,  7, YELLOW_VERMILION_CITY, 5

	def_coord_events

	def_bg_events

	def_object_events
	object_event 5, 3, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_VERMILIONPIDGEYHOUSE_YOUNGSTER
	pokemon_event 3, 5, PIDGEY, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_BROWN, .Text, -1 ; TEXT_VERMILIONPIDGEYHOUSE_PIDGEY
	object_event 4, 3, SPRITE_BOOK_PAPER_POKEDEX, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_VERMILIONPIDGEYHOUSE_LETTER

.Text:
	text "TODO"
	done
