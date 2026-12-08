YellowFuchsiaMeetingRoom_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  4,  7, YELLOW_FUCHSIA_CITY, 7
	warp_event  5,  7, YELLOW_FUCHSIA_CITY, 7

	def_coord_events

	def_bg_events

	def_object_events
	object_event 4, 1, SPRITE_SAFARI_OFFICER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_FUCHSIAMEETINGROOM_SAFARI_ZONE_WORKER1
	object_event 0, 2, SPRITE_SAFARI_OFFICER, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_FUCHSIAMEETINGROOM_SAFARI_ZONE_WORKER2
	object_event 10, 1, SPRITE_SAFARI_OFFICER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_FUCHSIAMEETINGROOM_SAFARI_ZONE_WORKER3

.Text:
	text "TODO"
	done
