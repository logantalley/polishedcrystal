YellowRoute16Gate1F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  0,  8, YELLOW_ROUTE_16, 1
	warp_event  0,  9, YELLOW_ROUTE_16, 2
	warp_event  7,  8, YELLOW_ROUTE_16, 3
	warp_event  7,  9, YELLOW_ROUTE_16, 3
	warp_event  0,  2, YELLOW_ROUTE_16, 5
	warp_event  0,  3, YELLOW_ROUTE_16, 6
	warp_event  7,  2, YELLOW_ROUTE_16, 7
	warp_event  7,  3, YELLOW_ROUTE_16, 8
	warp_event  6, 12, YELLOW_ROUTE_16_GATE_2F, 1

	def_coord_events

	def_bg_events

	def_object_events
	object_event 4, 5, SPRITE_OFFICER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_ROUTE16GATE1F_GUARD
	object_event 4, 3, SPRITE_GRAMPS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_ROUTE16GATE1F_GAMBLER

.Text:
	text "TODO"
	done
