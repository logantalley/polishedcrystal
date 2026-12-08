YellowChampionsRoom_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/YellowChampionsRoom.asm"

	def_coord_events

	def_bg_events

	def_object_events
	object_event 4, 2, SPRITE_BLUE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_CHAMPIONSROOM_RIVAL
	object_event 3, 7, SPRITE_OAK, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_CHAMPIONSROOM_OAK

.Text:
	text "TODO"
	done
