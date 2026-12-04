; yellow-import: generated sha1 3a117bf74e9444d2a2643a05088900a301cd2702 (edit freely; any edit keeps --apply from overwriting it)
; TODO(yellow): scripted — 56 item(s); see utils/yellow/README.md
GameCorner_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event 15, 17, CELADON_CITY, 8
	warp_event 16, 17, CELADON_CITY, 8
	warp_event 17,  4, ROCKET_HIDEOUT_B1F, 2

	def_coord_events

	def_bg_events
	bg_event  9,  4, BGEVENT_READ, GameCornerPosterScript
	bg_event 18, 15, BGEVENT_READ, GameCornerHiddenStartSlotMachineScript
	bg_event 18, 14, BGEVENT_READ, GameCornerHiddenStartSlotMachine_2Script
	bg_event 18, 13, BGEVENT_READ, GameCornerHiddenStartSlotMachine_3Script
	bg_event 18, 12, BGEVENT_READ, GameCornerHiddenStartSlotMachine_4Script
	bg_event 18, 11, BGEVENT_READ, GameCornerHiddenStartSlotMachine_5Script
	bg_event 18, 10, BGEVENT_READ, GameCornerHiddenStartSlotMachine_6Script
	bg_event 13, 10, BGEVENT_READ, GameCornerHiddenStartSlotMachine_7Script
	bg_event 13, 11, BGEVENT_READ, GameCornerHiddenStartSlotMachine_8Script
	bg_event 13, 12, BGEVENT_READ, GameCornerHiddenStartSlotMachine_9Script
	bg_event 13, 13, BGEVENT_READ, GameCornerHiddenStartSlotMachine_10Script
	bg_event 13, 14, BGEVENT_READ, GameCornerHiddenStartSlotMachine_11Script
	bg_event 13, 15, BGEVENT_READ, GameCornerHiddenStartSlotMachine_12Script
	bg_event 12, 15, BGEVENT_READ, GameCornerHiddenStartSlotMachine_13Script
	bg_event 12, 14, BGEVENT_READ, GameCornerHiddenStartSlotMachine_14Script
	bg_event 12, 13, BGEVENT_READ, GameCornerHiddenStartSlotMachine_15Script
	bg_event 12, 12, BGEVENT_READ, GameCornerHiddenStartSlotMachine_16Script
	bg_event 12, 11, BGEVENT_READ, GameCornerHiddenStartSlotMachine_17Script
	bg_event 12, 10, BGEVENT_READ, GameCornerHiddenStartSlotMachine_18Script
	bg_event  7, 10, BGEVENT_READ, GameCornerHiddenStartSlotMachine_19Script
	bg_event  7, 11, BGEVENT_READ, GameCornerHiddenStartSlotMachine_20Script
	bg_event  7, 12, BGEVENT_READ, GameCornerHiddenStartSlotMachine_21Script
	bg_event  7, 13, BGEVENT_READ, GameCornerHiddenStartSlotMachine_22Script
	bg_event  7, 14, BGEVENT_READ, GameCornerHiddenStartSlotMachine_23Script
	bg_event  7, 15, BGEVENT_READ, GameCornerHiddenStartSlotMachine_24Script
	bg_event  6, 15, BGEVENT_READ, GameCornerHiddenStartSlotMachine_25Script
	bg_event  6, 14, BGEVENT_READ, GameCornerHiddenStartSlotMachine_26Script
	bg_event  6, 13, BGEVENT_READ, GameCornerHiddenStartSlotMachine_27Script
	bg_event  6, 12, BGEVENT_READ, GameCornerHiddenStartSlotMachine_28Script
	bg_event  6, 11, BGEVENT_READ, GameCornerHiddenStartSlotMachine_29Script
	bg_event  6, 10, BGEVENT_READ, GameCornerHiddenStartSlotMachine_30Script
	bg_event  1, 10, BGEVENT_READ, GameCornerHiddenStartSlotMachine_31Script
	bg_event  1, 11, BGEVENT_READ, GameCornerHiddenStartSlotMachine_32Script
	bg_event  1, 12, BGEVENT_READ, GameCornerHiddenStartSlotMachine_33Script
	bg_event  1, 13, BGEVENT_READ, GameCornerHiddenStartSlotMachine_34Script
	bg_event  1, 14, BGEVENT_READ, GameCornerHiddenStartSlotMachine_35Script
	bg_event  1, 15, BGEVENT_READ, GameCornerHiddenStartSlotMachine_36Script
	bg_event  0,  8, BGEVENT_READ, GameCornerHiddenHiddenCoinsScript
	bg_event  1, 16, BGEVENT_READ, GameCornerHiddenHiddenCoins_2Script
	bg_event  3, 11, BGEVENT_READ, GameCornerHiddenHiddenCoins_3Script
	bg_event  3, 14, BGEVENT_READ, GameCornerHiddenHiddenCoins_4Script
	bg_event  4, 12, BGEVENT_READ, GameCornerHiddenHiddenCoins_5Script
	bg_event  9, 12, BGEVENT_READ, GameCornerHiddenHiddenCoins_6Script
	bg_event  9, 15, BGEVENT_READ, GameCornerHiddenHiddenCoins_7Script
	bg_event 16, 14, BGEVENT_READ, GameCornerHiddenHiddenCoins_8Script
	bg_event 10, 16, BGEVENT_READ, GameCornerHiddenHiddenCoins_9Script
	bg_event 11,  7, BGEVENT_READ, GameCornerHiddenHiddenCoins_10Script
	bg_event 15,  8, BGEVENT_READ, GameCornerHiddenHiddenCoins_11Script
	bg_event 12, 15, BGEVENT_READ, GameCornerHiddenHiddenCoins_12Script

	def_object_events
	object_event  2,  6, SPRITE_BEAUTY, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, GameCornerBeauty1Text, -1
	object_event  5,  6, SPRITE_CLERK, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, GameCornerClerkDoYouNeedSomeGameCoinsText, -1
	object_event  2, 10, SPRITE_POKEFAN_M, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, GameCornerMiddleAgedMan1Text, -1
	object_event  2, 13, SPRITE_BEAUTY, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, GameCornerBeauty2Text, -1
	object_event  5, 11, SPRITE_FISHING_GURU, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, GameCornerFishingGuru1WantToPlayText, -1
	object_event  8, 11, SPRITE_MATRON, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, GameCornerMiddleAgedWomanText, -1
	object_event  8, 14, SPRITE_GYM_GUY, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, GameCornerGymGuideTodoText, -1
	object_event 11, 15, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, GameCornerGamblerText, -1
	object_event 14, 11, SPRITE_POKEFAN_M, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, GameCornerMiddleAgedMan2WantSomeCoinsText, -1
	object_event 17, 13, SPRITE_FISHING_GURU, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, GameCornerFishingGuru2ThrowingMeOffText, -1
	object_event  9,  5, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, GameCornerRocketScript, EVENT_TOGGLE_GAME_CORNER_ROCKET ; trainer GRUNTM, GRUNTM_DOUG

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

