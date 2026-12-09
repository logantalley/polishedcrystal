ViridianNicknameHouse_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/ViridianNicknameHouse.asm"

	def_coord_events

	def_bg_events

	def_object_events
	object_event 5, 3, SPRITE_POKEFAN_M, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .BaldingGuyText, -1 ; TEXT_VIRIDIANNICKNAMEHOUSE_BALDING_GUY
	object_event 1, 4, SPRITE_TWIN, SPRITEMOVEDATA_WALK_UP_DOWN, 2, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .LittleGirlText, -1 ; TEXT_VIRIDIANNICKNAMEHOUSE_LITTLE_GIRL
	pokemon_event 5, 5, PIDGEY, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_BROWN, .Todo, -1 ; TEXT_VIRIDIANNICKNAMEHOUSE_SPEAROW
	object_event 4, 0, SPRITE_BOOK_PAPER_POKEDEX, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .SpearySignText, -1 ; TEXT_VIRIDIANNICKNAMEHOUSE_SPEARY_SIGN

.BaldingGuyText:
	text "Coming up with"
	line "nicknames is fun,"
	cont "but hard."
	para "Simple names are"
	line "the easiest to"
	cont "remember."
	done

.LittleGirlText:
	text "My Daddy loves"
	line "POKéMON too."
	done

.Todo:
	text "TODO"
	done

.SpearySignText:
	text "SPEAROW"
	line "Name: SPEARY"
	done
