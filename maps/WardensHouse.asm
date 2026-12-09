WardensHouse_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/WardensHouse.asm"

	def_coord_events

	def_bg_events
	bg_event  4,  3, BGEVENT_JUMPTEXT, .Todo ; TEXT_WARDENSHOUSE_DISPLAY_LEFT
	bg_event  5,  3, BGEVENT_JUMPTEXT, .Todo ; TEXT_WARDENSHOUSE_DISPLAY_RIGHT

	def_object_events
	object_event 2, 3, SPRITE_ELDER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_WARDENSHOUSE_WARDEN
	object_event 8, 3, SPRITE_BALL_CUT_TREE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_WARDENSHOUSE_RARE_CANDY, RARE_CANDY
	strengthboulder_event 8, 4 ; TEXT_WARDENSHOUSE_BOULDER

.Todo:
	text "TODO"
	done
