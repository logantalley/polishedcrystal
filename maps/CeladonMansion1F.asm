CeladonMansion1F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/CeladonMansion1F.asm"

	def_coord_events

	def_bg_events
	bg_event  4,  9, BGEVENT_JUMPTEXT, .ManagersSuiteSignText ; TEXT_CELADONMANSION1F_MANAGERS_SUITE_SIGN

	def_object_events
	pokemon_event 0, 5, NIDORINO, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_PURPLE, .Todo, -1 ; TEXT_CELADONMANSION1F_MEOWTH
	object_event 1, 5, SPRITE_GRANNY, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_CELADONMANSION1F_GRANNY
	object_event 1, 8, SPRITE_CLEFAIRY, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 2, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_CELADONMANSION1F_CLEFAIRY
	pokemon_event 4, 4, NIDORINO, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_PURPLE, .Todo, -1 ; TEXT_CELADONMANSION1F_NIDORANF

.Todo:
	text "TODO"
	done

.ManagersSuiteSignText:
	text "CELADON MANSION"
	line "Manager's Suite"
	done
