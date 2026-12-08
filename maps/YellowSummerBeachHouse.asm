YellowSummerBeachHouse_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  2,  7, YELLOW_ROUTE_19, 1
	warp_event  3,  7, YELLOW_ROUTE_19, 1

	def_coord_events

	def_bg_events
	bg_event  3,  0, BGEVENT_JUMPTEXT, .Text ; TEXT_SUMMERBEACHHOUSE_POSTER1
	bg_event  7,  0, BGEVENT_JUMPTEXT, .Text ; TEXT_SUMMERBEACHHOUSE_POSTER2
	bg_event 11,  0, BGEVENT_JUMPTEXT, .Text ; TEXT_SUMMERBEACHHOUSE_POSTER3
	bg_event 13,  1, BGEVENT_JUMPTEXT, .Text ; TEXT_SUMMERBEACHHOUSE_PRINTER

	def_object_events
	object_event 2, 3, SPRITE_FISHING_GURU, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_SUMMERBEACHHOUSE_SURFINDUDE
	pokemon_event 5, 3, PIKACHU, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_YELLOW, .Text, -1 ; TEXT_SUMMERBEACHHOUSE_PIKACHU

.Text:
	text "TODO"
	done