; yellow: GameCorner_Script also calls: GameCornerSelectLuckySlotMachine, GameCornerSetRocketHideoutDoorTile

GameCornerRocketScript:
; TODO(yellow): scripted in Yellow (GameCornerRocketText): text .ImGuardingThisPosterText; text .BattleEndText; call SaveEndBattleTextPointers; call EngageMapTrainer; call InitBattleEnemyParameters; text _GameCornerRocketImGuardingThisPosterText; text _GameCornerRocketBattleEnd…
	jumptext GameCornerRocketImGuardingThisPosterText

GameCornerPosterScript:
; TODO(yellow): scripted in Yellow (GameCornerPosterText): text .SwitchBehindPosterText; call WaitForSoundToFinish; call PlaySound; sets EVENT_FOUND_ROCKET_HIDEOUT; predef ReplaceTileBlock; text _GameCornerPosterSwitchBehindPosterText
	jumptext GameCornerPosterSwitchBehindPosterText

GameCornerHiddenStartSlotMachineScript:
; TODO(yellow): hidden event StartSlotMachine, ANY_FACING
	end

GameCornerHiddenStartSlotMachine_2Script:
; TODO(yellow): hidden event StartSlotMachine, ANY_FACING
	end

GameCornerHiddenStartSlotMachine_3Script:
; TODO(yellow): hidden event StartSlotMachine, ANY_FACING
	end

