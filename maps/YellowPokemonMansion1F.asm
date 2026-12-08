YellowPokemonMansion1F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  4, 27, YELLOW_CINNABAR_ISLAND, 1
	warp_event  5, 27, YELLOW_CINNABAR_ISLAND, 1
	warp_event  6, 27, YELLOW_CINNABAR_ISLAND, 1
	warp_event  7, 27, YELLOW_CINNABAR_ISLAND, 1
	warp_event  5, 10, YELLOW_POKEMON_MANSION_2F, 1
	warp_event 21, 23, YELLOW_POKEMON_MANSION_B1F, 1
	warp_event 26, 27, YELLOW_POKEMON_MANSION_B1F, 1
	warp_event 27, 27, YELLOW_POKEMON_MANSION_B1F, 1

	def_coord_events

	def_bg_events

	def_object_events
	object_event 17, 17, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_POKEMONMANSION1F_SCIENTIST, OPP_SCIENTIST, 4
	object_event 14, 3, SPRITE_BALL_CUT_TREE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_POKEMONMANSION1F_ESCAPE_ROPE, ESCAPE_ROPE
	object_event 18, 21, SPRITE_BALL_CUT_TREE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_POKEMONMANSION1F_CARBOS, CARBOS

.Text:
	text "TODO"
	done
