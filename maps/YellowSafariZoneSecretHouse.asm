YellowSafariZoneSecretHouse_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  2,  7, YELLOW_SAFARI_ZONE_WEST, 7
	warp_event  3,  7, YELLOW_SAFARI_ZONE_WEST, 7

	def_coord_events

	def_bg_events

	def_object_events
	object_event 3, 3, SPRITE_FISHING_GURU, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_SAFARIZONESECRETHOUSE_FISHING_GURU

.Text:
	text "TODO"
	done
