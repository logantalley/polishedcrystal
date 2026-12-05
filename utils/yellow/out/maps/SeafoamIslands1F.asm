; yellow-import: generated sha1 cef34e638c9d50946ec888f51b9c197d51ae9a4d (edit freely; any edit keeps --apply from overwriting it)
; TODO(yellow): scripted — 1 item(s); see utils/yellow/README.md
SeafoamIslands1F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  4, 17, ROUTE_20, 1
	warp_event  5, 17, ROUTE_20, 1
	warp_event 26, 17, ROUTE_20, 2
	warp_event 27, 17, ROUTE_20, 2
	warp_event  7,  5, SEAFOAM_ISLANDS_B1F, 2
	warp_event 25,  3, SEAFOAM_ISLANDS_B1F, 7
	warp_event 23, 15, SEAFOAM_ISLANDS_B1F, 5

	def_coord_events

	def_bg_events

	def_object_events
	strengthboulder_event 18, 10, EVENT_TOGGLE_SEAFOAM_ISLANDS_1F_BOULDER_1
	strengthboulder_event 26,  7, EVENT_TOGGLE_SEAFOAM_ISLANDS_1F_BOULDER_2

	object_const_def
	const SEAFOAMISLANDS1F_BOULDER1
	const SEAFOAMISLANDS1F_BOULDER2

; yellow: SeafoamIslands1F_Script also calls: CheckBoulderCoords
