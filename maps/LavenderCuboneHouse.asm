LavenderCuboneHouse_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/LavenderCuboneHouse.asm"

	def_coord_events

	def_bg_events

	def_object_events
	pokemon_event 3, 5, NIDORINO, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_PURPLE, .Todo, -1 ; TEXT_LAVENDERCUBONEHOUSE_CUBONE
	object_event 2, 4, SPRITE_LASS, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_LAVENDERCUBONEHOUSE_BRUNETTE_GIRL

.Todo:
	text "TODO"
	done
