YellowHallOfFame_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/YellowHallOfFame.asm"

	def_coord_events

	def_bg_events

	def_object_events
	object_event 5, 2, SPRITE_OAK, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_HALLOFFAME_OAK

.Text:
	text "TODO"
	done
