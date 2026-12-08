YellowRoute11Gate2F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  7,  7, YELLOW_ROUTE_11_GATE_1F, 5

	def_coord_events

	def_bg_events
	bg_event  1,  2, BGEVENT_JUMPTEXT, .Text ; TEXT_ROUTE11GATE2F_LEFT_BINOCULARS
	bg_event  6,  2, BGEVENT_JUMPTEXT, .Text ; TEXT_ROUTE11GATE2F_RIGHT_BINOCULARS

	def_object_events
	object_event 4, 2, SPRITE_YOUNGSTER, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 2, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_ROUTE11GATE2F_YOUNGSTER
	object_event 2, 6, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_ROUTE11GATE2F_OAKS_AIDE

.Text:
	text "TODO"
	done
