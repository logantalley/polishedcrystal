GameCorner_MapScriptHeader:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_TILES, .StairsCallback

INCLUDE "data/maps/yellow_warps/GameCorner.asm"

	def_coord_events

	def_bg_events
	bg_event  9,  4, BGEVENT_UP, .PosterScript
	bg_event 18, 15, BGEVENT_READ, .SlotMachineScript ; StartSlotMachine
	bg_event 18, 14, BGEVENT_READ, .SlotMachineScript ; StartSlotMachine
	bg_event 18, 13, BGEVENT_READ, .SlotMachineScript ; StartSlotMachine
	bg_event 18, 12, BGEVENT_READ, .SlotMachineScript ; StartSlotMachine
	bg_event 18, 11, BGEVENT_READ, .SlotMachineScript ; StartSlotMachine
	bg_event 18, 10, BGEVENT_JUMPTEXT, .SomeonesKeysText ; StartSlotMachine
	bg_event 13, 10, BGEVENT_READ, .SlotMachineScript ; StartSlotMachine
	bg_event 13, 11, BGEVENT_READ, .SlotMachineScript ; StartSlotMachine
	bg_event 13, 12, BGEVENT_JUMPTEXT, .OutToLunchText ; StartSlotMachine
	bg_event 13, 13, BGEVENT_READ, .SlotMachineScript ; StartSlotMachine
	bg_event 13, 14, BGEVENT_READ, .SlotMachineScript ; StartSlotMachine
	bg_event 13, 15, BGEVENT_READ, .SlotMachineScript ; StartSlotMachine
	bg_event 12, 15, BGEVENT_READ, .SlotMachineScript ; StartSlotMachine
	bg_event 12, 14, BGEVENT_READ, .SlotMachineScript ; StartSlotMachine
	bg_event 12, 13, BGEVENT_READ, .SlotMachineScript ; StartSlotMachine
	bg_event 12, 12, BGEVENT_READ, .SlotMachineScript ; StartSlotMachine
	bg_event 12, 11, BGEVENT_READ, .SlotMachineScript ; StartSlotMachine
	bg_event 12, 10, BGEVENT_READ, .SlotMachineScript ; StartSlotMachine
	bg_event  7, 10, BGEVENT_READ, .SlotMachineScript ; StartSlotMachine
	bg_event  7, 11, BGEVENT_READ, .SlotMachineScript ; StartSlotMachine
	bg_event  7, 12, BGEVENT_READ, .SlotMachineScript ; StartSlotMachine
	bg_event  7, 13, BGEVENT_READ, .SlotMachineScript ; StartSlotMachine
	bg_event  7, 14, BGEVENT_READ, .SlotMachineScript ; StartSlotMachine
	bg_event  7, 15, BGEVENT_READ, .SlotMachineScript ; StartSlotMachine
	bg_event  6, 15, BGEVENT_READ, .SlotMachineScript ; StartSlotMachine
	bg_event  6, 14, BGEVENT_READ, .SlotMachineScript ; StartSlotMachine
	bg_event  6, 13, BGEVENT_READ, .SlotMachineScript ; StartSlotMachine
	bg_event  6, 12, BGEVENT_JUMPTEXT, .OutOfOrderText ; StartSlotMachine
	bg_event  6, 11, BGEVENT_READ, .SlotMachineScript ; StartSlotMachine
	bg_event  6, 10, BGEVENT_READ, .SlotMachineScript ; StartSlotMachine
	bg_event  1, 10, BGEVENT_READ, .SlotMachineScript ; StartSlotMachine
	bg_event  1, 11, BGEVENT_READ, .SlotMachineScript ; StartSlotMachine
	bg_event  1, 12, BGEVENT_READ, .SlotMachineScript ; StartSlotMachine
	bg_event  1, 13, BGEVENT_READ, .SlotMachineScript ; StartSlotMachine
	bg_event  1, 14, BGEVENT_READ, .SlotMachineScript ; StartSlotMachine
	bg_event  1, 15, BGEVENT_READ, .SlotMachineScript ; StartSlotMachine
	bg_event  0,  8, BGEVENT_IFNOTSET, .HiddenCoins0_8 ; HiddenCoins
	bg_event  1, 16, BGEVENT_IFNOTSET, .HiddenCoins1_16 ; HiddenCoins
	bg_event  3, 11, BGEVENT_IFNOTSET, .HiddenCoins3_11 ; HiddenCoins
	bg_event  3, 14, BGEVENT_IFNOTSET, .HiddenCoins3_14 ; HiddenCoins
	bg_event  4, 12, BGEVENT_IFNOTSET, .HiddenCoins4_12 ; HiddenCoins
	bg_event  9, 12, BGEVENT_IFNOTSET, .HiddenCoins9_12 ; HiddenCoins
	bg_event  9, 15, BGEVENT_IFNOTSET, .HiddenCoins9_15 ; HiddenCoins
	bg_event 16, 14, BGEVENT_IFNOTSET, .HiddenCoins16_14 ; HiddenCoins
	bg_event 10, 16, BGEVENT_IFNOTSET, .HiddenCoins10_16 ; HiddenCoins
	bg_event 11,  7, BGEVENT_IFNOTSET, .HiddenCoins11_7 ; HiddenCoins
	bg_event 15,  8, BGEVENT_IFNOTSET, .HiddenCoins15_8 ; HiddenCoins
	bg_event 12, 15, BGEVENT_IFNOTSET, .HiddenCoins12_15 ; HiddenCoins

	def_object_events
	object_event 2, 6, SPRITE_BEAUTY, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Beauty1Text, -1 ; TEXT_GAMECORNER_BEAUTY1
	object_event 5, 6, SPRITE_CLERK, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, .ClerkScript, -1
	object_event 2, 10, SPRITE_POKEFAN_M, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .MiddleAgedMan1Text, -1 ; TEXT_GAMECORNER_MIDDLE_AGED_MAN1
	object_event 2, 13, SPRITE_BEAUTY, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Beauty2Text, -1 ; TEXT_GAMECORNER_BEAUTY2
	object_event 5, 11, SPRITE_FISHING_GURU, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, .FishingGuru1Script, -1
	object_event 8, 11, SPRITE_POKEFAN_F, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .MiddleAgedWomanText, -1 ; TEXT_GAMECORNER_MIDDLE_AGED_WOMAN
	object_event 8, 14, SPRITE_GYM_GUY, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, .GymGuideScript, -1 ; TEXT_GAMECORNER_GYM_GUIDE
	object_event 11, 15, SPRITE_GRAMPS, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .GamblerText, -1 ; TEXT_GAMECORNER_GAMBLER
	object_event 14, 11, SPRITE_POKEFAN_M, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, .MiddleAgedMan2Script, -1
	object_event 17, 13, SPRITE_FISHING_GURU, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, .FishingGuru2Script, -1
	object_event 9, 5, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, .RocketScript, EVENT_HIDE_GAME_CORNER_ROCKET

	object_const_def
	const_skip 10
	const GAMECORNER_ROCKET

