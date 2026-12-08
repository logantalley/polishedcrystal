YellowCeladonMart1F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  2,  7, YELLOW_CELADON_CITY, 1
	warp_event  3,  7, YELLOW_CELADON_CITY, 1
	warp_event 16,  7, YELLOW_CELADON_CITY, 2
	warp_event 17,  7, YELLOW_CELADON_CITY, 2
	warp_event 12,  1, YELLOW_CELADON_MART_2F, 1
	warp_event  1,  1, YELLOW_CELADON_MART_ELEVATOR, 1

	def_coord_events

	def_bg_events
	bg_event 11,  4, BGEVENT_JUMPTEXT, .Text ; TEXT_CELADONMART1F_DIRECTORY_SIGN
	bg_event 14,  1, BGEVENT_JUMPTEXT, .Text ; TEXT_CELADONMART1F_CURRENT_FLOOR_SIGN

	def_object_events
	object_event 8, 3, SPRITE_LINK_RECEPTIONIST, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_CELADONMART1F_RECEPTIONIST

.Text:
	text "TODO"
	done
