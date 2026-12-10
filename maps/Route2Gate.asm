Route2Gate_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/Route2Gate.asm"

	def_coord_events

	def_bg_events

	def_object_events
	object_event 1, 4, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, .AideScript, -1 ; TEXT_ROUTE2GATE_OAKS_AIDE
	object_event 5, 4, SPRITE_YOUNGSTER, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 2, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .YoungsterText, -1 ; TEXT_ROUTE2GATE_YOUNGSTER

.AideScript:
	oaks_aide 10, verbosegivetmhm, TM_FLASH, "TM70", EVENT_GOT_HM05

.AfterText:
	text "The TM FLASH"
	line "lights even the"
	cont "darkest dungeons."
	done

.YoungsterText:
	text "Once a POKéMON"
	line "learns FLASH, you"
	cont "can get through"
	cont "ROCK TUNNEL."
	done
