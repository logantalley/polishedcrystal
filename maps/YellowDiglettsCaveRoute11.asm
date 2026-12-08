YellowDiglettsCaveRoute11_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  2,  7, YELLOW_ROUTE_11, 5
	warp_event  3,  7, YELLOW_ROUTE_11, 5
	warp_event  4,  4, YELLOW_DIGLETTS_CAVE, 2

	def_coord_events

	def_bg_events

	def_object_events
	object_event 2, 3, SPRITE_GRAMPS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_DIGLETTSCAVEROUTE11_GAMBLER

.Text:
	text "TODO"
	done
