; yellow-import: generated sha1 3a2ea76eee18771eed3732eac7528b06f7f75c0f (edit freely; any edit keeps --apply from overwriting it)
; TODO(yellow): scripted — 1 item(s); see utils/yellow/README.md
SeafoamIslandsB2F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  5,  3, SEAFOAM_ISLANDS_B1F, 1
	warp_event  5, 13, SEAFOAM_ISLANDS_B3F, 1
	warp_event 13,  7, SEAFOAM_ISLANDS_B1F, 3
	warp_event 19, 15, SEAFOAM_ISLANDS_B1F, 4
	warp_event 25,  3, SEAFOAM_ISLANDS_B3F, 4
	warp_event 25, 11, SEAFOAM_ISLANDS_B1F, 6
	warp_event 25, 14, SEAFOAM_ISLANDS_B3F, 5

	def_coord_events

	def_bg_events
	bg_event 15, 15, BGEVENT_ITEM + NUGGET, EVENT_SEAFOAM_ISLANDS_B2F_HIDDEN_NUGGET

	def_object_events
	strengthboulder_event 18,  6, EVENT_TOGGLE_SEAFOAM_ISLANDS_B2F_BOULDER_1
	strengthboulder_event 23,  6, EVENT_TOGGLE_SEAFOAM_ISLANDS_B2F_BOULDER_2

	object_const_def
	const SEAFOAMISLANDSB2F_BOULDER1
	const SEAFOAMISLANDSB2F_BOULDER2

; yellow: SeafoamIslandsB2F_Script also calls: CheckBoulderCoords