.StairsCallback:
	checkevent EVENT_FOUND_ROCKET_HIDEOUT
	iftruefwd .stairs
	changeblock 16, 4, GAME_CORNER_STAIRS_CLOSED
.stairs
	endcallback

.PosterScript:
	opentext
	writetext .PosterSwitchBehindPosterText
	playsound SFX_PUSH_BUTTON
	waitsfx
	closetext
	playsound SFX_ENTER_DOOR
	waitsfx
	setevent EVENT_FOUND_ROCKET_HIDEOUT
	changeblock 16, 4, GAME_CORNER_STAIRS_OPEN
	refreshmap
	end

.RocketScript:
	faceplayer
	showtext .RocketImGuardingThisPosterText
	playmusic MUSIC_ROCKET_ENCOUNTER ; Yellow's sighting theme
	winlosstext .RocketBattleEndText, 0
	loadtrainer GRUNTM, 7
	startbattle
	reloadmapafterbattle
	showtext .RocketAfterBattleText
	readvar VAR_YCOORD
	ifequalfwd 6, .direct
	readvar VAR_XCOORD
	ifequalfwd 8, .direct
	pikadodge DOWN ; from his path
	applymovement GAMECORNER_ROCKET, .RocketAroundPlayer
	sjumpfwd .gone
