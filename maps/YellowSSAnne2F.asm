YellowSSAnne2F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  9, 11, YELLOW_SS_ANNE_2F_ROOMS, 1
	warp_event 13, 11, YELLOW_SS_ANNE_2F_ROOMS, 3
	warp_event 17, 11, YELLOW_SS_ANNE_2F_ROOMS, 5
	warp_event 21, 11, YELLOW_SS_ANNE_2F_ROOMS, 7
	warp_event 25, 11, YELLOW_SS_ANNE_2F_ROOMS, 9
	warp_event 29, 11, YELLOW_SS_ANNE_2F_ROOMS, 11
	warp_event  2,  4, YELLOW_SS_ANNE_1F, 9
	warp_event  2, 12, YELLOW_SS_ANNE_3F, 2
	warp_event 36,  4, YELLOW_SS_ANNE_CAPTAINS_ROOM, 1

	def_coord_events

	def_bg_events

	def_object_events
	object_event 3, 7, SPRITE_WAITRESS, SPRITEMOVEDATA_WALK_UP_DOWN, 2, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_SSANNE2F_WAITER
	object_event 36, 4, SPRITE_BLUE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_SSANNE2F_RIVAL, OPP_RIVAL1, 1

.Text:
	text "TODO"
	done
