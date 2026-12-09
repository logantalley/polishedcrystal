ChampionsRoom_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/ChampionsRoom.asm"

	def_coord_events

	def_bg_events

	def_object_events
	object_event 4, 2, SPRITE_BLUE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_CHAMPIONSROOM_RIVAL
	object_event 3, 7, SPRITE_OAK, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .OakText, -1 ; TEXT_CHAMPIONSROOM_OAK

.Todo:
	text "TODO"
	done

.OakText:
	text "OAK: <PLAYER>!"
	done