.direct
	applymovement GAMECORNER_ROCKET, .RocketDirect
.gone
	disappear GAMECORNER_ROCKET
	end

.RocketAroundPlayer:
	step_down
	step_right
	step_right
	step_right
	step_up
	step_right
	step_right
	step_right
	step_end

.RocketDirect:
	step_right
	step_right
	step_right
	step_right
	step_right
	step_end

.ClerkScript:
	faceplayer
	opentext
	special Special_DisplayMoneyAndCoinBalance
	writetext .ClerkDoYouNeedSomeGameCoinsText
	yesorno
	iffalse_jumpopenedtext .ClerkPleaseComePlaySometimeText
	checkkeyitem COIN_CASE
	iffalse_jumpopenedtext .ClerkDontHaveCoinCaseText
	checkcoins MAX_COINS - 50
	ifequalfwd HAVE_MORE, .full
	checkmoney YOUR_MONEY, 1000
	ifequalfwd HAVE_LESS, .poor
	givecoins 50
	takemoney YOUR_MONEY, 1000
	special Special_DisplayMoneyAndCoinBalance
	waitsfx
	playsound SFX_TRANSACTION
	jumpopenedtext .ClerkThanksHereAre50CoinsText
.full
	jumpopenedtext .ClerkCoinCaseIsFullText
.poor
	jumpopenedtext .ClerkCantAffordTheCoinsText

.FishingGuru1Script:
	coin_gift EVENT_GOT_10_COINS, 10, .FishingGuru1WantToPlayText, .FishingGuru1DontNeedMyCoinsText, .FishingGuru1WinsComeAndGoText

.MiddleAgedMan2Script:
	coin_gift EVENT_GOT_20_COINS_2, 20, .MiddleAgedMan2WantSomeCoinsText, .MiddleAgedMan2YouHaveLotsOfCoinsText, .MiddleAgedMan2INeedMoreCoinsText

.FishingGuru2Script:
	coin_gift EVENT_GOT_20_COINS, 20, .FishingGuru2ThrowingMeOffText, .FishingGuru2YouGotYourOwnCoinsText, .FishingGuru2CloselyWatchTheReelsText

.OopsForgotCoinCaseText: ; coin_gift's
	text "Oops! Forgot the"
	line "COIN CASE!"
	done

.Beauty1Text:
	text "Welcome!"
	para "You can exchange"
	line "your coins for"
	cont "fabulous prizes"
	cont "next door."
	done

.MiddleAgedMan1Text:
	text "Keep this quiet."
	para "It's rumored that"
	line "this place is run"
	cont "by TEAM ROCKET."
	done

.Beauty2Text:
	text "I think these"
	line "machines have"
	cont "different odds."
	done

.MiddleAgedWomanText:
	text "I'm having a"
	line "wonderful time!"
	done

.GymGuideBeforeText:
	text "Hey!"
	para "You have better"
	line "things to do,"
	cont "champ in making!"
	para "CELADON GYM's"
	line "LEADER is ERIKA!"
	cont "She uses grass-"
	cont "type POKéMON!"
	para "She might appear"
	line "docile, but don't"
	cont "be fooled!"
	done

.GymGuideAfterText:
	text "They offer rare"
	line "POKéMON that can"
	cont "be exchanged for"
	cont "your coins."
	para "But, I just can't"
	line "seem to win!"
	done

.GymGuideScript:
	checkevent EVENT_BEAT_ERIKA
	iftrue_jumptextfaceplayer .GymGuideAfterText
	jumptextfaceplayer .GymGuideBeforeText

.GamblerText:
	text "Games are scary!"
	line "It's so easy to"
	cont "get hooked!"
	done

.SlotMachineScript:
	reanchormap
	setval 0
	special Special_SlotMachine
	endtext

.SomeonesKeysText:
	text "Someone's keys!"
	line "They'll be back."
	done

.OutToLunchText:
	text "OUT TO LUNCH"
	line "This is reserved."
	done

