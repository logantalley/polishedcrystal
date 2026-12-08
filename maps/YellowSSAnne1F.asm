YellowSSAnne1F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event 26,  0, YELLOW_VERMILION_DOCK, 2
	warp_event 27,  0, YELLOW_VERMILION_DOCK, 2
	warp_event 31,  8, YELLOW_SS_ANNE_1F_ROOMS, 1
	warp_event 23,  8, YELLOW_SS_ANNE_1F_ROOMS, 2
	warp_event 19,  8, YELLOW_SS_ANNE_1F_ROOMS, 3
	warp_event 15,  8, YELLOW_SS_ANNE_1F_ROOMS, 4
	warp_event 11,  8, YELLOW_SS_ANNE_1F_ROOMS, 5
	warp_event  7,  8, YELLOW_SS_ANNE_1F_ROOMS, 6
	warp_event  2,  6, YELLOW_SS_ANNE_2F, 7
	warp_event 37, 15, YELLOW_SS_ANNE_B1F, 6
	warp_event  3, 16, YELLOW_SS_ANNE_KITCHEN, 1

	def_coord_events

	def_bg_events

	def_object_events
	object_event 12, 6, SPRITE_WAITRESS, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 2, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_SSANNE1F_WAITER
	object_event 27, 5, SPRITE_SAILOR, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_SSANNE1F_SAILOR

.Text:
	text "TODO"
	done
