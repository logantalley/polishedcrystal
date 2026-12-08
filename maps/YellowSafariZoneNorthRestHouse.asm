YellowSafariZoneNorthRestHouse_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  2,  7, YELLOW_SAFARI_ZONE_NORTH, 9
	warp_event  3,  7, YELLOW_SAFARI_ZONE_NORTH, 9

	def_coord_events

	def_bg_events

	def_object_events
	object_event 6, 3, SPRITE_SCIENTIST, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 2, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_SAFARIZONENORTHRESTHOUSE_SCIENTIST
	object_event 3, 4, SPRITE_SAFARI_OFFICER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_SAFARIZONENORTHRESTHOUSE_SAFARI_ZONE_WORKER
	object_event 1, 5, SPRITE_GENTLEMAN, SPRITEMOVEDATA_WALK_UP_DOWN, 2, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_SAFARIZONENORTHRESTHOUSE_GENTLEMAN

.Text:
	text "TODO"
	done
