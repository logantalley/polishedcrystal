; yellow-import: generated sha1 fe476490decd2d22a9daf5dd21b967bab42e3989 (edit freely; any edit keeps --apply from overwriting it)
SafariZoneWest_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event 20,  0, SAFARI_ZONE_NORTH, 1
	warp_event 21,  0, SAFARI_ZONE_NORTH, 2
	warp_event 26,  0, SAFARI_ZONE_NORTH, 3
	warp_event 27,  0, SAFARI_ZONE_NORTH, 4
	warp_event 29, 22, SAFARI_ZONE_CENTER, 3
	warp_event 29, 23, SAFARI_ZONE_CENTER, 4
	warp_event  3,  3, SAFARI_ZONE_SECRET_HOUSE, 1
	warp_event 11, 11, SAFARI_ZONE_WEST_REST_HOUSE, 1

	def_coord_events

	def_bg_events
	bg_event 12, 12, BGEVENT_JUMPTEXT, SafariZoneWestRestHouseSignText
	bg_event 17,  3, BGEVENT_JUMPTEXT, SafariZoneWestFindWardensTeethSignText
	bg_event 26,  4, BGEVENT_JUMPTEXT, SafariZoneWestTrainerTipsText
	bg_event 24, 22, BGEVENT_JUMPTEXT, SafariZoneWestSignText
	bg_event  6,  5, BGEVENT_ITEM + REVIVE, EVENT_SAFARI_ZONE_WEST_HIDDEN_REVIVE

	def_object_events
	itemball_event  8, 20, MAX_POTION, 1, EVENT_SAFARI_ZONE_WEST_MAX_POTION
	tmhmball_event  9,  7, TM_DOUBLE_TEAM, EVENT_SAFARI_ZONE_WEST_TM_DOUBLE_TEAM
	itemball_event 18, 18, MAX_REVIVE, 1, EVENT_SAFARI_ZONE_WEST_MAX_REVIVE
	keyitemball_event 19,  7, GOLD_TEETH, EVENT_SAFARI_ZONE_WEST_GOLD_TEETH

	object_const_def
	const SAFARIZONEWEST_MAX_POTION
	const SAFARIZONEWEST_TM_DOUBLE_TEAM
	const SAFARIZONEWEST_MAX_REVIVE
	const SAFARIZONEWEST_GOLD_TEETH

SafariZoneWestRestHouseSignText:
	text "Rest House"
	done

SafariZoneWestFindWardensTeethSignText:
	text "Request Notice"

	para "Please find the"
	line "Safari Warden's"
	cont "lost Gold Teeth."
	cont "They're around"
	cont "here somewhere."

	para "Reward offered!"
	line "Contact: Warden"
	done

SafariZoneWestTrainerTipsText:
	text "Trainer Tips"

	para "Zone Exploration"
	line "Campaign!"

	para "The Search for"
	line "the Secret House!"
	done

SafariZoneWestSignText:
	text "Area 3"
	line "East: Center Area"
	done
