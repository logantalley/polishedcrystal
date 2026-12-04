GameCornerPrizeRoom_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  4,  7, CELADON_CITY, 10
	warp_event  5,  7, CELADON_CITY, 10

	def_coord_events

	def_bg_events
	bg_event  2,  2, BGEVENT_UP, GameCornerPrizeRoomMon1VendorScript
	bg_event  4,  2, BGEVENT_UP, GameCornerPrizeRoomMon2VendorScript
	bg_event  6,  2, BGEVENT_UP, GameCornerPrizeRoomTMVendorScript

	def_object_events
	object_event  1,  4, SPRITE_POKEFAN_M, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, GameCornerPrizeRoomBaldingGuyText, -1
	object_event  7,  3, SPRITE_GENTLEMAN, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 1, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, GameCornerPrizeRoomGamblerText, -1

	object_const_def
	const GAMECORNERPRIZEROOM_BALDING_GUY
	const GAMECORNERPRIZEROOM_GAMBLER

GameCornerPrizeRoomMon1VendorScript:
	opentext
	writetext GameCornerPrizeRoomPrizeVendorIntroText
	waitbutton
	checkkeyitem COIN_CASE
	iffalse_jumpopenedtext GameCornerPrizeRoomNoCoinCaseText
.loop
	writetext GameCornerPrizeRoomAskWhichPrizeText
	special Special_DisplayCoinCaseBalance
	loadmenu .MenuHeader
	verticalmenu
	closewindow
	ifequalfwd 1, .abra
	ifequalfwd 2, .vulpix
	ifequalfwd 3, .wigglytuff
	jumpopenedtext GameCornerPrizeRoomComeAgainText

.abra
	checkcoins 230
	ifequalfwd HAVE_LESS, GameCornerPrizeRoomNotEnoughCoinsScript
	getmonname ABRA, STRING_BUFFER_3
	scall GameCornerPrizeRoomAskBuyScript
	iffalse_jumpopenedtext GameCornerPrizeRoomComeAgainText
	waitsfx
	playsound SFX_TRANSACTION
	writetext GameCornerPrizeRoomHereYouGoText
	waitbutton
	givepoke ABRA, 15
	iffalse_jumpopenedtext GameCornerPrizeRoomNotEnoughRoomText
	setmonval ABRA
	special Special_GameCornerPrizeMonCheckDex
	takecoins 230
	sjump .loop

.vulpix
	checkcoins 1000
	ifequalfwd HAVE_LESS, GameCornerPrizeRoomNotEnoughCoinsScript
	getmonname VULPIX, STRING_BUFFER_3
	scall GameCornerPrizeRoomAskBuyScript
	iffalse_jumpopenedtext GameCornerPrizeRoomComeAgainText
	waitsfx
	playsound SFX_TRANSACTION
	writetext GameCornerPrizeRoomHereYouGoText
	waitbutton
	givepoke VULPIX, 18
	iffalse_jumpopenedtext GameCornerPrizeRoomNotEnoughRoomText
	setmonval VULPIX
	special Special_GameCornerPrizeMonCheckDex
	takecoins 1000
	sjump .loop

.wigglytuff
	checkcoins 2680
	ifequalfwd HAVE_LESS, GameCornerPrizeRoomNotEnoughCoinsScript
	getmonname WIGGLYTUFF, STRING_BUFFER_3
	scall GameCornerPrizeRoomAskBuyScript
	iffalse_jumpopenedtext GameCornerPrizeRoomComeAgainText
	waitsfx
	playsound SFX_TRANSACTION
	writetext GameCornerPrizeRoomHereYouGoText
	waitbutton
	givepoke WIGGLYTUFF, 22
	iffalse_jumpopenedtext GameCornerPrizeRoomNotEnoughRoomText
	setmonval WIGGLYTUFF
	special Special_GameCornerPrizeMonCheckDex
	takecoins 2680
	sjump .loop

.MenuHeader:
	db MENU_BACKUP_TILES
	menu_coords 0, 2, 17, 11
	dw .MenuData
	db 1 ; default option

