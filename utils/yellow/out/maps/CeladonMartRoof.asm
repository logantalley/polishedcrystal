; yellow-import: generated sha1 f415961719dfa05acb5d1a8b4450536a77ce42c5 (edit freely; any edit keeps --apply from overwriting it)
; TODO(yellow): scripted — 1 item(s); see utils/yellow/README.md
CeladonMartRoof_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event 15,  2, CELADON_MART_5F, 1

	def_coord_events

	def_bg_events
	bg_event 10,  1, BGEVENT_JUMPSTD, vendingmachine
	bg_event 11,  1, BGEVENT_JUMPSTD, vendingmachine
	bg_event 12,  2, BGEVENT_JUMPSTD, vendingmachine
	bg_event 13,  2, BGEVENT_JUMPTEXT, CeladonMartRoofCurrentFloorSignText

	def_object_events
	object_event 10,  4, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, CeladonMartRoofSuperNerdText, -1
	object_event  5,  5, SPRITE_TWIN, SPRITEMOVEDATA_WANDER, 1, 1, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, CeladonMartRoofLittleGirlImThirstyText, -1

	object_const_def
	const CELADONMARTROOF_SUPER_NERD
	const CELADONMARTROOF_LITTLE_GIRL

CeladonMartRoofSuperNerdText:
	text "My sister is a"
	line "trainer, believe"
	cont "it or not."

	para "But, she's so"
	line "immature, she"
	cont "drives me nuts!"
	done

CeladonMartRoofLittleGirlImThirstyText:
	text "I'm thirsty!"
	line "I want something"
	cont "to drink!"
	done

CeladonMartRoofCurrentFloorSignText:
	text "Rooftop Square:"
	line "Vending Machines"
	done

CeladonMartRoofLittleGirlGiveHerWhichDrinkText:
	text "Give her which"
	line "drink?"
	done

CeladonMartRoofLittleGirlYayFreshWaterText:
	text "Yay!"

	para "Fresh Water!"

	para "Thank you!"

	para "You can have this"
	line "from me!@"
	text_end

CeladonMartRoofLittleGirlReceivedTM13Text:
	; TODO(yellow): text_ram wStringBuffer -> wStringBuffer1 (verify)
	text "<PLAYER> received"
	line "@"
	text_ram wStringBuffer1
	text "!@"
	text_end

CeladonMartRoofLittleGirlTM13ExplanationText:
	; TODO(yellow): text_ram wStringBuffer -> wStringBuffer1 (verify)
	text ""

	para "@"
	text_ram wStringBuffer1
	text " contains"
	line "Ice Beam!"

	para "It can freeze the"
	line "target sometimes!@"
	text_end

CeladonMartRoofLittleGirlYaySodaPopText:
	text "Yay!"

	para "Soda Pop!"

	para "Thank you!"

	para "You can have this"
	line "from me!@"
	text_end

CeladonMartRoofLittleGirlReceivedTM48Text:
	; TODO(yellow): text_ram wStringBuffer -> wStringBuffer1 (verify)
	text "<PLAYER> received"
	line "@"
	text_ram wStringBuffer1
	text "!@"
	text_end

CeladonMartRoofLittleGirlTM48ExplanationText:
	; TODO(yellow): text_ram wStringBuffer -> wStringBuffer1 (verify)
	text ""

	para "@"
	text_ram wStringBuffer1
	text " contains"
	line "Rock Slide!@"
	text_end

CeladonMartRoofLittleGirlYayLemonadeText:
	text "Yay!"

	para "Lemonade!"

	para "Thank you!"

	para "You can have this"
	line "from me!@"
	text_end

CeladonMartRoofLittleGirlReceivedTM49Text:
	text "<PLAYER> received"
	line "TM49!@"
	text_end

CeladonMartRoofLittleGirlTM49ExplanationText:
	text ""

	para "TM49 contains"
	line "Tri Attack!@"
	text_end

CeladonMartRoofLittleGirlNoRoomText:
	text "You don't have"
	line "space for this!@"
	text_end

CeladonMartRoofLittleGirlImNotThirstyText:
	text "No thank you!"
	line "I'm not thirsty"
	cont "after all!@"
	text_end

CeladonMartRoofLittleGirlGiveHerADrinkText:
	text "I'm thirsty!"
	line "I want something"
	cont "to drink!"

	para "Give her a drink?"
	done
