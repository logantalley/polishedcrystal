GameCorner_MapScriptHeader:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_TILES, GameCornerHideoutDoorCallback

	def_warp_events
	warp_event 15, 17, CELADON_CITY, 8
	warp_event 16, 17, CELADON_CITY, 8
	warp_event 17,  4, ROCKET_HIDEOUT_B1F, 2

	def_coord_events

	def_bg_events
	bg_event  9,  4, BGEVENT_READ, GameCornerPosterScript
	bg_event 18, 15, BGEVENT_READ, GameCornerSlotMachineScript
	bg_event 18, 14, BGEVENT_READ, GameCornerSlotMachineScript
	bg_event 18, 13, BGEVENT_READ, GameCornerSlotMachineScript
	bg_event 18, 12, BGEVENT_READ, GameCornerSlotMachineScript
	bg_event 18, 11, BGEVENT_READ, GameCornerSlotMachineScript
	bg_event 18, 10, BGEVENT_READ, GameCornerSomeonesKeysScript
	bg_event 13, 10, BGEVENT_READ, GameCornerSlotMachineScript
	bg_event 13, 11, BGEVENT_READ, GameCornerSlotMachineScript
	bg_event 13, 12, BGEVENT_READ, GameCornerOutToLunchScript
	bg_event 13, 13, BGEVENT_READ, GameCornerSlotMachineScript
	bg_event 13, 14, BGEVENT_READ, GameCornerSlotMachineScript
	bg_event 13, 15, BGEVENT_READ, GameCornerSlotMachineScript
	bg_event 12, 15, BGEVENT_READ, GameCornerSlotMachineScript
	bg_event 12, 14, BGEVENT_READ, GameCornerSlotMachineScript
	bg_event 12, 13, BGEVENT_READ, GameCornerSlotMachineScript
	bg_event 12, 12, BGEVENT_READ, GameCornerSlotMachineScript
	bg_event 12, 11, BGEVENT_READ, GameCornerSlotMachineScript
	bg_event 12, 10, BGEVENT_READ, GameCornerSlotMachineScript
	bg_event  7, 10, BGEVENT_READ, GameCornerSlotMachineScript
	bg_event  7, 11, BGEVENT_READ, GameCornerSlotMachineScript
	bg_event  7, 12, BGEVENT_READ, GameCornerSlotMachineScript
	bg_event  7, 13, BGEVENT_READ, GameCornerSlotMachineScript
	bg_event  7, 14, BGEVENT_READ, GameCornerSlotMachineScript
	bg_event  7, 15, BGEVENT_READ, GameCornerSlotMachineScript
	bg_event  6, 15, BGEVENT_READ, GameCornerSlotMachineScript
	bg_event  6, 14, BGEVENT_READ, GameCornerSlotMachineScript
	bg_event  6, 13, BGEVENT_READ, GameCornerSlotMachineScript
	bg_event  6, 12, BGEVENT_READ, GameCornerOutOfOrderScript
	bg_event  6, 11, BGEVENT_READ, GameCornerSlotMachineScript
	bg_event  6, 10, BGEVENT_READ, GameCornerSlotMachineScript
	bg_event  1, 10, BGEVENT_READ, GameCornerSlotMachineScript
	bg_event  1, 11, BGEVENT_READ, GameCornerSlotMachineScript
	bg_event  1, 12, BGEVENT_READ, GameCornerSlotMachineScript
	bg_event  1, 13, BGEVENT_READ, GameCornerSlotMachineScript
	bg_event  1, 14, BGEVENT_READ, GameCornerSlotMachineScript
	bg_event  1, 15, BGEVENT_READ, GameCornerSlotMachineScript
	bg_event  0,  8, BGEVENT_READ, GameCornerHiddenCoins1Script
	bg_event  1, 16, BGEVENT_READ, GameCornerHiddenCoins2Script
	bg_event  3, 11, BGEVENT_READ, GameCornerHiddenCoins3Script
	bg_event  3, 14, BGEVENT_READ, GameCornerHiddenCoins4Script
	bg_event  4, 12, BGEVENT_READ, GameCornerHiddenCoins5Script
	bg_event  9, 12, BGEVENT_READ, GameCornerHiddenCoins6Script
	bg_event  9, 15, BGEVENT_READ, GameCornerHiddenCoins7Script
	bg_event 16, 14, BGEVENT_READ, GameCornerHiddenCoins8Script
	bg_event 10, 16, BGEVENT_READ, GameCornerHiddenCoins9Script
	bg_event 11,  7, BGEVENT_READ, GameCornerHiddenCoins10Script
	bg_event 15,  8, BGEVENT_READ, GameCornerHiddenCoins11Script
	bg_event 12, 15, BGEVENT_READ, GameCornerHiddenCoins12Script

	def_object_events
	object_event  2,  6, SPRITE_BEAUTY, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, GameCornerBeauty1Text, -1
	object_event  5,  6, SPRITE_CLERK, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, GameCornerClerkScript, -1
	object_event  2, 10, SPRITE_POKEFAN_M, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, GameCornerMiddleAgedMan1Text, -1
	object_event  2, 13, SPRITE_BEAUTY, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, GameCornerBeauty2Text, -1
	object_event  5, 11, SPRITE_FISHING_GURU, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, GameCornerFishingGuru1Script, -1
	object_event  8, 11, SPRITE_MATRON, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, GameCornerMiddleAgedWomanText, -1
	object_event  8, 14, SPRITE_GYM_GUY, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, GameCornerGymGuideScript, -1
	object_event 11, 15, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, GameCornerGamblerText, -1
	object_event 14, 11, SPRITE_POKEFAN_M, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, GameCornerMiddleAgedMan2Script, -1
	object_event 17, 13, SPRITE_FISHING_GURU, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, GameCornerFishingGuru2Script, -1
	object_event  9,  5, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, GameCornerRocketScript, EVENT_TOGGLE_GAME_CORNER_ROCKET

	object_const_def
	const GAMECORNER_BEAUTY1
	const GAMECORNER_CLERK
	const GAMECORNER_MIDDLE_AGED_MAN1
	const GAMECORNER_BEAUTY2
	const GAMECORNER_FISHING_GURU1
	const GAMECORNER_MIDDLE_AGED_WOMAN
	const GAMECORNER_GYM_GUIDE
	const GAMECORNER_GAMBLER
	const GAMECORNER_MIDDLE_AGED_MAN2
	const GAMECORNER_FISHING_GURU2
	const GAMECORNER_ROCKET


