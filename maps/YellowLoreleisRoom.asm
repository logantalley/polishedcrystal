YellowLoreleisRoom_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/YellowLoreleisRoom.asm"

	def_coord_events

	def_bg_events

	def_object_events
	object_event 5, 2, SPRITE_LORELEI, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_LORELEISROOM_LORELEI, OPP_LORELEI, 1

.Text:
	text "TODO"
	done
