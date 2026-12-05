; yellow-import: generated sha1 fb444aa58d590ab7089f15a66e6f2557e9e66334 (edit freely; any edit keeps --apply from overwriting it)
SafariZoneEast_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  0,  4, SAFARI_ZONE_NORTH, 7
	warp_event  0,  5, SAFARI_ZONE_NORTH, 8
	warp_event  0, 22, SAFARI_ZONE_CENTER, 7
	warp_event  0, 23, SAFARI_ZONE_CENTER, 7
	warp_event 25,  9, SAFARI_ZONE_EAST_REST_HOUSE, 1

	def_coord_events

	def_bg_events
	bg_event 26, 10, BGEVENT_JUMPTEXT, SafariZoneEastRestHouseSignText
	bg_event  6,  4, BGEVENT_JUMPTEXT, SafariZoneEastTrainerTipsText
	bg_event  5, 23, BGEVENT_JUMPTEXT, SafariZoneEastSignText

	def_object_events
	itemball_event 21, 10, FULL_RESTORE, 1, EVENT_SAFARI_ZONE_EAST_FULL_RESTORE
	itemball_event  3,  7, MAX_POTION, 1, EVENT_SAFARI_ZONE_EAST_MAX_POTION
	itemball_event 20, 13, CARBOS, 1, EVENT_SAFARI_ZONE_EAST_CARBOS
	tmhmball_event 15, 12, TM_ENERGY_BALL, EVENT_SAFARI_ZONE_EAST_TM_ENERGY_BALL

	object_const_def
	const SAFARIZONEEAST_FULL_RESTORE
	const SAFARIZONEEAST_MAX_RESTORE
	const SAFARIZONEEAST_CARBOS
	const SAFARIZONEEAST_TM_EGG_BOMB

SafariZoneEastRestHouseSignText:
	text "Rest House"
	done

SafariZoneEastTrainerTipsText:
	text "Trainer Tips"

	para "The remaining time"
	line "declines only"
	cont "while you walk!"
	done

SafariZoneEastSignText:
	text "Center Area"
	line "North: Area 2"
	done
