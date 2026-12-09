CeruleanTrashedHouse_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/CeruleanTrashedHouse.asm"

	def_coord_events

	def_bg_events
	bg_event  3,  0, BGEVENT_JUMPTEXT, .WallHoleText ; TEXT_CERULEANTRASHEDHOUSE_WALL_HOLE

	def_object_events
	object_event 2, 1, SPRITE_FISHING_GURU, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_CERULEANTRASHEDHOUSE_FISHING_GURU
	object_event 5, 6, SPRITE_LASS, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 2, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .GirlText, -1 ; TEXT_CERULEANTRASHEDHOUSE_GIRL

.Todo:
	text "TODO"
	done

.GirlText:
	text "TEAM ROCKET must"
	line "be trying to DIG"
	cont "their way into no"
	cont "good!"
	done

.WallHoleText:
	text "TEAM ROCKET left"
	line "a way out!"
	done
