PokemonMansion3F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/PokemonMansion3F.asm"

	def_coord_events

	def_bg_events

	def_object_events
	object_event 5, 11, SPRITE_SUPER_NERD, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 2, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_POKEMONMANSION3F_SUPER_NERD, OPP_BURGLAR, 8
	object_event 20, 11, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_POKEMONMANSION3F_SCIENTIST, OPP_SCIENTIST, 12
	object_event 1, 16, SPRITE_BALL_CUT_TREE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_POKEMONMANSION3F_MAX_POTION, MAX_POTION
	object_event 25, 5, SPRITE_BALL_CUT_TREE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_POKEMONMANSION3F_IRON, IRON
	object_event 6, 12, SPRITE_BOOK_PAPER_POKEDEX, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .DiaryText, -1 ; TEXT_POKEMONMANSION3F_DIARY

.Todo:
	text "TODO"
	done

.DiaryText:
	text "Diary: Feb. 6"
	line "MEW gave birth."
	para "We named the"
	line "newborn MEWTWO."
	done