GameCornerHideoutDoorCallback:
	checkevent EVENT_FOUND_ROCKET_HIDEOUT
	iftruefwd .done
	changeblock 16, 4, $2a ; wall over the hideout stairs
.done
	endcallback

GameCornerRocketScript:
	faceplayer
	showtext GameCornerRocketImGuardingThisPosterText
	winlosstext GameCornerRocketBattleEndText, 0
	loadtrainer GRUNTM, GRUNTM_DOUG
	startbattle
	reloadmapafterbattle
	showtext GameCornerRocketAfterBattleText
	readvar VAR_YCOORD
	ifequalfwd 6, .direct
	readvar VAR_XCOORD
	ifequalfwd 8, .direct
	; Yellow moves the following Pikachu out of the way here
	special PikachuFollowerHide
	applymovement GAMECORNER_ROCKET, GameCornerRocketWalkAroundPlayerMovement
	sjumpfwd .gone
.direct
	applymovement GAMECORNER_ROCKET, GameCornerRocketWalkDirectMovement
.gone
	disappear GAMECORNER_ROCKET
	end

GameCornerRocketWalkAroundPlayerMovement:
	step_down
	step_right
	step_right
	step_right
	step_up
	step_right
	step_right
	step_right
	step_end

GameCornerRocketWalkDirectMovement:
	step_right
	step_right
	step_right
	step_right
	step_right
	step_end

GameCornerPosterScript:
	checkevent EVENT_FOUND_ROCKET_HIDEOUT
	iftruefwd .done
	opentext
	writetext GameCornerPosterSwitchBehindPosterText
	playsound SFX_PUSH_BUTTON
	waitsfx
	closetext
	playsound SFX_ENTER_DOOR
	waitsfx
	setevent EVENT_FOUND_ROCKET_HIDEOUT
	changeblock 16, 4, $43 ; hideout stairs
	refreshmap
.done
	end

GameCornerSlotMachineScript:
	; Yellow picks one lucky machine per visit; PC's slots use a 1-in-6 lucky roll
	random 6
	ifequalfwd 0, .lucky
	reanchormap
	setval 0
	special Special_SlotMachine
	endtext

.lucky
	reanchormap
	setval 1
	special Special_SlotMachine
	endtext

GameCornerOutOfOrderScript:
	jumpthistext

	text "Out of Order"
	line "This is broken."
	done

GameCornerOutToLunchScript:
	jumpthistext

	text "Out to Lunch"
	line "This is reserved."
	done

GameCornerSomeonesKeysScript:
	jumpthistext

	text "Someone's keys!"
	line "They'll be back."
	done

