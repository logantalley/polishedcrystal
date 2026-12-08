YellowPewterNidoranHouse_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  2,  7, YELLOW_PEWTER_CITY, 4
	warp_event  3,  7, YELLOW_PEWTER_CITY, 4

	def_coord_events

	def_bg_events

	def_object_events
	pokemon_event 4, 5, NIDORINO, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_PURPLE, .Text, -1 ; TEXT_PEWTERNIDORANHOUSE_NIDORAN
	object_event 3, 5, SPRITE_CHILD, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_PEWTERNIDORANHOUSE_LITTLE_BOY
	object_event 1, 2, SPRITE_POKEFAN_M, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_PEWTERNIDORANHOUSE_MIDDLE_AGED_MAN

.Text:
	text "TODO"
	done
