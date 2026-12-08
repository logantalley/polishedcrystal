YellowUndergroundPathRoute5_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  3,  7, YELLOW_ROUTE_5, 4
	warp_event  4,  7, YELLOW_ROUTE_5, 4
	warp_event  4,  4, YELLOW_UNDERGROUND_PATH_NORTH_SOUTH, 1

	def_coord_events

	def_bg_events

	def_object_events
	object_event 2, 3, SPRITE_TWIN, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_UNDERGROUNDPATHROUTE5_LITTLE_GIRL

.Text:
	text "TODO"
	done
