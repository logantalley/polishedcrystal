YellowChampionsRoom_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  3,  7, YELLOW_LANCES_ROOM, 2
	warp_event  4,  7, YELLOW_LANCES_ROOM, 3
	warp_event  3,  0, YELLOW_HALL_OF_FAME, 1
	warp_event  4,  0, YELLOW_HALL_OF_FAME, 1

	def_coord_events

	def_bg_events

	def_object_events
	object_event 4, 2, SPRITE_BLUE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_CHAMPIONSROOM_RIVAL
	object_event 3, 7, SPRITE_OAK, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_CHAMPIONSROOM_OAK

.Text:
	text "TODO"
	done