GameCornerHiddenStartSlotMachine_4Script:
; TODO(yellow): hidden event StartSlotMachine, ANY_FACING
	end

GameCornerHiddenStartSlotMachine_5Script:
; TODO(yellow): hidden event StartSlotMachine, ANY_FACING
	end

GameCornerHiddenStartSlotMachine_6Script:
; TODO(yellow): hidden event StartSlotMachine, SLOTS_SOMEONESKEYS
	end

GameCornerHiddenStartSlotMachine_7Script:
; TODO(yellow): hidden event StartSlotMachine, ANY_FACING
	end

GameCornerHiddenStartSlotMachine_8Script:
; TODO(yellow): hidden event StartSlotMachine, ANY_FACING
	end

GameCornerHiddenStartSlotMachine_9Script:
; TODO(yellow): hidden event StartSlotMachine, SLOTS_OUTTOLUNCH
	end

GameCornerHiddenStartSlotMachine_10Script:
; TODO(yellow): hidden event StartSlotMachine, ANY_FACING
	end

GameCornerHiddenStartSlotMachine_11Script:
; TODO(yellow): hidden event StartSlotMachine, ANY_FACING
	end

GameCornerHiddenStartSlotMachine_12Script:
; TODO(yellow): hidden event StartSlotMachine, ANY_FACING
	end

GameCornerHiddenStartSlotMachine_13Script:
; TODO(yellow): hidden event StartSlotMachine, ANY_FACING
	end

GameCornerHiddenStartSlotMachine_14Script:
; TODO(yellow): hidden event StartSlotMachine, ANY_FACING
	end

GameCornerHiddenStartSlotMachine_15Script:
; TODO(yellow): hidden event StartSlotMachine, ANY_FACING
	end

GameCornerHiddenStartSlotMachine_16Script:
; TODO(yellow): hidden event StartSlotMachine, ANY_FACING
	end

GameCornerHiddenStartSlotMachine_17Script:
; TODO(yellow): hidden event StartSlotMachine, ANY_FACING
	end

GameCornerHiddenStartSlotMachine_18Script:
; TODO(yellow): hidden event StartSlotMachine, ANY_FACING
	end

GameCornerHiddenStartSlotMachine_19Script:
; TODO(yellow): hidden event StartSlotMachine, ANY_FACING
	end

GameCornerHiddenStartSlotMachine_20Script:
; TODO(yellow): hidden event StartSlotMachine, ANY_FACING
	end

GameCornerHiddenStartSlotMachine_21Script:
; TODO(yellow): hidden event StartSlotMachine, ANY_FACING
	end

GameCornerHiddenStartSlotMachine_22Script:
; TODO(yellow): hidden event StartSlotMachine, ANY_FACING
	end

GameCornerHiddenStartSlotMachine_23Script:
; TODO(yellow): hidden event StartSlotMachine, ANY_FACING
	end

GameCornerHiddenStartSlotMachine_24Script:
; TODO(yellow): hidden event StartSlotMachine, ANY_FACING
	end

GameCornerHiddenStartSlotMachine_25Script:
; TODO(yellow): hidden event StartSlotMachine, ANY_FACING
	end

GameCornerHiddenStartSlotMachine_26Script:
; TODO(yellow): hidden event StartSlotMachine, ANY_FACING
	end

GameCornerHiddenStartSlotMachine_27Script:
; TODO(yellow): hidden event StartSlotMachine, ANY_FACING
	end

GameCornerHiddenStartSlotMachine_28Script:
; TODO(yellow): hidden event StartSlotMachine, SLOTS_OUTOFORDER
	end

GameCornerHiddenStartSlotMachine_29Script:
; TODO(yellow): hidden event StartSlotMachine, ANY_FACING
	end

