; yellow-import: generated sha1 3d6a4d5dec5d1ea5c8b5cab250eb0acc4f1ddcc1 (edit freely; any edit keeps --apply from overwriting it)
; TODO(yellow): scripted — 4 item(s); see utils/yellow/README.md
BillsHouse_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  2,  7, ROUTE_25, 1
	warp_event  3,  7, ROUTE_25, 1

	def_coord_events

	def_bg_events
	bg_event  1,  4, BGEVENT_READ, BillsHouseHiddenBillsHousePCScript

	def_object_events
	pokemon_event  6,  5, NIDORINO, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_PURPLE, BillsHouseBillImNotAPokemonText, EVENT_TOGGLE_BILL_POKEMON
	object_event  4,  4, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, BillsHouseBillThankYouText, EVENT_TOGGLE_BILL_1
	object_event  6,  5, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, BillsHouseBillCheckOutMyRarePokemonText, EVENT_TOGGLE_BILL_2

	object_const_def
	const BILLSHOUSE_BILL_POKEMON
	const BILLSHOUSE_BILL1
	const BILLSHOUSE_BILL2

; yellow: BillsHouse_Script also calls: BillsHouse_CheckMetBill

BillsHouseHiddenBillsHousePCScript:
; TODO(yellow): hidden event BillsHousePC, SPRITE_FACING_UP
	end

BillsHouseBillImNotAPokemonText:
	text "Hiya! I'm a"
	line "#mon..."
	cont "...No I'm not!"

	para "Call me Bill!"
	line "I'm a true blue"
	cont "#Maniac! Hey!"
	cont "What's with that"
	cont "skeptical look?"

	para "I'm not joshing"
	line "you, I screwed up"
	cont "an experiment and"
	cont "got combined with"
	cont "a #mon!"

	para "So, how about it?"
	line "Help me out here!"
	done

BillsHouseBillThankYouText:
	text "Bill: Yeehah!"
	line "Thanks, bud! I"
	cont "owe you one!"

	para "So, did you come"
	line "to see my #mon"
	cont "collection?"
	cont "You didn't?"
	cont "That's a bummer."

	para "I've got to thank"
	line "you... Oh here,"
	cont "maybe this'll do."
	prompt

BillsHouseBillCheckOutMyRarePokemonText:
	text "Bill: Look, bud,"
	line "just check out"
	cont "some of my rare"
	cont "#mon on my PC!"
	done

BillsHouseBillDontLeaveText:
	text "Whoa, don't go"
	line "anywhere, wait!"
	done

BillsHouseBillUseSeparationSystemText:
	text "When I'm in the"
	line "Teleporter, go to"
	cont "my PC and run the"
	cont "Cell Separation"
	cont "System!"
	done

BillsHouseBillNoYouGottaHelpText:
	text "No!? Come on, you"
	line "gotta help a guy"
	cont "in deep trouble!"

	para "What do you say,"
	line "chief? Please?"
	cont "OK? All right!"
	prompt

SSTicketReceivedText:
	; TODO(yellow): text_ram wStringBuffer -> wStringBuffer1 (verify)
	text "<PLAYER> received"
	line "an @"
	text_ram wStringBuffer1
	text "!@"
	text_end

SSTicketNoRoomText:
	text "You've got too"
	line "much stuff, bud!"
	done

BillsHouseBillWhyDontYouGoInsteadOfMeText:
	text "That cruise ship,"
	line "S.S.Anne, is in"
	cont "Vermilion City."
	cont "Its passengers"
	cont "are all trainers!"

	para "They invited me"
	line "to their party,"
	cont "but I can't stand"
	cont "fancy do's. Why"
	cont "don't you go"
	cont "instead of me?"
	done
