YellowWardensHouse_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  4,  7, YELLOW_FUCHSIA_CITY, 4
	warp_event  5,  7, YELLOW_FUCHSIA_CITY, 4

	def_coord_events

	def_bg_events
	bg_event  4,  3, BGEVENT_JUMPTEXT, .Text ; TEXT_WARDENSHOUSE_DISPLAY_LEFT
	bg_event  5,  3, BGEVENT_JUMPTEXT, .Text ; TEXT_WARDENSHOUSE_DISPLAY_RIGHT

	def_object_events
	object_event 2, 3, SPRITE_ELDER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_WARDENSHOUSE_WARDEN
	object_event 8, 3, SPRITE_BALL_CUT_TREE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_WARDENSHOUSE_RARE_CANDY, RARE_CANDY
	strengthboulder_event 8, 4 ; TEXT_WARDENSHOUSE_BOULDER

.Text:
	text "TODO"
	done
