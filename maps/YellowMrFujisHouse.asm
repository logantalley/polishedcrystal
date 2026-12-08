YellowMrFujisHouse_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  2,  7, YELLOW_LAVENDER_TOWN, 3
	warp_event  3,  7, YELLOW_LAVENDER_TOWN, 3

	def_coord_events

	def_bg_events

	def_object_events
	object_event 3, 5, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_MRFUJISHOUSE_SUPER_NERD
	object_event 6, 3, SPRITE_TWIN, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_MRFUJISHOUSE_LITTLE_GIRL
	pokemon_event 6, 4, NIDORINO, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_PURPLE, .Text, -1 ; TEXT_MRFUJISHOUSE_PSYDUCK
	pokemon_event 1, 3, NIDORINO, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_PURPLE, .Text, -1 ; TEXT_MRFUJISHOUSE_NIDORINO
	object_event 3, 1, SPRITE_ELDER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_MRFUJISHOUSE_MR_FUJI
	object_event 3, 3, SPRITE_BOOK_PAPER_POKEDEX, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_MRFUJISHOUSE_POKEDEX

.Text:
	text "TODO"
	done
