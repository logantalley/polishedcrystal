YellowLavenderCuboneHouse_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  2,  7, YELLOW_LAVENDER_TOWN, 5
	warp_event  3,  7, YELLOW_LAVENDER_TOWN, 5

	def_coord_events

	def_bg_events

	def_object_events
	pokemon_event 3, 5, NIDORINO, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_PURPLE, .Text, -1 ; TEXT_LAVENDERCUBONEHOUSE_CUBONE
	object_event 2, 4, SPRITE_LASS, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_LAVENDERCUBONEHOUSE_BRUNETTE_GIRL

.Text:
	text "TODO"
	done