GameCornerClerkScript:
	faceplayer
	opentext
	special Special_DisplayMoneyAndCoinBalance
	writetext GameCornerClerkDoYouNeedSomeGameCoinsText
	yesorno
	iffalse_jumpopenedtext GameCornerClerkPleaseComePlaySometimeText
	checkkeyitem COIN_CASE
	iffalse_jumpopenedtext GameCornerClerkDontHaveCoinCaseText
	checkcoins 9990
	ifnotequal HAVE_LESS, .full
	checkmoney YOUR_MONEY, 1000
	ifequalfwd HAVE_LESS, .cant_afford
	takemoney YOUR_MONEY, 1000
	givecoins 50
	playsound SFX_TRANSACTION
	special Special_DisplayMoneyAndCoinBalance
	jumpopenedtext GameCornerClerkThanksHereAre50CoinsText

.full
	jumpopenedtext GameCornerClerkCoinCaseIsFullText

.cant_afford
	jumpopenedtext GameCornerClerkCantAffordTheCoinsText

GameCornerGymGuideScript:
	checkflag ENGINE_RAINBOWBADGE
	iftrue_jumptextfaceplayer GameCornerGymGuideTheyOfferRarePokemonText
	jumptextfaceplayer GameCornerGymGuideChampInMakingText

GameCornerFishingGuru1Script:
	faceplayer
	opentext
	checkevent EVENT_GOT_10_COINS
	iftrue_jumpopenedtext GameCornerFishingGuru1WinsComeAndGoText
	writetext GameCornerFishingGuru1WantToPlayText
	checkkeyitem COIN_CASE
	iffalse_jumpopenedtext GameCornerOopsForgotCoinCaseText
	checkcoins 9990
	ifnotequal HAVE_LESS, .full
	givecoins 10
	setevent EVENT_GOT_10_COINS
	writetext GameCornerFishingGuru1Received10CoinsText
	playsound SFX_ITEM
	waitsfx
	endtext

.full
	jumpopenedtext GameCornerFishingGuru1DontNeedMyCoinsText

GameCornerMiddleAgedMan2Script:
	faceplayer
	opentext
	checkevent EVENT_GOT_20_COINS_2
	iftrue_jumpopenedtext GameCornerMiddleAgedMan2INeedMoreCoinsText
	writetext GameCornerMiddleAgedMan2WantSomeCoinsText
	checkkeyitem COIN_CASE
	iffalse_jumpopenedtext GameCornerOopsForgotCoinCaseText
	checkcoins 9990
	ifnotequal HAVE_LESS, .full
	givecoins 20
	setevent EVENT_GOT_20_COINS_2
	writetext GameCornerMiddleAgedMan2Received20CoinsText
	playsound SFX_ITEM
	waitsfx
	endtext

.full
	jumpopenedtext GameCornerMiddleAgedMan2YouHaveLotsOfCoinsText

GameCornerFishingGuru2Script:
	faceplayer
	opentext
	checkevent EVENT_GOT_20_COINS
	iftrue_jumpopenedtext GameCornerFishingGuru2CloselyWatchTheReelsText
	writetext GameCornerFishingGuru2ThrowingMeOffText
	checkkeyitem COIN_CASE
	iffalse_jumpopenedtext GameCornerOopsForgotCoinCaseText
	checkcoins 9990
	ifnotequal HAVE_LESS, .full
	givecoins 20
	setevent EVENT_GOT_20_COINS
	writetext GameCornerFishingGuru2Received20CoinsText
	playsound SFX_ITEM
	waitsfx
	endtext

.full
	jumpopenedtext GameCornerFishingGuru2YouGotYourOwnCoinsText

GameCornerHiddenCoins1Script:
	checkevent EVENT_GAME_CORNER_HIDDEN_COINS_1
	iftruefwd .done
	checkkeyitem COIN_CASE
	iffalsefwd .done
	checkcoins 9990
	ifnotequal HAVE_LESS, .done
	givecoins 10
	setevent EVENT_GAME_CORNER_HIDDEN_COINS_1
	setval 10
	sjump GameCornerFoundCoinsScript
.done
	end

GameCornerHiddenCoins2Script:
	checkevent EVENT_GAME_CORNER_HIDDEN_COINS_2
	iftruefwd .done
	checkkeyitem COIN_CASE
	iffalsefwd .done
	checkcoins 9990
	ifnotequal HAVE_LESS, .done
	givecoins 10
	setevent EVENT_GAME_CORNER_HIDDEN_COINS_2
	setval 10
	sjump GameCornerFoundCoinsScript
.done
	end

