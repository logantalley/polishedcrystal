CeladonMart4F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/CeladonMart4F.asm"

	def_coord_events

	def_bg_events
	bg_event 14,  1, BGEVENT_JUMPTEXT, .CurrentFloorSignText ; TEXT_CELADONMART4F_CURRENT_FLOOR_SIGN

	def_object_events
	object_event 5, 7, SPRITE_CLERK, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_CELADONMART4F_CLERK
	object_event 15, 5, SPRITE_SUPER_NERD, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 2, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .SuperNerdText, -1 ; TEXT_CELADONMART4F_SUPER_NERD
	object_event 5, 2, SPRITE_YOUNGSTER, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 2, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .YoungsterText, -1 ; TEXT_CELADONMART4F_YOUNGSTER

.Todo:
	text "TODO"
	done

.SuperNerdText:
	text "I'm getting a"
	line "gift for COPYCAT"
	cont "in CERULEAN CITY."
	para "It's got to be a"
	line "POKé DOLL. They"
	cont "are trendy!"
	done

.YoungsterText:
	text "I heard something"
	line "useful."
	para "You can run from"
	line "wild POKéMON by"
	cont "distracting them"
	cont "with a POKé DOLL!"
	done

.CurrentFloorSignText:
	text "Express yourself"
	line "with gifts!"
	para "4F: WISEMAN GIFTS"
	para "Evolution Special!"
	line "Element STONEs on"
	cont "sale now!"
	done
