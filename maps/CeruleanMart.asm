CeruleanMart_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/CeruleanMart.asm"

	def_coord_events

	def_bg_events

	def_object_events
	object_event 0, 5, SPRITE_CLERK, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_CERULEANMART_CLERK
	object_event 3, 4, SPRITE_ACE_TRAINER_M, SPRITEMOVEDATA_WALK_UP_DOWN, 2, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .CooltrainerMText, -1 ; TEXT_CERULEANMART_COOLTRAINER_M
	object_event 6, 2, SPRITE_ACE_TRAINER_F, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 2, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .CooltrainerFText, -1 ; TEXT_CERULEANMART_COOLTRAINER_F

.Todo:
	text "TODO"
	done

.CooltrainerMText:
	text "Use REPEL to keep"
	line "bugs and weak"
	cont "POKéMON away."
	para "Put your strongest"
	line "POKéMON at the"
	cont "top of the list"
	cont "for best results!"
	done

.CooltrainerFText:
	text "Have you seen any"
	line "RARE CANDY?"
	para "It's supposed to"
	line "make POKéMON go"
	cont "up one level!"
	done
