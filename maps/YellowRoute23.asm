YellowRoute23_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  7, 139, YELLOW_ROUTE_22_GATE, 3
	warp_event  8, 139, YELLOW_ROUTE_22_GATE, 4
	warp_event  4, 31, YELLOW_VICTORY_ROAD_1F, 1
	warp_event 14, 31, YELLOW_VICTORY_ROAD_2F, 2

	def_coord_events

	def_bg_events
	bg_event  3, 33, BGEVENT_JUMPTEXT, .Text ; TEXT_ROUTE23_VICTORY_ROAD_GATE_SIGN

	def_object_events
	object_event 4, 35, SPRITE_OFFICER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_ROUTE23_GUARD1
	object_event 10, 56, SPRITE_OFFICER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_ROUTE23_GUARD2
	object_event 8, 85, SPRITE_SWIMMER_GUY, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_ROUTE23_SWIMMER1
	object_event 11, 96, SPRITE_SWIMMER_GUY, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_ROUTE23_SWIMMER2
	object_event 12, 105, SPRITE_OFFICER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_ROUTE23_GUARD3
	object_event 8, 119, SPRITE_OFFICER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_ROUTE23_GUARD4
	object_event 8, 136, SPRITE_OFFICER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_ROUTE23_GUARD5

.Text:
	text "TODO"
	done
