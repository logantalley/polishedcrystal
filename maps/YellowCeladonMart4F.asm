YellowCeladonMart4F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event 12,  1, YELLOW_CELADON_MART_3F, 1
	warp_event 16,  1, YELLOW_CELADON_MART_5F, 2
	warp_event  1,  1, YELLOW_CELADON_MART_ELEVATOR, 1

	def_coord_events

	def_bg_events
	bg_event 14,  1, BGEVENT_JUMPTEXT, .Text ; TEXT_CELADONMART4F_CURRENT_FLOOR_SIGN

	def_object_events
	object_event 5, 7, SPRITE_CLERK, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_CELADONMART4F_CLERK
	object_event 15, 5, SPRITE_SUPER_NERD, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 2, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_CELADONMART4F_SUPER_NERD
	object_event 5, 2, SPRITE_YOUNGSTER, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 2, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_CELADONMART4F_YOUNGSTER

.Text:
	text "TODO"
	done
