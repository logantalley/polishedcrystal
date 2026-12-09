PewterNidoranHouse_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/PewterNidoranHouse.asm"

	def_coord_events

	def_bg_events

	def_object_events
	pokemon_event 4, 5, NIDORINO, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_PURPLE, .Todo, -1 ; TEXT_PEWTERNIDORANHOUSE_NIDORAN
	object_event 3, 5, SPRITE_CHILD, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .LittleBoyText, -1 ; TEXT_PEWTERNIDORANHOUSE_LITTLE_BOY
	object_event 1, 2, SPRITE_POKEFAN_M, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .MiddleAgedManText, -1 ; TEXT_PEWTERNIDORANHOUSE_MIDDLE_AGED_MAN

.Todo:
	text "TODO"
	done

.LittleBoyText:
	text "NIDORAN sit!"
	done

.MiddleAgedManText:
	text "Our POKéMON's an"
	line "outsider, so it's"
	cont "hard to handle."
	para "An outsider is a"
	line "POKéMON that you"
	cont "get in a trade."
	para "It grows fast, but"
	line "it may ignore an"
	cont "unskilled trainer"
	cont "in battle!"
	para "If only we had"
	line "some BADGEs..."
	done