GameCornerHiddenCoins3Script:
	checkevent EVENT_GAME_CORNER_HIDDEN_COINS_3
	iftruefwd .done
	checkkeyitem COIN_CASE
	iffalsefwd .done
	checkcoins 9990
	ifnotequal HAVE_LESS, .done
	givecoins 20
	setevent EVENT_GAME_CORNER_HIDDEN_COINS_3
	setval 20
	sjumpfwd GameCornerFoundCoinsScript
.done
	end

GameCornerHiddenCoins4Script:
	checkevent EVENT_GAME_CORNER_HIDDEN_COINS_4
	iftruefwd .done
	checkkeyitem COIN_CASE
	iffalsefwd .done
	checkcoins 9990
	ifnotequal HAVE_LESS, .done
	givecoins 10
	setevent EVENT_GAME_CORNER_HIDDEN_COINS_4
	setval 10
	sjumpfwd GameCornerFoundCoinsScript
.done
	end

GameCornerHiddenCoins5Script:
	checkevent EVENT_GAME_CORNER_HIDDEN_COINS_5
	iftruefwd .done
	checkkeyitem COIN_CASE
	iffalsefwd .done
	checkcoins 9990
	ifnotequal HAVE_LESS, .done
	givecoins 10
	setevent EVENT_GAME_CORNER_HIDDEN_COINS_5
	setval 10
	sjumpfwd GameCornerFoundCoinsScript
.done
	end

GameCornerHiddenCoins6Script:
	checkevent EVENT_GAME_CORNER_HIDDEN_COINS_6
	iftruefwd .done
	checkkeyitem COIN_CASE
	iffalsefwd .done
	checkcoins 9990
	ifnotequal HAVE_LESS, .done
	givecoins 20
	setevent EVENT_GAME_CORNER_HIDDEN_COINS_6
	setval 20
	sjumpfwd GameCornerFoundCoinsScript
.done
	end

GameCornerHiddenCoins7Script:
	checkevent EVENT_GAME_CORNER_HIDDEN_COINS_7
	iftruefwd .done
	checkkeyitem COIN_CASE
	iffalsefwd .done
	checkcoins 9990
	ifnotequal HAVE_LESS, .done
	givecoins 10
	setevent EVENT_GAME_CORNER_HIDDEN_COINS_7
	setval 10
	sjumpfwd GameCornerFoundCoinsScript
.done
	end

GameCornerHiddenCoins8Script:
	checkevent EVENT_GAME_CORNER_HIDDEN_COINS_8
	iftruefwd .done
	checkkeyitem COIN_CASE
	iffalsefwd .done
	checkcoins 9990
	ifnotequal HAVE_LESS, .done
	givecoins 10
	setevent EVENT_GAME_CORNER_HIDDEN_COINS_8
	setval 10
	sjumpfwd GameCornerFoundCoinsScript
.done
	end

GameCornerHiddenCoins9Script:
	checkevent EVENT_GAME_CORNER_HIDDEN_COINS_9
	iftruefwd .done
	checkkeyitem COIN_CASE
	iffalsefwd .done
	checkcoins 9990
	ifnotequal HAVE_LESS, .done
	givecoins 10
	setevent EVENT_GAME_CORNER_HIDDEN_COINS_9
	setval 10
	sjumpfwd GameCornerFoundCoinsScript
.done
	end

GameCornerHiddenCoins10Script:
	checkevent EVENT_GAME_CORNER_HIDDEN_COINS_10
	iftruefwd .done
	checkkeyitem COIN_CASE
	iffalsefwd .done
	checkcoins 9990
	ifnotequal HAVE_LESS, .done
	givecoins 40
	setevent EVENT_GAME_CORNER_HIDDEN_COINS_10
	setval 40
	sjumpfwd GameCornerFoundCoinsScript
.done
	end

GameCornerHiddenCoins11Script:
	checkevent EVENT_GAME_CORNER_HIDDEN_COINS_11
	iftruefwd .done
	checkkeyitem COIN_CASE
	iffalsefwd .done
	checkcoins 9990
	ifnotequal HAVE_LESS, .done
	givecoins 100
	setevent EVENT_GAME_CORNER_HIDDEN_COINS_11
	setval 100
	sjumpfwd GameCornerFoundCoinsScript
.done
	end

GameCornerHiddenCoins12Script:
	checkevent EVENT_GAME_CORNER_HIDDEN_COINS_12
	iftruefwd .done
	checkkeyitem COIN_CASE
	iffalsefwd .done
	checkcoins 9990
	ifnotequal HAVE_LESS, .done
	givecoins 10
	setevent EVENT_GAME_CORNER_HIDDEN_COINS_12
	setval 10
	sjumpfwd GameCornerFoundCoinsScript
.done
	end

