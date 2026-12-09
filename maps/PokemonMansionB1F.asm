PokemonMansionB1F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/PokemonMansionB1F.asm"

	def_coord_events

	def_bg_events

	def_object_events
	object_event 16, 23, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_POKEMONMANSIONB1F_BURGLAR, OPP_BURGLAR, 9
	object_event 27, 11, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_POKEMONMANSIONB1F_SCIENTIST, OPP_SCIENTIST, 13
	object_event 10, 2, SPRITE_BALL_CUT_TREE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_POKEMONMANSIONB1F_RARE_CANDY, RARE_CANDY
	object_event 1, 22, SPRITE_BALL_CUT_TREE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_POKEMONMANSIONB1F_FULL_RESTORE, FULL_RESTORE
	object_event 19, 25, SPRITE_BALL_CUT_TREE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_POKEMONMANSIONB1F_TM_BLIZZARD, TM_BLIZZARD
	object_event 5, 4, SPRITE_BALL_CUT_TREE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_POKEMONMANSIONB1F_TM_SOLARBEAM, TM_SOLARBEAM
	object_event 16, 20, SPRITE_BOOK_PAPER_POKEDEX, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .DiaryText, -1 ; TEXT_POKEMONMANSIONB1F_DIARY
	object_event 5, 13, SPRITE_BALL_CUT_TREE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_POKEMONMANSIONB1F_SECRET_KEY, SECRET_KEY

.Todo:
	text "TODO"
	done

.DiaryText:
	text "Diary"
	line "MEWTWO is far too"
	cont "powerful."
	para "We have failed to"
	line "curb its vicious"
	cont "tendencies..."
	done
