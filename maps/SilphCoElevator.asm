; yellow-import: generated sha1 89dddfa6c3378f8a9ed7c448b08aee4bceee44c6 (edit freely; any edit keeps --apply from overwriting it)
; TODO(yellow): scripted — 2 item(s); see utils/yellow/README.md
SilphCoElevator_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  1,  3, SILPH_CO_ELEVATOR, 1
	warp_event  2,  3, SILPH_CO_ELEVATOR, 2

	def_coord_events

	def_bg_events
	bg_event  3,  0, BGEVENT_READ, SilphCoElevatorElevatorScript

	def_object_events

; yellow: SilphCoElevator_Script also calls: SilphCoElevatorStoreWarpEntriesScript, SilphCoElevatorShakeScript

SilphCoElevatorElevatorScript:
; TODO(yellow): scripted in Yellow (SilphCoElevatorElevatorText): call SilphCoElevatorCopyWarpMapsScript; predef DisplayElevatorFloorMenu
	end