.MenuData:
	db $80 ; flags
	db 4 ; items
	db "Abra        230@"
	db "Vulpix     1000@"
	db "Wigglytuff 2680@"
	db "Cancel@"

GameCornerPrizeRoomMon2VendorScript:
	opentext
	writetext GameCornerPrizeRoomPrizeVendorIntroText
	waitbutton
	checkkeyitem COIN_CASE
	iffalse_jumpopenedtext GameCornerPrizeRoomNoCoinCaseText
.loop
	writetext GameCornerPrizeRoomAskWhichPrizeText
	special Special_DisplayCoinCaseBalance
	loadmenu .MenuHeader
	verticalmenu
	closewindow
	ifequalfwd 1, .scyther
	ifequalfwd 2, .pinsir
	ifequalfwd 3, .porygon
	jumpopenedtext GameCornerPrizeRoomComeAgainText

.scyther
	checkcoins 6500
	ifequalfwd HAVE_LESS, GameCornerPrizeRoomNotEnoughCoinsScript
	getmonname SCYTHER, STRING_BUFFER_3
	scall GameCornerPrizeRoomAskBuyScript
	iffalse_jumpopenedtext GameCornerPrizeRoomComeAgainText
	waitsfx
	playsound SFX_TRANSACTION
	writetext GameCornerPrizeRoomHereYouGoText
	waitbutton
	givepoke SCYTHER, 30
	iffalse_jumpopenedtext GameCornerPrizeRoomNotEnoughRoomText
	setmonval SCYTHER
	special Special_GameCornerPrizeMonCheckDex
	takecoins 6500
	sjump .loop

.pinsir
	checkcoins 6500
	ifequalfwd HAVE_LESS, GameCornerPrizeRoomNotEnoughCoinsScript
	getmonname PINSIR, STRING_BUFFER_3
	scall GameCornerPrizeRoomAskBuyScript
	iffalse_jumpopenedtext GameCornerPrizeRoomComeAgainText
	waitsfx
	playsound SFX_TRANSACTION
	writetext GameCornerPrizeRoomHereYouGoText
	waitbutton
	givepoke PINSIR, 30
	iffalse_jumpopenedtext GameCornerPrizeRoomNotEnoughRoomText
	setmonval PINSIR
	special Special_GameCornerPrizeMonCheckDex
	takecoins 6500
	sjump .loop

.porygon
	checkcoins 9999
	ifequalfwd HAVE_LESS, GameCornerPrizeRoomNotEnoughCoinsScript
	getmonname PORYGON, STRING_BUFFER_3
	scall GameCornerPrizeRoomAskBuyScript
	iffalse_jumpopenedtext GameCornerPrizeRoomComeAgainText
	waitsfx
	playsound SFX_TRANSACTION
	writetext GameCornerPrizeRoomHereYouGoText
	waitbutton
	givepoke PORYGON, 26
	iffalse_jumpopenedtext GameCornerPrizeRoomNotEnoughRoomText
	setmonval PORYGON
	special Special_GameCornerPrizeMonCheckDex
	takecoins 9999
	sjump .loop

.MenuHeader:
	db MENU_BACKUP_TILES
	menu_coords 0, 2, 17, 11
	dw .MenuData
	db 1 ; default option

.MenuData:
	db $80 ; flags
	db 4 ; items
	db "Scyther    6500@"
	db "Pinsir     6500@"
	db "Porygon    9999@"
	db "Cancel@"

; Yellow TM23 Dragon Rage, TM15 Hyper Beam, TM50 Substitute (item_map.json)
GameCornerPrizeRoomTMVendorScript:
	opentext
	writetext GameCornerPrizeRoomPrizeVendorIntroText
	waitbutton
	checkkeyitem COIN_CASE
	iffalse_jumpopenedtext GameCornerPrizeRoomNoCoinCaseText
.loop
	writetext GameCornerPrizeRoomAskWhichPrizeText
	special Special_DisplayCoinCaseBalance
	loadmenu .MenuHeader
	verticalmenu
	closewindow
	ifequalfwd 1, .tm1
	ifequalfwd 2, .tm2
	ifequalfwd 3, .tm3
	jumpopenedtext GameCornerPrizeRoomComeAgainText

