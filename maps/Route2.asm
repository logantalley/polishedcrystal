; yellow-import: generated sha1 51fe988a6d2e5fe554eb4270947bc37d5b4f7e52 (edit freely; any edit keeps --apply from overwriting it)
; TODO(yellow): scripted — 1 item(s); see utils/yellow/README.md
Route2_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event 12,  9, DIGLETTS_CAVE_ROUTE_2, 1
	warp_event  3, 11, VIRIDIAN_FOREST_NORTH_GATE, 2
	warp_event 15, 19, ROUTE_2_TRADE_HOUSE, 1
	warp_event 16, 35, ROUTE_2_GATE, 2
	warp_event 15, 39, ROUTE_2_GATE, 3
	warp_event  3, 43, VIRIDIAN_FOREST_SOUTH_GATE, 3
	warp_event 17, 35, ROUTE_2_GATE, 2

	def_coord_events

	def_bg_events
	bg_event  5, 65, BGEVENT_JUMPTEXT, Route2SignText
	bg_event 11, 11, BGEVENT_JUMPTEXT, Route2DiglettsCaveSignText

	def_object_events
	itemball_event 13, 54, MOON_STONE, 1, EVENT_ROUTE_2_MOON_STONE
	itemball_event 13, 45, HP_UP, 1, EVENT_ROUTE_2_HP_UP

	object_const_def
	const ROUTE2_MOON_STONE
	const ROUTE2_HP_UP

Route2SignText:
	text "Route 2"
	line "Viridian City -"
	cont "Pewter City"
	done

Route2DiglettsCaveSignText:
	text "Diglett's Cave"
	done
