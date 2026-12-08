YellowRoute12SuperRodHouse_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/YellowRoute12SuperRodHouse.asm"

	def_coord_events

	def_bg_events

	def_object_events
	object_event 2, 4, SPRITE_FISHING_GURU, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_ROUTE12SUPERRODHOUSE_FISHING_GURU

.Text:
	text "TODO"
	done
