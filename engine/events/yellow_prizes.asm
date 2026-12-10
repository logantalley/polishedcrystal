; Celadon prize vendors: Yellow's prizes (data/events/prizes.asm, prize_mon_levels.asm).
; PC TMs are reusable, so a TM is offered only once.

SECTION "Yellow Prize Vendors", ROMX

YellowPrizeVendor1Script::
	prize_vendor
	prize_menu "Abra", 230, "Vulpix", 1000, "Wigglytuff", 2680
.p1
	prize_mon ABRA, 15, 230
.p2
	prize_mon VULPIX, 18, 1000
.p3
	prize_mon WIGGLYTUFF, 22, 2680

YellowPrizeVendor2Script::
	prize_vendor
	prize_menu "Scyther", 6500, "Pinsir", 6500, "Porygon", 9999
.p1
	prize_mon SCYTHER, 30, 6500
.p2
	prize_mon PINSIR, 30, 6500
.p3
	prize_mon PORYGON, 26, 9999

YellowPrizeVendor3Script:: ; Yellow's Dragon Rage TM is Dragon Pulse here
	prize_vendor
	prize_menu "TM59", 3300, "TM15", 5500, "TM41", 7700
.p1
	prize_tm TM_DRAGON_PULSE, 3300
.p2
	prize_tm TM_HYPER_BEAM, 5500
.p3
	prize_tm TM_SUBSTITUTE, 7700

PrizeRequireCoinCaseText:
	text "A COIN CASE is"
	line "required!"
	done

PrizeExchangeText:
	text "We exchange your"
	line "coins for prizes."
	prompt

PrizeWhichText:
	text "Which prize do"
	line "you want?"
	done

PrizeSoYouWantText:
	text "So, you want"
	line "@"
	text_ram wStringBuffer3
	text "?"
	done

PrizeNeedMoreCoinsText:
	text "Sorry, you need"
	line "more coins."
	done

PrizeNoRoomText:
	text "Oops! You don't"
	line "have enough room."
	done

PrizeOhFineThenText:
	text "Oh, fine then."
	done

PrizeAlreadyHaveText:
	text "You already have"
	line "that TM."
	done
