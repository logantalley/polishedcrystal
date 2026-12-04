; yellow-import: generated sha1 da88711cdae19f3907f213282df709c047f51807 (edit freely; any edit keeps --apply from overwriting it)
; TODO(yellow): scripted — 3 item(s); see utils/yellow/README.md
GameCornerPrizeRoom_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  4,  7, CELADON_CITY, 10
	warp_event  5,  7, CELADON_CITY, 10

	def_coord_events

	def_bg_events
	bg_event  2,  2, BGEVENT_READ, GameCornerPRizeRoomPrizeVendorScript
	bg_event  4,  2, BGEVENT_READ, GameCornerPRizeRoomPrizeVendorScript
	bg_event  6,  2, BGEVENT_READ, GameCornerPRizeRoomPrizeVendorScript

	def_object_events
	object_event  1,  4, SPRITE_POKEFAN_M, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, GameCornerPrizeRoomBaldingGuyText, -1
	object_event  7,  3, SPRITE_GENTLEMAN, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 1, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, GameCornerPrizeRoomGamblerText, -1

	object_const_def
	const GAMECORNERPRIZEROOM_BALDING_GUY
	const GAMECORNERPRIZEROOM_GAMBLER

GameCornerPRizeRoomPrizeVendorScript:
; TODO(yellow): scripted in Yellow (GameCornerPRizeRoomPrizeVendorText): script_prize_vendor
	end

GameCornerPrizeRoomBaldingGuyText:
	text "I sure do fancy"
	line "that Porygon!"

	para "But, it's hard to"
	line "win at slots!"
	done

GameCornerPrizeRoomGamblerText:
	text "I had a major"
	line "haul today!"
	done
