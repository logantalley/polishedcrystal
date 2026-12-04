; yellow-import: generated sha1 aa96ebdc6290fea1eb7991a76257dfd972729aa4 (edit freely; any edit keeps --apply from overwriting it)
; TODO(yellow): scripted — 3 item(s); see utils/yellow/README.md
WardensHouse_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  4,  7, FUCHSIA_CITY, 4
	warp_event  5,  7, FUCHSIA_CITY, 4

	def_coord_events

	def_bg_events
	bg_event  4,  3, BGEVENT_READ, WardensHouseDisplayScript
	bg_event  5,  3, BGEVENT_READ, WardensHouseDisplayScript

	def_object_events
	object_event  2,  3, SPRITE_GRAMPS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, WardensHouseWardenGibberish1Text, -1
	itemball_event  8,  3, RARE_CANDY, 1, EVENT_WARDENS_HOUSE_RARE_CANDY
	strengthboulder_event  8,  4

	object_const_def
	const WARDENSHOUSE_WARDEN
	const WARDENSHOUSE_RARE_CANDY
	const WARDENSHOUSE_BOULDER

WardensHouseDisplayScript:
; TODO(yellow): scripted in Yellow (WardensHouseDisplayText): text .MerchandiseText; text .PhotosAndFossilsText; text _WardensHouseDisplayPhotosAndFossilsText; text _WardensHouseDisplayMerchandiseText
	jumptext WardensHouseDisplayPhotosAndFossilsText

WardensHouseWardenGibberish1Text:
	text "Warden: Hif fuff"
	line "hefifoo!"

	para "Ha lof ha feef ee"
	line "hafahi ho. Heff"
	cont "hee fwee!"
	done

WardensHouseDisplayPhotosAndFossilsText:
	text "#mon photos"
	line "and fossils."
	done

WardensHouseWardenGibberish2Text:
	text "Ah howhee ho hoo!"
	line "Eef ee hafahi ho!"
	done

WardensHouseWardenGibberish3Text:
	text "Ha? He ohay heh"
	line "ha hoo ee haheh!"
	done

WardensHouseWardenGaveTheGoldTeethText:
	text "<PLAYER> gave the"
	line "Gold Teeth to the"
	cont "Warden!@"
	text_end

WardensHouseWardenTeethPoppedInHisTeethText:
	text ""

	para "The Warden popped"
	line "in his teeth!"
	prompt

WardensHouseWardenThanksText:
	text "Warden: Thanks,"
	line "kid! No one could"
	cont "understand a word"
	cont "that I said."

	para "I couldn't work"
	line "that way."
	cont "Let me give you"
	cont "something for"
	cont "your trouble."
	prompt

WardensHouseWardenReceivedHM04Text:
	; TODO(yellow): text_ram wStringBuffer -> wStringBuffer1 (verify)
	text "<PLAYER> received"
	line "@"
	text_ram wStringBuffer1
	text "!@"
	text_end

WardensHouseWardenHM04ExplanationText:
	text "Warden: HM04"
	line "teaches Strength!"

	para "It lets #mon"
	line "move boulders"
	cont "when you're out-"
	cont "side of battle."

	para "Oh yes, did you"
	line "find Secret House"
	cont "in Safari Zone?"

	para "If you do, you"
	line "win an HM!"

	para "I hear it's the"
	line "rare Surf HM."
	done

WardensHouseWardenHM04NoRoomText:
	text "Your pack is"
	line "stuffed full!"
	done

WardensHouseDisplayMerchandiseText:
	text "Old #mon"
	line "merchandise."
	done
