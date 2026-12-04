; yellow-import: generated sha1 d98cb245fad89b0e5317a84a26c8e2eeb82dfcf8 (edit freely; any edit keeps --apply from overwriting it)
SafariZoneCenterRestHouse_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  2,  7, SAFARI_ZONE_CENTER, 9
	warp_event  3,  7, SAFARI_ZONE_CENTER, 9

	def_coord_events

	def_bg_events

	def_object_events
	object_event  3,  2, SPRITE_LASS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, SafariZoneCenterRestHouseGirlText, -1
	object_event  1,  4, SPRITE_SCIENTIST, SPRITEMOVEDATA_WALK_UP_DOWN, 1, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, SafariZoneCenterRestHouseScientistText, -1

	object_const_def
	const SAFARIZONECENTERRESTHOUSE_GIRL
	const SAFARIZONECENTERRESTHOUSE_SCIENTIST

SafariZoneCenterRestHouseGirlText:
	text "Sara: Where did"
	line "my boy friend,"
	cont "Erik, go?"
	done

SafariZoneCenterRestHouseScientistText:
	text "I'm catching"
	line "#mon to take"
	cont "home as gifts!"
	done
