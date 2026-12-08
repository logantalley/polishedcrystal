YellowUndergroundPathRoute8_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/YellowUndergroundPathRoute8.asm"

	def_coord_events

	def_bg_events

	def_object_events
	object_event 3, 4, SPRITE_LASS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_UNDERGROUNDPATHROUTE8_GIRL

.Text:
	text "TODO"
	done
