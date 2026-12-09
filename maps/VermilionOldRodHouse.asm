VermilionOldRodHouse_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/VermilionOldRodHouse.asm"

	def_coord_events

	def_bg_events

	def_object_events
	object_event 2, 4, SPRITE_FISHING_GURU, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_VERMILIONOLDRODHOUSE_FISHING_GURU

.Todo:
	text "TODO"
	done
