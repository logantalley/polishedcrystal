YellowAgathasRoom_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  4, 11, YELLOW_BRUNOS_ROOM, 3
	warp_event  5, 11, YELLOW_BRUNOS_ROOM, 4
	warp_event  4,  0, YELLOW_LANCES_ROOM, 1
	warp_event  5,  0, YELLOW_LANCES_ROOM, 1

	def_coord_events

	def_bg_events

	def_object_events
	object_event 5, 2, SPRITE_AGATHA, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_AGATHASROOM_AGATHA, OPP_AGATHA, 1

.Text:
	text "TODO"
	done
