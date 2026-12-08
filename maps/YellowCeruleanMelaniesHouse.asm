YellowCeruleanMelaniesHouse_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  2,  7, YELLOW_CERULEAN_CITY, 2
	warp_event  3,  7, YELLOW_CERULEAN_CITY, 2

	def_coord_events

	def_bg_events

	def_object_events
	object_event 3, 1, SPRITE_LASS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_CERULEANMELANIESHOUSE_MELANIE
	pokemon_event 4, 1, BULBASAUR, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_GREEN, .Text, -1 ; TEXT_CERULEANMELANIESHOUSE_BULBASAUR
	pokemon_event 1, 4, ODDISH, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_BLUE, .Text, -1 ; TEXT_CERULEANMELANIESHOUSE_ODDISH
	pokemon_event 5, 3, SANDSHREW, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_BROWN, .Text, -1 ; TEXT_CERULEANMELANIESHOUSE_SANDSHREW

.Text:
	text "TODO"
	done
