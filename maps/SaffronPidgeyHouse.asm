SaffronPidgeyHouse_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/SaffronPidgeyHouse.asm"

	def_coord_events

	def_bg_events

	def_object_events
	object_event 2, 3, SPRITE_LASS, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .BrunetteGirlText, -1 ; TEXT_SAFFRONPIDGEYHOUSE_BRUNETTE_GIRL
	pokemon_event 0, 4, PIDGEY, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_BROWN, .Todo, -1 ; TEXT_SAFFRONPIDGEYHOUSE_PIDGEY
	object_event 4, 1, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .YoungsterText, -1 ; TEXT_SAFFRONPIDGEYHOUSE_YOUNGSTER
	object_event 3, 3, SPRITE_BOOK_PAPER_POKEDEX, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .PaperText, -1 ; TEXT_SAFFRONPIDGEYHOUSE_PAPER

.BrunetteGirlText:
	text "Thank you for"
	line "writing. I hope"
	cont "to see you soon!"
	para "Hey! Don't look"
	line "at my letter!"
	done

.Todo:
	text "TODO"
	done

.YoungsterText:
	text "The COPYCAT is"
	line "cute! I'm getting"
	cont "her a POKé DOLL!"
	done

.PaperText:
	text "I was given a PP"
	line "UP as a gift."
	para "It's used for"
	line "increasing the PP"
	cont "of techniques!"
	done
