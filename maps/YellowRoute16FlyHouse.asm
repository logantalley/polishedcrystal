YellowRoute16FlyHouse_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/YellowRoute16FlyHouse.asm"

	def_coord_events

	def_bg_events

	def_object_events
	object_event 2, 3, SPRITE_LASS, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_ROUTE16FLYHOUSE_BRUNETTE_GIRL
	pokemon_event 6, 4, PIDGEY, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_BROWN, .Text, -1 ; TEXT_ROUTE16FLYHOUSE_FEAROW

.Text:
	text "TODO"
	done
