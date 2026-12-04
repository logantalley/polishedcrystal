; yellow-import: generated sha1 ab113c924f0f53247213b51b524b2df328498ae3 (edit freely; any edit keeps --apply from overwriting it)
; TODO(yellow): scripted — 3 item(s); see utils/yellow/README.md
SafariZoneGate_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  3,  5, FUCHSIA_CITY, 5
	warp_event  4,  5, FUCHSIA_CITY, 5
	warp_event  3,  0, SAFARI_ZONE_CENTER, 1
	warp_event  4,  0, SAFARI_ZONE_CENTER, 2

	def_coord_events

	def_bg_events
	bg_event 10,  1, BGEVENT_ITEM + NUGGET, EVENT_SAFARI_ZONE_GATE_HIDDEN_NUGGET

	def_object_events
	object_event  6,  2, SPRITE_SAFARI_OFFICER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, SafariZoneGateSafariZoneWorker1Text, -1
	object_event  1,  4, SPRITE_SAFARI_OFFICER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, SafariZoneGateSafariZoneWorker2FirstTimeHereText, -1

	object_const_def
	const SAFARIZONEGATE_SAFARI_ZONE_WORKER1
	const SAFARIZONEGATE_SAFARI_ZONE_WORKER2

SafariZoneGateSafariZoneWorker1Text:
	text "Welcome to the"
	line "Safari Zone!"
	done

SafariZoneGateSafariZoneWorker2FirstTimeHereText:
	text "Hi! Is it your"
	line "first time here?"
	done

SafariZoneGateSafariZoneWorker1LeavingEarlyText:
	text "Leaving early?@"
	text_end

SafariZoneGateSafariZoneWorker1ReturnSafariBallsText:
	text "Please return any"
	line "Safari BALLs you"
	cont "have left."
	done

SafariZoneGateSafariZoneWorker1GoodLuckText:
	text "Good Luck!"
	done

SafariZoneGateSafariZoneWorker1GoodHaulComeAgainText:
	text "Did you get a"
	line "good haul?"
	cont "Come again!"
	done

SafariZoneGateSafariZoneWorker1WouldYouLikeToJoinText:
	text "For just ¥500,"
	line "you can catch all"
	cont "the #mon you"
	cont "want in the park!"

	para "Would you like to"
	line "join the hunt?@"
	text_end

SafariZoneGateSafariZoneWorker1ThatllBe500PleaseText:
	; TODO(yellow): text_bcd wPriceTemp, $c3 -> text_decimal placeholder (rewrite)
	text "That'll be ¥@"
	text_decimal wStringBuffer2, 3, 6
	text ","
	line "please!"

	para "We only use a"
	line "special # Ball"
	cont "here."

	para "<PLAYER> received"
	line "30 Safari BALLs!@"
	text_end

SafariZoneGateSafariZoneWorker1CallYouOnThePAText:
	text ""

	para "We'll call you on"
	line "the Pa when you"
	cont "run out of time"
	cont "or Safari BALLs!"
	done

SafariZoneGateSafariZoneWorker1PleaseComeAgainText:
	text "OK! Please come"
	line "again!"
	done

SafariZoneGateSafariZoneWorker1NotEnoughMoneyText:
	text "Oops! Not enough"
	line "money!"
	done

SafariZoneGateSafariZoneWorker2SafariZoneExplanationText:
	text "Safari Zone has 4"
	line "zones in it."

	para "Each zone has"
	line "different kinds"
	cont "of #mon. Use"
	cont "Safari BALLs to"
	cont "catch them!"

	para "When you run out"
	line "of time or Safari"
	cont "BALLs, it's game"
	cont "over for you!"

	para "Before you go,"
	line "open an unused"
	cont "#mon Box so"
	cont "there's room for"
	cont "new #mon!"
	done

SafariZoneGateSafariZoneWorker2YoureARegularHereText:
	text "Sorry, you're a"
	line "regular here!"
	done

SafariZoneLowCostText1:
	text ""

	para "Oh, all right, pay"
	line "me what you have."
	prompt

SafariZoneLowCostText2:
	text "But, I can't give"
	line "you all 30 BALLs."
	done

SafariZoneLowCostText3:
	text ""

	para "You're persistent,"
	line "aren't you?"

	para "OK, you can go in"
	line "for free, but"
	cont "just this once!@"
	text_end

SafariZoneLowCostText4:
	text ""
	done

SafariZoneLowCostText5:
	text "I'm sorry, but you"
	line "have to pay to"
	cont "enter."
	done

SafariZoneLowCostText6:
	text "You can't enter"
	line "without paying!"
	done

SafariZoneLowCostText7:
	text "I said, no money,"
	line "no entry!"
	done

SafariZoneLowCostText8:
	text "Read my lips, No!"
	line "Get it?"
	done
