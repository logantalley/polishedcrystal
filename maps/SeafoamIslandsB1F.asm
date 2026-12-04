; yellow-import: generated sha1 905edba7d5193d79f3da9aa3920c6c06353f7a31 (edit freely; any edit keeps --apply from overwriting it)
; TODO(yellow): scripted — 1 item(s); see utils/yellow/README.md
SeafoamIslandsB1F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  4,  2, SEAFOAM_ISLANDS_B2F, 1
	warp_event  7,  5, SEAFOAM_ISLANDS_1F, 5
	warp_event 13,  7, SEAFOAM_ISLANDS_B2F, 3
	warp_event 19, 15, SEAFOAM_ISLANDS_B2F, 4
	warp_event 23, 15, SEAFOAM_ISLANDS_1F, 7
	warp_event 25, 11, SEAFOAM_ISLANDS_B2F, 6
	warp_event 25,  3, SEAFOAM_ISLANDS_1F, 6

	def_coord_events

	def_bg_events

	def_object_events
	strengthboulder_event 17,  6, EVENT_TOGGLE_SEAFOAM_ISLANDS_B1F_BOULDER_1
	strengthboulder_event 22,  6, EVENT_TOGGLE_SEAFOAM_ISLANDS_B1F_BOULDER_2

	object_const_def
	const SEAFOAMISLANDSB1F_BOULDER1
	const SEAFOAMISLANDSB1F_BOULDER2

; yellow: SeafoamIslandsB1F_Script also calls: CheckBoulderCoords
