; yellow-import: generated sha1 6999963e420aadb401f86fc42152eb7755461fed (edit freely; any edit keeps --apply from overwriting it)
; TODO(yellow): scripted — 3 item(s); see utils/yellow/README.md
SeafoamIslandsB3F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  5, 12, SEAFOAM_ISLANDS_B2F, 2
	warp_event  8,  6, SEAFOAM_ISLANDS_B4F, 3
	warp_event 25,  4, SEAFOAM_ISLANDS_B4F, 4
	warp_event 25,  3, SEAFOAM_ISLANDS_B2F, 5
	warp_event 25, 14, SEAFOAM_ISLANDS_B2F, 7
	warp_event 20, 17, SEAFOAM_ISLANDS_B4F, 1
	warp_event 21, 17, SEAFOAM_ISLANDS_B4F, 2

	def_coord_events

	def_bg_events
	bg_event  9, 16, BGEVENT_ITEM + MAX_ELIXIR, EVENT_SEAFOAM_ISLANDS_B3F_HIDDEN_MAX_ELIXIR

	def_object_events
	strengthboulder_event  5, 14
	strengthboulder_event  3, 15, EVENT_TOGGLE_SEAFOAM_ISLANDS_B3F_BOULDER_1
	strengthboulder_event  8, 14, EVENT_TOGGLE_SEAFOAM_ISLANDS_B3F_BOULDER_2
	strengthboulder_event  9, 14
	strengthboulder_event 18,  6, EVENT_TOGGLE_SEAFOAM_ISLANDS_B3F_BOULDER_3
	strengthboulder_event 19,  6, EVENT_TOGGLE_SEAFOAM_ISLANDS_B3F_BOULDER_4

	object_const_def
	const SEAFOAMISLANDSB3F_BOULDER1
	const SEAFOAMISLANDSB3F_BOULDER2
	const SEAFOAMISLANDSB3F_BOULDER3
	const SEAFOAMISLANDSB3F_BOULDER4
	const SEAFOAMISLANDSB3F_BOULDER5
	const SEAFOAMISLANDSB3F_BOULDER6

; yellow: SeafoamIslandsB3F_Script also calls: CheckBoulderCoords
