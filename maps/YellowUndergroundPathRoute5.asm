YellowUndergroundPathRoute5_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/YellowUndergroundPathRoute5.asm"

	def_coord_events

	def_bg_events

	def_object_events
	object_event 2, 3, SPRITE_TWIN, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_UNDERGROUNDPATHROUTE5_LITTLE_GIRL

.Text:
	text "TODO"
	done
