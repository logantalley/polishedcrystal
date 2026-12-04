; yellow-import: generated sha1 e0c6f9e53d240226310fd6087e79b4417d77952b (edit freely; any edit keeps --apply from overwriting it)
SafariZoneEastRestHouse_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  2,  7, SAFARI_ZONE_EAST, 5
	warp_event  3,  7, SAFARI_ZONE_EAST, 5

	def_coord_events

	def_bg_events

	def_object_events
	object_event  1,  3, SPRITE_SCIENTIST, SPRITEMOVEDATA_WALK_UP_DOWN, 1, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, SafariZoneEastRestHouseScientistText, -1
	object_event  4,  2, SPRITE_ROCKER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, SafariZoneEastRestHouseRockerText, -1
	object_event  5,  2, SPRITE_SILPH_EMPLOYEE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, SafariZoneEastRestHouseSilphWorkerMText, -1

	object_const_def
	const SAFARIZONEEASTRESTHOUSE_SCIENTIST
	const SAFARIZONEEASTRESTHOUSE_ROCKER
	const SAFARIZONEEASTRESTHOUSE_SILPH_WORKER_M

SafariZoneEastRestHouseScientistText:
	text "How many did you"
	line "catch? I'm bushed"
	cont "from the work!"
	done

SafariZoneEastRestHouseRockerText:
	text "I caught a"
	line "Chansey!"

	para "That makes this"
	line "all worthwhile!"
	done

SafariZoneEastRestHouseSilphWorkerMText:
	text "Whew! I'm tired"
	line "from all the fun!"
	done
