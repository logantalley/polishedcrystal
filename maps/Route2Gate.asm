Route2Gate_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/Route2Gate.asm"

	def_coord_events

	def_bg_events

	def_object_events
	object_event 1, 4, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_ROUTE2GATE_OAKS_AIDE
	object_event 5, 4, SPRITE_YOUNGSTER, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 2, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .YoungsterText, -1 ; TEXT_ROUTE2GATE_YOUNGSTER

.Todo:
	text "TODO"
	done

.YoungsterText:
	text "Once a POKéMON"
	line "learns FLASH, you"
	cont "can get through"
	cont "ROCK TUNNEL."
	done
