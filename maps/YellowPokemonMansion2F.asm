YellowPokemonMansion2F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  5, 10, YELLOW_POKEMON_MANSION_1F, 5
	warp_event  7, 10, YELLOW_POKEMON_MANSION_3F, 1
	warp_event 25, 14, YELLOW_POKEMON_MANSION_3F, 3
	warp_event  6,  1, YELLOW_POKEMON_MANSION_3F, 2

	def_coord_events

	def_bg_events

	def_object_events
	object_event 3, 17, SPRITE_SUPER_NERD, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 2, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_POKEMONMANSION2F_SUPER_NERD, OPP_BURGLAR, 7
	object_event 28, 7, SPRITE_BALL_CUT_TREE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_POKEMONMANSION2F_CALCIUM, CALCIUM
	object_event 18, 2, SPRITE_BOOK_PAPER_POKEDEX, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_POKEMONMANSION2F_DIARY1
	object_event 3, 22, SPRITE_BOOK_PAPER_POKEDEX, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_POKEMONMANSION2F_DIARY2

.Text:
	text "TODO"
	done
