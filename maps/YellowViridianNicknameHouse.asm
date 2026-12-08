YellowViridianNicknameHouse_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  2,  7, YELLOW_VIRIDIAN_CITY, 4
	warp_event  3,  7, YELLOW_VIRIDIAN_CITY, 4

	def_coord_events

	def_bg_events

	def_object_events
	object_event 5, 3, SPRITE_POKEFAN_M, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_VIRIDIANNICKNAMEHOUSE_BALDING_GUY
	object_event 1, 4, SPRITE_TWIN, SPRITEMOVEDATA_WALK_UP_DOWN, 2, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_VIRIDIANNICKNAMEHOUSE_LITTLE_GIRL
	pokemon_event 5, 5, PIDGEY, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_BROWN, .Text, -1 ; TEXT_VIRIDIANNICKNAMEHOUSE_SPEAROW
	object_event 4, 0, SPRITE_BOOK_PAPER_POKEDEX, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_VIRIDIANNICKNAMEHOUSE_SPEARY_SIGN

.Text:
	text "TODO"
	done
