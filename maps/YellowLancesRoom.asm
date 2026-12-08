YellowLancesRoom_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/YellowLancesRoom.asm"

	def_coord_events

	def_bg_events

	def_object_events
	object_event 6, 1, SPRITE_LANCE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_LANCESROOM_LANCE, OPP_LANCE, 1

.Text:
	text "TODO"
	done