GameCornerHiddenStartSlotMachine_30Script:
; TODO(yellow): hidden event StartSlotMachine, ANY_FACING
	end

GameCornerHiddenStartSlotMachine_31Script:
; TODO(yellow): hidden event StartSlotMachine, ANY_FACING
	end

GameCornerHiddenStartSlotMachine_32Script:
; TODO(yellow): hidden event StartSlotMachine, ANY_FACING
	end

GameCornerHiddenStartSlotMachine_33Script:
; TODO(yellow): hidden event StartSlotMachine, ANY_FACING
	end

GameCornerHiddenStartSlotMachine_34Script:
; TODO(yellow): hidden event StartSlotMachine, ANY_FACING
	end

GameCornerHiddenStartSlotMachine_35Script:
; TODO(yellow): hidden event StartSlotMachine, ANY_FACING
	end

GameCornerHiddenStartSlotMachine_36Script:
; TODO(yellow): hidden event StartSlotMachine, ANY_FACING
	end

GameCornerHiddenHiddenCoinsScript:
; TODO(yellow): hidden event HiddenCoins, COIN+10
	end

GameCornerHiddenHiddenCoins_2Script:
; TODO(yellow): hidden event HiddenCoins, COIN+10
	end

GameCornerHiddenHiddenCoins_3Script:
; TODO(yellow): hidden event HiddenCoins, COIN+20
	end

GameCornerHiddenHiddenCoins_4Script:
; TODO(yellow): hidden event HiddenCoins, COIN+10
	end

GameCornerHiddenHiddenCoins_5Script:
; TODO(yellow): hidden event HiddenCoins, COIN+10
	end

GameCornerHiddenHiddenCoins_6Script:
; TODO(yellow): hidden event HiddenCoins, COIN+20
	end

GameCornerHiddenHiddenCoins_7Script:
; TODO(yellow): hidden event HiddenCoins, COIN+10
	end

GameCornerHiddenHiddenCoins_8Script:
; TODO(yellow): hidden event HiddenCoins, COIN+10
	end

GameCornerHiddenHiddenCoins_9Script:
; TODO(yellow): hidden event HiddenCoins, COIN+10
	end

GameCornerHiddenHiddenCoins_10Script:
; TODO(yellow): hidden event HiddenCoins, COIN+40
	end

GameCornerHiddenHiddenCoins_11Script:
; TODO(yellow): hidden event HiddenCoins, COIN+100
	end

GameCornerHiddenHiddenCoins_12Script:
; TODO(yellow): hidden event HiddenCoins, COIN+10
	end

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
	prompt

GameCornerMiddleAgedWomanText:
	text "I'm having a"
	line "wonderful time!"
	done

GameCornerGymGuideTodoText:
	; TODO(yellow): placeholder; checks EVENT_BEAT_ERIKA; text GameCornerGymGuideChampInMakingText; text GameCornerGymGuideTheyOfferRarePokemonText
	text "…"
	done

GameCornerGamblerText:
	text "Games are scary!"
	line "It's so easy to"
	cont "get hooked!"
	done

GameCornerMiddleAgedMan2WantSomeCoinsText:
	text "What's up? Want"
	line "some coins?"
	prompt

GameCornerFishingGuru2ThrowingMeOffText:
	text "Hey, what? You're"
	line "throwing me off!"
	cont "Here are some"
	cont "coins, shoo!"
	prompt

GameCornerRocketImGuardingThisPosterText:
	text "I'm guarding this"
	line "poster!"
	cont "Go away, or else!"
	done

GameCornerPosterSwitchBehindPosterText:
	text "Hey!"

	para "A switch behind"
	line "the poster!?"
	cont "Let's push it!@"
	text_end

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
	line "10 coins!@"
	text_end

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
	line "20 coins!@"
	text_end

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
	line "20 coins!@"
	text_end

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
	prompt

GameCornerRocketAfterBattleText:
	text "Our hideout might"
	line "be discovered! I"
	cont "better tell Boss!"
	done

GameCornerOopsForgotCoinCaseText:
	text "Oops! Forgot the"
	line "Coin Case!"
	done
