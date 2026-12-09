CinnabarLabFossilRoom_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/CinnabarLabFossilRoom.asm"

	def_coord_events

	def_bg_events

	def_object_events
	object_event 5, 2, SPRITE_SCIENTIST, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 2, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_CINNABARLABFOSSILROOM_SCIENTIST1
	object_event 7, 6, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_CINNABARLABFOSSILROOM_SCIENTIST2

.Todo:
	text "TODO"
	done
