FuchsiaGoodRodHouse_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/FuchsiaGoodRodHouse.asm"

	def_coord_events

	def_bg_events

	def_object_events
	object_event 5, 3, SPRITE_FISHING_GURU, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_FUCHSIAGOODRODHOUSE_FISHING_GURU

.Todo:
	text "TODO"
	done
