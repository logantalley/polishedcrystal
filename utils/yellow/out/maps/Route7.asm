; yellow-import: generated sha1 4194d5fcbbe433d08a54ff850986b898790fd0e1 (edit freely; any edit keeps --apply from overwriting it)
; TODO(yellow): scripted — 1 item(s); see utils/yellow/README.md
Route7_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event 18,  9, ROUTE_7_GATE, 3
	warp_event 18, 10, ROUTE_7_GATE, 3
	warp_event 11,  9, ROUTE_7_GATE, 1
	warp_event 11, 10, ROUTE_7_GATE, 1
	warp_event  5, 13, UNDERGROUND_PATH_ROUTE_7, 1

	def_coord_events

	def_bg_events
	bg_event  3, 13, BGEVENT_JUMPTEXT, Route7UndergroundPathSignText

	def_object_events

Route7UndergroundPathSignText:
	text "Underground Path"
	line "Celadon City -"
	cont "Lavender Town"
	done
