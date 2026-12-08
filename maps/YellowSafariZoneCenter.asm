YellowSafariZoneCenter_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event 14, 25, YELLOW_SAFARI_ZONE_GATE, 3
	warp_event 15, 25, YELLOW_SAFARI_ZONE_GATE, 4
	warp_event  0, 10, YELLOW_SAFARI_ZONE_WEST, 5
	warp_event  0, 11, YELLOW_SAFARI_ZONE_WEST, 6
	warp_event 14,  0, YELLOW_SAFARI_ZONE_NORTH, 5
	warp_event 15,  0, YELLOW_SAFARI_ZONE_NORTH, 6
	warp_event 29, 10, YELLOW_SAFARI_ZONE_EAST, 3
	warp_event 29, 11, YELLOW_SAFARI_ZONE_EAST, 4
	warp_event 17, 19, YELLOW_SAFARI_ZONE_CENTER_REST_HOUSE, 1

	def_coord_events

	def_bg_events
	bg_event 18, 20, BGEVENT_JUMPTEXT, .Text ; TEXT_SAFARIZONECENTER_REST_HOUSE_SIGN
	bg_event 14, 22, BGEVENT_JUMPTEXT, .Text ; TEXT_SAFARIZONECENTER_TRAINER_TIPS_SIGN

	def_object_events
	object_event 14, 10, SPRITE_BALL_CUT_TREE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_SAFARIZONECENTER_NUGGET, NUGGET

.Text:
	text "TODO"
	done
