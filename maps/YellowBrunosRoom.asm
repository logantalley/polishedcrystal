YellowBrunosRoom_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/YellowBrunosRoom.asm"

	def_coord_events

	def_bg_events

	def_object_events
	object_event 5, 2, SPRITE_BRUNO, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_BRUNOSROOM_BRUNO, OPP_BRUNO, 1

.Text:
	text "TODO"
	done
