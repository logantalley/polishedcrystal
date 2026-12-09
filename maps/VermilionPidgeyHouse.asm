VermilionPidgeyHouse_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/VermilionPidgeyHouse.asm"

	def_coord_events

	def_bg_events

	def_object_events
	object_event 5, 3, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .YoungsterText, -1 ; TEXT_VERMILIONPIDGEYHOUSE_YOUNGSTER
	pokemon_event 3, 5, PIDGEY, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_BROWN, .Todo, -1 ; TEXT_VERMILIONPIDGEYHOUSE_PIDGEY
	object_event 4, 3, SPRITE_BOOK_PAPER_POKEDEX, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .LetterText, -1 ; TEXT_VERMILIONPIDGEYHOUSE_LETTER

.YoungsterText:
	text "I'm getting my"
	line "PIDGEY to fly a"
	cont "letter to SAFFRON"
	cont "in the north!"
	done

.Todo:
	text "TODO"
	done

.LetterText:
	text "Dear PIPPI, I hope"
	line "to see you soon."
	para "I heard SAFFRON"
	line "has problems with"
	cont "TEAM ROCKET."
	para "VERMILION appears"
	line "to be safe."
	done
