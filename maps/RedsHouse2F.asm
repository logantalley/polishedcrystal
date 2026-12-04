; yellow-import: generated sha1 062715286194b0c71eb2ffefcc01af2bfca5f8c9 (edit freely; any edit keeps --apply from overwriting it)
; TODO(yellow): scripted — 2 item(s); see utils/yellow/README.md
RedsHouse2F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  7,  1, REDS_HOUSE_1F, 3
	warp_event  7,  2, MT_MOON_B2F, 4
	warp_event  7,  3, ROCKET_HIDEOUT_ELEVATOR, 1
	warp_event  7,  4, POKEMON_TOWER_7F, 1
	warp_event  7,  5, SILPH_CO_11F, 4

	def_coord_events

	def_bg_events
	bg_event  0,  1, BGEVENT_JUMPSTD, pcscript
	bg_event  3,  5, BGEVENT_READ, RedsHouse2FHiddenPrintRedSNESTextScript

	def_object_events

RedsHouse2FHiddenPrintRedSNESTextScript:
; TODO(yellow): hidden event PrintRedSNESText, ANY_FACING
	end
