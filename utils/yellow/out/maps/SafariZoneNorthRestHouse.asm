; yellow-import: generated sha1 b38139e9740125459a4ec003f0041e80a68681fc (edit freely; any edit keeps --apply from overwriting it)
SafariZoneNorthRestHouse_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  2,  7, SAFARI_ZONE_NORTH, 9
	warp_event  3,  7, SAFARI_ZONE_NORTH, 9

	def_coord_events

	def_bg_events

	def_object_events
	object_event  6,  3, SPRITE_SCIENTIST, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 1, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, SafariZoneNorthRestHouseScientistText, -1
	object_event  3,  4, SPRITE_SAFARI_OFFICER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, SafariZoneNorthRestHouseSafariZoneWorkerText, -1
	object_event  1,  5, SPRITE_GENTLEMAN, SPRITEMOVEDATA_WALK_UP_DOWN, 1, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, SafariZoneNorthRestHouseGentlemanText, -1

	object_const_def
	const SAFARIZONENORTHRESTHOUSE_SCIENTIST
	const SAFARIZONENORTHRESTHOUSE_SAFARI_ZONE_WORKER
	const SAFARIZONENORTHRESTHOUSE_GENTLEMAN

SafariZoneNorthRestHouseScientistText:
	text "You can keep any"
	line "item you find on"
	cont "the ground here."

	para "But, you'll run"
	line "out of time if"
	cont "you try for all"
	cont "of them at once!"
	done

SafariZoneNorthRestHouseSafariZoneWorkerText:
	text "Go to the deepest"
	line "part of the"
	cont "Safari Zone. You"
	cont "will win a prize!"
	done

SafariZoneNorthRestHouseGentlemanText:
	text "My Eevee evolved"
	line "into Flareon!"

	para "But, a friend's"
	line "Eevee turned into"
	cont "a Vaporeon!"
	cont "I wonder why?"
	done
