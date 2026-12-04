; yellow-import: generated sha1 001e86d076b1f80617404ec98648ab5be219e9ca (edit freely; any edit keeps --apply from overwriting it)
; TODO(yellow): scripted — 1 item(s); see utils/yellow/README.md
CeladonDiner_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  3,  7, CELADON_CITY, 11
	warp_event  4,  7, CELADON_CITY, 11

	def_coord_events

	def_bg_events

	def_object_events
	object_event  8,  5, SPRITE_BAKER, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 1, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, CeladonDinerCookText, -1
	object_event  7,  2, SPRITE_MATRON, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, CeladonDinerMiddleAgedWomanText, -1
	object_event  1,  4, SPRITE_POKEFAN_M, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, CeladonDinerMiddleAgedManText, -1
	object_event  5,  3, SPRITE_FISHER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, CeladonDinerFisherText, -1
	object_event  0,  1, SPRITE_GYM_GUY, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, CeladonDinerGymGuideImFlatOutBustedText, -1

	object_const_def
	const CELADONDINER_COOK
	const CELADONDINER_MIDDLE_AGED_WOMAN
	const CELADONDINER_MIDDLE_AGED_MAN
	const CELADONDINER_FISHER
	const CELADONDINER_GYM_GUIDE

CeladonDinerCookText:
	text "Hi!"

	para "We're taking a"
	line "break now."
	done

CeladonDinerMiddleAgedWomanText:
	text "My #mon are"
	line "weak, so I often"
	cont "have to go to the"
	cont "Drug Store."
	done

CeladonDinerMiddleAgedManText:
	text "Psst! There's a"
	line "basement under"
	cont "the Game Corner."
	done

CeladonDinerFisherText:
	text "Munch..."

	para "The man at that"
	line "table lost it all"
	cont "at the slots."
	done

CeladonDinerGymGuideImFlatOutBustedText:
	text "Go ahead! Laugh!"

	para "I'm flat out"
	line "busted!"

	para "No more slots for"
	line "me! I'm going"
	cont "straight!"

	para "Here! I won't be"
	line "needing this any-"
	cont "more!"
	prompt

CeladonDinerGymGuideReceivedCoinCaseText:
	; TODO(yellow): text_ram wStringBuffer -> wStringBuffer1 (verify)
	text "<PLAYER> received"
	line "a @"
	text_ram wStringBuffer1
	text "!@"
	text_end

CeladonDinerGymGuideCoinCaseNoRoomText:
	text "Make room for"
	line "this!"
	done

CeladonDinerGymGuideWinItBackText:
	text "I always thought"
	line "I was going to"
	cont "win it back..."
	done
