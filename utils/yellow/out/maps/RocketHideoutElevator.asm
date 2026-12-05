; yellow-import: generated sha1 7b7087dafe5680dcf67b57a15e6aa3316b5b4628 (edit freely; any edit keeps --apply from overwriting it)
; TODO(yellow): scripted — 2 item(s); see utils/yellow/README.md
RocketHideoutElevator_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  2,  1, ROCKET_HIDEOUT_B1F, 3
	warp_event  3,  1, ROCKET_HIDEOUT_B1F, 5

	def_coord_events

	def_bg_events
	bg_event  1,  1, BGEVENT_READ, RocketHideoutElevatorScript

	def_object_events

; yellow: RocketHideoutElevator_Script also calls: RocketHideoutElevatorStoreWarpEntriesScript, RocketHideoutElevatorShakeScript

RocketHideoutElevatorScript:
; TODO(yellow): scripted in Yellow (RocketHideoutElevatorText): checks bag for ?; call RocketHideoutElevatorScript; predef DisplayElevatorFloorMenu; text .AppearsToNeedKeyText; text _RocketHideoutElevatorAppearsToNeedKeyText
	jumptext RocketHideoutElevatorAppearsToNeedKeyText

RocketHideoutElevatorAppearsToNeedKeyText:
	text "It appears to"
	line "need a key.@"
	text_end
