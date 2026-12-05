; yellow-import: generated sha1 0c279838f1f08477b6171e7ffb064f12d57560eb (edit freely; any edit keeps --apply from overwriting it)
SafariZoneNorth_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  2, 35, SAFARI_ZONE_WEST, 1
	warp_event  3, 35, SAFARI_ZONE_WEST, 2
	warp_event  8, 35, SAFARI_ZONE_WEST, 3
	warp_event  9, 35, SAFARI_ZONE_WEST, 4
	warp_event 20, 35, SAFARI_ZONE_CENTER, 5
	warp_event 21, 35, SAFARI_ZONE_CENTER, 6
	warp_event 39, 30, SAFARI_ZONE_EAST, 1
	warp_event 39, 31, SAFARI_ZONE_EAST, 2
	warp_event 35,  3, SAFARI_ZONE_NORTH_REST_HOUSE, 1

	def_coord_events

	def_bg_events
	bg_event 36,  4, BGEVENT_JUMPTEXT, SafariZoneNorthRestHouseSignText
	bg_event  4, 25, BGEVENT_JUMPTEXT, SafariZoneNorthTrainerTips1Text
	bg_event 13, 31, BGEVENT_JUMPTEXT, SafariZoneNorthSignText
	bg_event 19, 33, BGEVENT_JUMPTEXT, SafariZoneNorthTrainerTips2Text
	bg_event 26, 28, BGEVENT_JUMPTEXT, SafariZoneNorthTrainerTips3Text

	def_object_events
	itemball_event 25,  1, PROTEIN, 1, EVENT_SAFARI_ZONE_NORTH_PROTEIN
	tmhmball_event 19,  7, TM_STONE_EDGE, EVENT_SAFARI_ZONE_NORTH_TM_STONE_EDGE

	object_const_def
	const SAFARIZONENORTH_PROTEIN
	const SAFARIZONENORTH_TM_SKULL_BASH

SafariZoneNorthRestHouseSignText:
	text "Rest House"
	done

SafariZoneNorthTrainerTips1Text:
	text "Trainer Tips"

	para "The Secret House"
	line "is still ahead!"
	done

SafariZoneNorthSignText:
	text "Area 2"
	done

SafariZoneNorthTrainerTips2Text:
	text "Trainer Tips"

	para "#mon hide in"
	line "tall grass!"

	para "Zigzag through"
	line "grassy areas to"
	cont "flush them out."
	done

SafariZoneNorthTrainerTips3Text:
	text "Trainer Tips"

	para "Win a free HM for"
	line "finding the"
	cont "Secret House!"
	done
