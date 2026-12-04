; yellow-import: generated sha1 9a921c0618603f5b8b2c6b6221274dd864fa89e9 (edit freely; any edit keeps --apply from overwriting it)
; TODO(yellow): scripted — 2 item(s); see utils/yellow/README.md
CeladonMartElevator_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  1,  3, CELADON_MART_1F, 6
	warp_event  2,  3, CELADON_MART_1F, 6

	def_coord_events

	def_bg_events
	bg_event  3,  0, BGEVENT_READ, CeladonMartElevatorScript

	def_object_events

; yellow: CeladonMartElevator_Script also calls: CeladonMartElevatorStoreWarpEntriesScript, CeladonMartElevatorShakeScript

CeladonMartElevatorScript:
; TODO(yellow): scripted in Yellow (CeladonMartElevatorText): call CeladonMartElevatorCopyWarpMapsScript; predef DisplayElevatorFloorMenu
	end
