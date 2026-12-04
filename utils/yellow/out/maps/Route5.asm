; yellow-import: generated sha1 f029f34a0893669c5a46ca0259717ea210c5e035 (edit freely; any edit keeps --apply from overwriting it)
; TODO(yellow): scripted — 1 item(s); see utils/yellow/README.md
Route5_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event 10, 29, ROUTE_5_GATE, 3
	warp_event  9, 29, ROUTE_5_GATE, 3
	warp_event 10, 33, ROUTE_5_GATE, 1
	warp_event 17, 27, UNDERGROUND_PATH_ROUTE_5, 1
	warp_event 10, 21, DAYCARE, 1

	def_coord_events

	def_bg_events
	bg_event 17, 29, BGEVENT_JUMPTEXT, Route5UndergroundPathSignText

	def_object_events

Route5UndergroundPathSignText:
	text "Underground Path"
	line "Cerulean City -"
	cont "Vermilion City"
	done
