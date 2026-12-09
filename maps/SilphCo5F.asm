SilphCo5F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/SilphCo5F.asm"

	def_coord_events

	def_bg_events

	def_object_events
	object_event 13, 9, SPRITE_SILPH_EMPLOYEE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_SILPHCO5F_SILPH_WORKER_M
	object_event 8, 16, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_SILPHCO5F_ROCKET1, OPP_ROCKET, 28
	object_event 8, 3, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_SILPHCO5F_SCIENTIST, OPP_SCIENTIST, 6
	object_event 18, 10, SPRITE_ROCKER, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_SILPHCO5F_ROCKER, OPP_JUGGLER, 1
	object_event 28, 4, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_SILPHCO5F_ROCKET2, OPP_ROCKET, 29
	object_event 2, 13, SPRITE_BALL_CUT_TREE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_SILPHCO5F_TM_TAKE_DOWN, TM_TAKE_DOWN
	object_event 4, 6, SPRITE_BALL_CUT_TREE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_SILPHCO5F_PROTEIN, PROTEIN
	object_event 21, 16, SPRITE_BALL_CUT_TREE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_SILPHCO5F_CARD_KEY, CARD_KEY
	object_event 22, 12, SPRITE_BOOK_PAPER_POKEDEX, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .PokemonReport1Text, -1 ; TEXT_SILPHCO5F_POKEMON_REPORT1
	object_event 25, 10, SPRITE_BOOK_PAPER_POKEDEX, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .PokemonReport2Text, -1 ; TEXT_SILPHCO5F_POKEMON_REPORT2
	object_event 24, 6, SPRITE_BOOK_PAPER_POKEDEX, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .PokemonReport3Text, -1 ; TEXT_SILPHCO5F_POKEMON_REPORT3

.Todo:
	text "TODO"
	done

.PokemonReport1Text:
	text "It's a POKéMON"
	line "REPORT!"
	para "POKéMON LAB"
	line "created PORYGON,"
	cont "the first virtual"
	cont "reality POKéMON."
	done

.PokemonReport2Text:
	text "It's a POKéMON"
	line "REPORT!"
	para "Over 160 POKéMON"
	line "techniques have"
	cont "been confirmed."
	done

.PokemonReport3Text:
	text "It's a POKéMON"
	line "REPORT!"
	para "4 POKéMON evolve"
	line "only when traded"
	cont "by link-cable."
	done
