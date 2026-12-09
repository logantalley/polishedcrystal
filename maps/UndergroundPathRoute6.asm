UndergroundPathRoute6_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/UndergroundPathRoute6.asm"

	def_coord_events

	def_bg_events

	def_object_events
	object_event 2, 3, SPRITE_LASS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .GirlText, -1 ; TEXT_UNDERGROUNDPATHROUTE6_GIRL

.GirlText:
	text "People often lose"
	line "things in that"
	cont "UNDERGROUND PATH."
	done
