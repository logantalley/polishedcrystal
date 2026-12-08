YellowCeruleanTrashedHouse_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  2,  7, YELLOW_CERULEAN_CITY, 1
	warp_event  3,  7, YELLOW_CERULEAN_CITY, 1
	warp_event  3,  0, YELLOW_CERULEAN_CITY, 8

	def_coord_events

	def_bg_events
	bg_event  3,  0, BGEVENT_JUMPTEXT, .Text ; TEXT_CERULEANTRASHEDHOUSE_WALL_HOLE

	def_object_events
	object_event 2, 1, SPRITE_FISHING_GURU, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_CERULEANTRASHEDHOUSE_FISHING_GURU
	object_event 5, 6, SPRITE_LASS, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 2, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_CERULEANTRASHEDHOUSE_GIRL

.Text:
	text "TODO"
	done
