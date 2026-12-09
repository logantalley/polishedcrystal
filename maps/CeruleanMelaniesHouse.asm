CeruleanMelaniesHouse_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/CeruleanMelaniesHouse.asm"

	def_coord_events

	def_bg_events

	def_object_events
	object_event 3, 1, SPRITE_LASS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_CERULEANMELANIESHOUSE_MELANIE
	pokemon_event 4, 1, BULBASAUR, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_GREEN, .Todo, -1 ; TEXT_CERULEANMELANIESHOUSE_BULBASAUR
	pokemon_event 1, 4, ODDISH, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_BLUE, .Todo, -1 ; TEXT_CERULEANMELANIESHOUSE_ODDISH
	pokemon_event 5, 3, SANDSHREW, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_BROWN, .Todo, -1 ; TEXT_CERULEANMELANIESHOUSE_SANDSHREW

.Todo:
	text "TODO"
	done
