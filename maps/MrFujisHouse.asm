MrFujisHouse_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/MrFujisHouse.asm"

	def_coord_events

	def_bg_events

	def_object_events
	object_event 3, 5, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_MRFUJISHOUSE_SUPER_NERD
	object_event 6, 3, SPRITE_TWIN, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_MRFUJISHOUSE_LITTLE_GIRL
	pokemon_event 6, 4, NIDORINO, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_PURPLE, .Todo, -1 ; TEXT_MRFUJISHOUSE_PSYDUCK
	pokemon_event 1, 3, NIDORINO, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_PURPLE, .Todo, -1 ; TEXT_MRFUJISHOUSE_NIDORINO
	object_event 3, 1, SPRITE_ELDER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_MRFUJISHOUSE_MR_FUJI
	object_event 3, 3, SPRITE_BOOK_PAPER_POKEDEX, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .PokedexText, -1 ; TEXT_MRFUJISHOUSE_POKEDEX

.Todo:
	text "TODO"
	done

.PokedexText:
	text "POKéMON Monthly"
	line "Grand Prize"
	cont "Drawing!"
	para "The application"
	line "form is..."
	para "Gone! It's been"
	line "clipped out!"
	done
