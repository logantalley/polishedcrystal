; yellow-import: generated sha1 822ce95264dc8e428e01b511109fd9ef87823b5c (edit freely; any edit keeps --apply from overwriting it)
SafariZoneCenter_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event 14, 25, SAFARI_ZONE_GATE, 3
	warp_event 15, 25, SAFARI_ZONE_GATE, 4
	warp_event  0, 10, SAFARI_ZONE_WEST, 5
	warp_event  0, 11, SAFARI_ZONE_WEST, 6
	warp_event 14,  0, SAFARI_ZONE_NORTH, 5
	warp_event 15,  0, SAFARI_ZONE_NORTH, 6
	warp_event 29, 10, SAFARI_ZONE_EAST, 3
	warp_event 29, 11, SAFARI_ZONE_EAST, 4
	warp_event 17, 19, SAFARI_ZONE_CENTER_REST_HOUSE, 1

	def_coord_events

	def_bg_events
	bg_event 18, 20, BGEVENT_JUMPTEXT, SafariZoneCenterRestHouseSignText
	bg_event 14, 22, BGEVENT_JUMPTEXT, SafariZoneCenterTrainerTipsSignText

	def_object_events
	itemball_event 14, 10, NUGGET, 1, EVENT_SAFARI_ZONE_CENTER_NUGGET

	object_const_def
	const SAFARIZONECENTER_NUGGET

SafariZoneCenterRestHouseSignText:
	text "Rest House"
	done

SafariZoneCenterTrainerTipsSignText:
	text "Trainer Tips"

	para "Press the Start"
	line "Button to check"
	cont "remaining time!"
	done
