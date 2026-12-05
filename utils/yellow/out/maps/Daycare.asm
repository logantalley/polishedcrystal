; yellow-import: generated sha1 8757b301fbae0e70d25e7d78f6cb3aecd4ca6535 (edit freely; any edit keeps --apply from overwriting it)
; TODO(yellow): scripted — 1 item(s); see utils/yellow/README.md
Daycare_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  2,  7, ROUTE_5, 5
	warp_event  3,  7, ROUTE_5, 5

	def_coord_events

	def_bg_events

	def_object_events
	object_event  2,  3, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, DaycareGentlemanIntroText, -1

	object_const_def
	const DAYCARE_GENTLEMAN

DaycareGentlemanIntroText:
	text "I run a Daycare."
	line "Would you like me"
	cont "to raise one of"
	cont "your #mon?"
	done

DaycareGentlemanWhichMonText:
	text "Which #mon"
	line "should I raise?"
	prompt

DaycareGentlemanWillLookAfterMonText:
	; TODO(yellow): text_ram wNameBuffer -> wStringBuffer1 (verify)
	text "Fine, I'll look"
	line "after @"
	text_ram wStringBuffer1
	cont "for a while."
	prompt

DaycareGentlemanComeSeeMeInAWhileText:
	text "Come see me in"
	line "a while."
	done

DaycareGentlemanMonHasGrownText:
	; TODO(yellow): text_ram wNameBuffer -> wStringBuffer1 (verify)
	; TODO(yellow): text_decimal wDayCareNumLevelsGrown (verify RAM label)
	text "Your @"
	text_ram wStringBuffer1
	line "has grown a lot!"

	para "By level, it's"
	line "grown by @"
	text_decimal wStringBuffer2, 1, 3
	text "!"

	para "Aren't I great?"
	prompt

DaycareGentlemanOweMoneyText:
	; TODO(yellow): text_bcd wDayCareTotalCost, 2 | LEADING_ZEROES | LEFT_ALIGN -> text_decimal placeholder (rewrite)
	text "You owe me ¥@"
	text_decimal wStringBuffer2, 3, 6
	line "for the return"
	cont "of this #mon."
	done

DaycareGentlemanGotMonBackText:
	; TODO(yellow): text_ram wDayCareMonName -> wStringBuffer1 (verify)
	text "<PLAYER> got"
	line "@"
	text_ram wStringBuffer1
	text " back!"
	done

DaycareGentlemanMonNeedsMoreTimeText:
	; TODO(yellow): text_ram wNameBuffer -> wStringBuffer1 (verify)
	text "Back already?"
	line "Your @"
	text_ram wStringBuffer1
	cont "needs some more"
	cont "time with me."
	prompt

DaycareGentlemanAllRightThenText:
	text "All right then,"
	line "@"
	text_end

DaycareGentlemanComeAgainText:
	text "Come again."
	done

DaycareGentlemanNoRoomForMonText:
	text "You have no room"
	line "for this #mon!"
	done

DaycareGentlemanOnlyHaveOneMonText:
	text "You only have one"
	line "#mon with you."
	done

DaycareGentlemanCantAcceptMonWithHMText:
	text "I can't accept a"
	line "#mon that"
	cont "knows an HM move."
	done

DaycareGentlemanHeresYourMonText:
	text "Thank you! Here's"
	line "your #mon!"
	prompt

DaycareGentlemanNotEnoughMoneyText:
	text "Hey, you don't"
	line "have enough ¥!"
	done
