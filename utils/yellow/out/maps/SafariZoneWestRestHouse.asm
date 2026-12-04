; yellow-import: generated sha1 f0cc28b134929021e3e5d9553c0598e852901d7e (edit freely; any edit keeps --apply from overwriting it)
SafariZoneWestRestHouse_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  2,  7, SAFARI_ZONE_WEST, 8
	warp_event  3,  7, SAFARI_ZONE_WEST, 8

	def_coord_events

	def_bg_events

	def_object_events
	object_event  4,  4, SPRITE_SCIENTIST, SPRITEMOVEDATA_WANDER, 1, 1, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, SafariZoneWestRestHouseScientistText, -1
	object_event  0,  2, SPRITE_ACE_TRAINER_M, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, SafariZoneWestRestHouseCooltrainerMText, -1
	object_event  6,  2, SPRITE_TEACHER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, SafariZoneWestRestHouseSilphWorkerFText, -1

	object_const_def
	const SAFARIZONEWESTRESTHOUSE_SCIENTIST
	const SAFARIZONEWESTRESTHOUSE_COOLTRAINER_M
	const SAFARIZONEWESTRESTHOUSE_SILPH_WORKER_F

SafariZoneWestRestHouseScientistText:
	text "Tossing ROCKs at"
	line "#mon might"
	cont "make them run,"
	cont "but they'll be"
	cont "easier to catch."
	done

SafariZoneWestRestHouseCooltrainerMText:
	text "Using Bait will"
	line "make #mon"
	cont "easier to catch."
	done

SafariZoneWestRestHouseSilphWorkerFText:
	text "I hiked a lot, but"
	line "I didn't see any"
	cont "#mon I wanted."
	done