GameCornerFoundCoinsScript:
	opentext
	writetext GameCornerFoundCoinsText
	playsound SFX_ITEM
	waitsfx
	endtext

GameCornerFoundCoinsText:
	text "<PLAYER> found"
	line "@"
	text_decimal hScriptVar, 1, 3
	text " coins!"
	done

GameCornerBeauty1Text:
	text "Welcome!"

	para "You can exchange"
	line "your coins for"
	cont "fabulous prizes"
	cont "next door."
	done

GameCornerClerkDoYouNeedSomeGameCoinsText:
	text "Welcome to Rocket"
	line "Game Corner!"

	para "Do you need some"
	line "game coins?"

	para "It's ¥1000 for 50"
	line "coins. Would you"
	cont "like some?"
	done

GameCornerMiddleAgedMan1Text:
	text "Keep this quiet."

	para "It's rumored that"
	line "this place is run"
	cont "by Team Rocket."
	done

GameCornerBeauty2Text:
	text "I think these"
	line "machines have"
	cont "different odds."
	done

GameCornerFishingGuru1WantToPlayText:
	text "Kid, do you want"
	line "to play?"
	done

GameCornerMiddleAgedWomanText:
	text "I'm having a"
	line "wonderful time!"
	done

GameCornerGamblerText:
	text "Games are scary!"
	line "It's so easy to"
	cont "get hooked!"
	done

GameCornerMiddleAgedMan2WantSomeCoinsText:
	text "What's up? Want"
	line "some coins?"
	done

GameCornerFishingGuru2ThrowingMeOffText:
	text "Hey, what? You're"
	line "throwing me off!"
	cont "Here are some"
	cont "coins, shoo!"
	done

GameCornerRocketImGuardingThisPosterText:
	text "I'm guarding this"
	line "poster!"
	cont "Go away, or else!"
	done

GameCornerPosterSwitchBehindPosterText:
	text "Hey!"

	para "A switch behind"
	line "the poster!?"
	cont "Let's push it!"
	done

GameCornerClerkThanksHereAre50CoinsText:
	text "Thanks! Here are"
	line "your 50 coins!"
	done

GameCornerClerkPleaseComePlaySometimeText:
	text "No? Please come"
	line "play sometime!"
	done

GameCornerClerkCantAffordTheCoinsText:
	text "You can't afford"
	line "the coins!"
	done

GameCornerClerkCoinCaseIsFullText:
	text "Oops! Your Coin"
	line "Case is full."
	done

GameCornerClerkDontHaveCoinCaseText:
	text "You don't have a"
	line "Coin Case!"
	done

GameCornerFishingGuru1Received10CoinsText:
	text "<PLAYER> received"
	line "10 coins!"
	done

GameCornerFishingGuru1DontNeedMyCoinsText:
	text "You don't need my"
	line "coins!"
	done

GameCornerFishingGuru1WinsComeAndGoText:
	text "Wins seem to come"
	line "and go."
	done

GameCornerGymGuideChampInMakingText:
	text "Hey!"

	para "You have better"
	line "things to do,"
	cont "champ in making!"

	para "Celadon Gym's"
	line "Leader is Erika!"
	cont "She uses grass-"
	cont "type #mon!"

	para "She might appear"
	line "docile, but don't"
	cont "be fooled!"
	done

GameCornerGymGuideTheyOfferRarePokemonText:
	text "They offer rare"
	line "#mon that can"
	cont "be exchanged for"
	cont "your coins."

	para "But, I just can't"
	line "seem to win!"
	done

GameCornerMiddleAgedMan2Received20CoinsText:
	text "<PLAYER> received"
	line "20 coins!"
	done

GameCornerMiddleAgedMan2YouHaveLotsOfCoinsText:
	text "You have lots of"
	line "coins!"
	done

GameCornerMiddleAgedMan2INeedMoreCoinsText:
	text "Darn! I need more"
	line "coins for the"
	cont "#mon I want!"
	done

GameCornerFishingGuru2Received20CoinsText:
	text "<PLAYER> received"
	line "20 coins!"
	done

GameCornerFishingGuru2YouGotYourOwnCoinsText:
	text "You've got your"
	line "own coins!"
	done

GameCornerFishingGuru2CloselyWatchTheReelsText:
	text "The trick is to"
	line "watch the reels"
	cont "closely!"
	done

GameCornerRocketBattleEndText:
	text "Dang!"
	done

GameCornerRocketAfterBattleText:
	text "Our hideout might"
	line "be discovered! I"
	cont "better tell Boss!"
	done

GameCornerOopsForgotCoinCaseText:
	text "Oops! Forgot the"
	line "Coin Case!"
	done