.tm1
	checktmhm TM_DRAGON_PULSE
	iftruefwd GameCornerPrizeRoomAlreadyHaveTMScript
	checkcoins 3300
	ifequalfwd HAVE_LESS, GameCornerPrizeRoomNotEnoughCoinsScript
	gettmhmname TM_DRAGON_PULSE, STRING_BUFFER_3
	scall GameCornerPrizeRoomAskBuyTMScript
	iffalse_jumpopenedtext GameCornerPrizeRoomComeAgainText
	givetmhm TM_DRAGON_PULSE
	takecoins 3300
	waitsfx
	playsound SFX_TRANSACTION
	writetext GameCornerPrizeRoomHereYouGoText
	waitbutton
	sjump .loop

.tm2
	checktmhm TM_HYPER_BEAM
	iftruefwd GameCornerPrizeRoomAlreadyHaveTMScript
	checkcoins 5500
	ifequalfwd HAVE_LESS, GameCornerPrizeRoomNotEnoughCoinsScript
	gettmhmname TM_HYPER_BEAM, STRING_BUFFER_3
	scall GameCornerPrizeRoomAskBuyTMScript
	iffalse_jumpopenedtext GameCornerPrizeRoomComeAgainText
	givetmhm TM_HYPER_BEAM
	takecoins 5500
	waitsfx
	playsound SFX_TRANSACTION
	writetext GameCornerPrizeRoomHereYouGoText
	waitbutton
	sjump .loop

.tm3
	checktmhm TM_SUBSTITUTE
	iftruefwd GameCornerPrizeRoomAlreadyHaveTMScript
	checkcoins 7700
	ifequalfwd HAVE_LESS, GameCornerPrizeRoomNotEnoughCoinsScript
	gettmhmname TM_SUBSTITUTE, STRING_BUFFER_3
	scall GameCornerPrizeRoomAskBuyTMScript
	iffalse_jumpopenedtext GameCornerPrizeRoomComeAgainText
	givetmhm TM_SUBSTITUTE
	takecoins 7700
	waitsfx
	playsound SFX_TRANSACTION
	writetext GameCornerPrizeRoomHereYouGoText
	waitbutton
	sjump .loop

.MenuHeader:
	db MENU_BACKUP_TILES
	menu_coords 0, 2, 19, 11
	dw .MenuData
	db 1 ; default option

.MenuData:
	db $80 ; flags
	db 4 ; items
	db "Dragon Pulse 3300@"
	db "Hyper Beam   5500@"
	db "Substitute   7700@"
	db "Cancel@"

GameCornerPrizeRoomAskBuyScript:
	writetext GameCornerPrizeRoomConfirmPurchaseText
	yesorno
	end

GameCornerPrizeRoomAskBuyTMScript:
	writetext GameCornerPrizeRoomConfirmTMPurchaseText
	yesorno
	end

GameCornerPrizeRoomAlreadyHaveTMScript:
	jumpthisopenedtext

	text "You already have"
	line "that TM."
	done

GameCornerPrizeRoomNotEnoughCoinsScript:
	jumpthisopenedtext

	text "You don't have"
	line "enough coins."
	done

GameCornerPrizeRoomPrizeVendorIntroText:
	text "We exchange your"
	line "coins for prizes."
	prompt

GameCornerPrizeRoomAskWhichPrizeText:
	text "Which prize do"
	line "you want?"
	done

GameCornerPrizeRoomConfirmPurchaseText:
	text "So, you want"
	line ""
	text_ram wStringBuffer3
	text "?"
	done

GameCornerPrizeRoomConfirmTMPurchaseText:
	text "So, you want"
	line ""
	text_ram wStringBuffer3
	text "?"
	done

GameCornerPrizeRoomHereYouGoText:
	text "Here you go!"
	done

GameCornerPrizeRoomNotEnoughRoomText:
	text "Wait, no, you have"
	line "no room for it."

	para "I'll return your"
	line "coins back to you."
	done

GameCornerPrizeRoomComeAgainText:
	text "Oh. Please come"
	line "back with coins!"
	done

GameCornerPrizeRoomNoCoinCaseText:
	text "A Coin Case is"
	line "required!"
	done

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
