PokemonMansion2F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/PokemonMansion2F.asm"

	def_coord_events

	def_bg_events

	def_object_events
	object_event 3, 17, SPRITE_SUPER_NERD, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 2, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_POKEMONMANSION2F_SUPER_NERD, OPP_BURGLAR, 7
	object_event 28, 7, SPRITE_BALL_CUT_TREE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_POKEMONMANSION2F_CALCIUM, CALCIUM
	object_event 18, 2, SPRITE_BOOK_PAPER_POKEDEX, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Diary1Text, -1 ; TEXT_POKEMONMANSION2F_DIARY1
	object_event 3, 22, SPRITE_BOOK_PAPER_POKEDEX, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Diary2Text, -1 ; TEXT_POKEMONMANSION2F_DIARY2

.Todo:
	text "TODO"
	done

.Diary1Text:
	text "Diary: July 5"
	line "Guyana,"
	cont "South America"
	para "A new POKéMON was"
	line "discovered deep"
	cont "in the jungle."
	done

.Diary2Text:
	text "Diary: July 10"
	line "We christened the"
	cont "newly discovered"
	cont "POKéMON, MEW."
	done
