UndergroundPathRoute7_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/UndergroundPathRoute7.asm"

	def_coord_events

	def_bg_events

	def_object_events
	object_event 2, 4, SPRITE_POKEFAN_M, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .MiddleAgedManText, -1 ; TEXT_UNDERGROUNDPATHROUTE7_MIDDLE_AGED_MAN

.MiddleAgedManText:
	text "I heard a sleepy"
	line "POKéMON appeared"
	cont "near CELADON CITY."
	done
