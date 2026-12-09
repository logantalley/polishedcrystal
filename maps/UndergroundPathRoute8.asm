UndergroundPathRoute8_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/UndergroundPathRoute8.asm"

	def_coord_events

	def_bg_events

	def_object_events
	object_event 3, 4, SPRITE_LASS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .GirlText, -1 ; TEXT_UNDERGROUNDPATHROUTE8_GIRL

.GirlText:
	text "The dept. store"
	line "in CELADON has a"
	cont "great selection!"
	done