.OutOfOrderText:
	text "OUT OF ORDER"
	line "This is broken."
	done

.HiddenCoins0_8:
	hidden_coins EVENT_GAME_CORNER_HIDDEN_COINS, 10

.HiddenCoins1_16:
	hidden_coins EVENT_GAME_CORNER_HIDDEN_COINS_2, 10

.HiddenCoins3_11:
	hidden_coins EVENT_GAME_CORNER_HIDDEN_COINS_3, 20

.HiddenCoins3_14:
	hidden_coins EVENT_GAME_CORNER_HIDDEN_COINS_4, 10

.HiddenCoins4_12:
	hidden_coins EVENT_GAME_CORNER_HIDDEN_COINS_5, 10

.HiddenCoins9_12:
	hidden_coins EVENT_GAME_CORNER_HIDDEN_COINS_6, 20

.HiddenCoins9_15:
	hidden_coins EVENT_GAME_CORNER_HIDDEN_COINS_7, 10

.HiddenCoins16_14:
	hidden_coins EVENT_GAME_CORNER_HIDDEN_COINS_8, 10

.HiddenCoins10_16:
	hidden_coins EVENT_GAME_CORNER_HIDDEN_COINS_9, 10

.HiddenCoins11_7:
	hidden_coins EVENT_GAME_CORNER_HIDDEN_COINS_10, 20

.HiddenCoins15_8:
	hidden_coins EVENT_GAME_CORNER_HIDDEN_COINS_11, 100

.HiddenCoins12_15:
	hidden_coins EVENT_GAME_CORNER_HIDDEN_COINS_12, 10

.RocketImGuardingThisPosterText:
	text "I'm guarding this"
	line "poster!"
	cont "Go away, or else!"
	done

.RocketBattleEndText:
	text "Dang!"
	done

.RocketAfterBattleText:
	text "Our hideout might"
	line "be discovered! I"
	cont "better tell BOSS!"
	done

.PosterSwitchBehindPosterText:
	text "Hey!"

	para "A switch behind"
	line "the poster!?"
	cont "Let's push it!"
	done

.ClerkDoYouNeedSomeGameCoinsText:
	text "Welcome to ROCKET"
	line "GAME CORNER!"

	para "Do you need some"
	line "game coins?"

	para "It's ¥1000 for 50"
	line "coins. Would you"
	cont "like some?"
	done

.ClerkThanksHereAre50CoinsText:
	text "Thanks! Here are"
	line "your 50 coins!"
	done

.ClerkPleaseComePlaySometimeText:
	text "No? Please come"
	line "play sometime!"
	done

.ClerkCantAffordTheCoinsText:
	text "You can't afford"
	line "the coins!"
	done

.ClerkCoinCaseIsFullText:
	text "Oops! Your COIN"
	line "CASE is full."
	done

.ClerkDontHaveCoinCaseText:
	text "You don't have a"
	line "COIN CASE!"
	done

.FishingGuru1WantToPlayText:
	text "Kid, do you want"
	line "to play?"
	done

.FishingGuru1DontNeedMyCoinsText:
	text "You don't need my"
	line "coins!"
	done

.FishingGuru1WinsComeAndGoText:
	text "Wins seem to come"
	line "and go."
	done

.MiddleAgedMan2WantSomeCoinsText:
	text "What's up? Want"
	line "some coins?"
	done

.MiddleAgedMan2YouHaveLotsOfCoinsText:
	text "You have lots of"
	line "coins!"
	done

.MiddleAgedMan2INeedMoreCoinsText:
	text "Darn! I need more"
	line "coins for the"
	cont "POKéMON I want!"
	done

.FishingGuru2ThrowingMeOffText:
	text "Hey, what? You're"
	line "throwing me off!"
	cont "Here are some"
	cont "coins, shoo!"
	done

.FishingGuru2YouGotYourOwnCoinsText:
	text "You've got your"
	line "own coins!"
	done

.FishingGuru2CloselyWatchTheReelsText:
	text "The trick is to"
	line "watch the reels"
	cont "closely!"
	done
