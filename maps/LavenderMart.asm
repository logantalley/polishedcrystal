LavenderMart_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/LavenderMart.asm"

	def_coord_events

	def_bg_events

	def_object_events
	object_event 0, 5, SPRITE_CLERK, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_LAVENDERMART_CLERK
	object_event 3, 4, SPRITE_POKEFAN_M, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .BaldingGuyText, -1 ; TEXT_LAVENDERMART_BALDING_GUY
	object_event 7, 2, SPRITE_ACE_TRAINER_M, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_LAVENDERMART_COOLTRAINER_M

.Todo:
	text "TODO"
	done

.BaldingGuyText:
	text "I'm searching for"
	line "items that raise"
	cont "the abilities of"
	cont "POKéMON during a"
	cont "single battle."
	para "X ATTACK, X"
	line "DEFEND, X SPEED"
	cont "and X SPECIAL are"
	cont "what I'm after."
	para "Do you know where"
	line "I can get them?"
	done
