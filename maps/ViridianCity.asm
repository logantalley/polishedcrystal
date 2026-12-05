ViridianCity_MapScriptHeader:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_TILES, ViridianCityCutTreeCallback
	callback MAPCALLBACK_NEWMAP, ViridianCityFlyPoint

	def_warp_events
	warp_event 23, 25, VIRIDIAN_POKECENTER, 1
	warp_event 29, 19, VIRIDIAN_MART, 1
	warp_event 21, 15, VIRIDIAN_SCHOOL_HOUSE, 1
	warp_event 21,  9, VIRIDIAN_NICKNAME_HOUSE, 1
	warp_event 32,  7, VIRIDIAN_GYM, 1

	def_coord_events
	coord_event 19,  9, SCENE_VIRIDIANCITY_DEFAULT, ViridianCitySleepyOldManBlocksScript
	coord_event 19,  9, SCENE_VIRIDIANCITY_AFTER_POKEDEX, ViridianCityOldManWaitingScript
	coord_event 32,  8, SCENE_ALWAYS, ViridianCityGymDoorScript

	def_bg_events
	bg_event 17, 17, BGEVENT_JUMPTEXT, ViridianCitySignText
	bg_event 19,  1, BGEVENT_JUMPTEXT, ViridianCityTrainerTips1Text
	bg_event 21, 29, BGEVENT_JUMPTEXT, ViridianCityTrainerTips2Text
	bg_event 30, 19, BGEVENT_JUMPSTD, martsign
	bg_event 24, 25, BGEVENT_JUMPSTD, pokecentersign
	bg_event 27,  7, BGEVENT_JUMPTEXT, ViridianCityGymSignText
	bg_event 14,  4, BGEVENT_ITEM + POTION, EVENT_VIRIDIAN_CITY_HIDDEN_POTION

	def_object_events
	object_event 13, 20, SPRITE_YOUNGSTER, SPRITEMOVEDATA_WANDER, 1, 1, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, ViridianCityYoungster1Text, -1
	object_event 30,  8, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, ViridianCityGambler1Script, -1
	object_event 30, 25, SPRITE_YOUNGSTER, SPRITEMOVEDATA_WANDER, 1, 1, -1, 0, OBJECTTYPE_SCRIPT, 0, ViridianCityYoungster2Script, -1
	object_event 17,  9, SPRITE_LASS, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, ViridianCityGirlScript, -1
	object_event 18,  9, SPRITE_GAMBLER_ASLEEP, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptext, ViridianCityOldManSleepyPrivatePropertyText, EVENT_TOGGLE_LYING_OLD_MAN
	object_event  6, 23, SPRITE_FISHER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, ViridianCityFisherScript, -1
	object_event 17,  5, SPRITE_GENTLEMAN, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 1, -1, 0, OBJECTTYPE_SCRIPT, 0, ViridianCityOldManScript, EVENT_TOGGLE_OLD_MAN_1
	object_event 18,  9, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, ViridianCityOldMan2Script, EVENT_TOGGLE_OLD_MAN_2
	cuttree_event 14,  4, -1
	cuttree_event  8, 22, -1

	object_const_def
	const VIRIDIANCITY_YOUNGSTER1
	const VIRIDIANCITY_GAMBLER1
	const VIRIDIANCITY_YOUNGSTER2
	const VIRIDIANCITY_GIRL
	const VIRIDIANCITY_OLD_MAN_SLEEPY
	const VIRIDIANCITY_FISHER
	const VIRIDIANCITY_OLD_MAN
	const VIRIDIANCITY_OLD_MAN2
	const VIRIDIANCITY_CUT_TREE1
	const VIRIDIANCITY_CUT_TREE2

ViridianCityFlyPoint:
	setflag ENGINE_FLYPOINT_VIRIDIAN
	endcallback

ViridianCitySleepyOldManBlocksScript:
	showtext ViridianCityOldManSleepyPrivatePropertyText
	applyonemovement PLAYER, step_down
	end

ViridianCityGymDoorScript:
	checkevent EVENT_VIRIDIAN_GYM_OPEN
	iftruefwd .done
	; Yellow: the gym opens once you hold the other seven badges
	readvar VAR_BADGES
	ifgreater 6, .open
	showtext ViridianCityGymLockedText
	applyonemovement PLAYER, step_down
.done
	end

.open
	setevent EVENT_VIRIDIAN_GYM_OPEN
	end

ViridianCityOldManWaitingScript:
	checkevent EVENT_COMPLETED_CATCH_TRAINING
	iftruefwd .done
	turnobject VIRIDIANCITY_OLD_MAN2, RIGHT
	turnobject PLAYER, LEFT
	sjumpfwd ViridianCityOldManInitialTrainingScript
.done
	end

ViridianCityOldMan2Script:
	faceplayer
	checkevent EVENT_COMPLETED_CATCH_TRAINING
	iftrue_jumptext ViridianCityOldManLosingMyTouchText
ViridianCityOldManInitialTrainingScript:
	showtext ViridianCityOldManHadMyCoffeeNowText
	scall ViridianCityOldManCatchDemoScript
	setevent EVENT_COMPLETED_CATCH_TRAINING
	showtext ViridianCityOldManLosingMyTouchText
	; Yellow moves the following Pikachu out of the way here
	special PikachuFollowerHide
	readvar VAR_XCOORD
	ifequalfwd 19, .walk_down
	applyonemovement VIRIDIANCITY_OLD_MAN2, step_right
.walk_down
	applymovement VIRIDIANCITY_OLD_MAN2, ViridianCityOldManLeavesMovement
	disappear VIRIDIANCITY_OLD_MAN2
	end

ViridianCityOldManScript:
	faceplayer
	opentext
	writetext ViridianCityOldManWantMeToShowYouAgainText
	yesorno
	iffalse_jumpopenedtext ViridianCityOldManNotGoodEnoughForYouText
	writetext ViridianCityOldManWatchCloselyText
	waitbutton
	closetext
	scall ViridianCityOldManCatchDemoScript
	setevent EVENT_COMPLETED_CATCH_TRAINING_AGAIN
	jumptext ViridianCityOldManYouNeedToWeakenTheTargetText

; Yellow's BATTLE_TYPE_OLD_MAN demo (the old man throws a ball at a wild
; Rattata and misses) as a cutscene
ViridianCityOldManCatchDemoScript:
	pause 15
	pokepic RATTATA
	cry RATTATA
	waitsfx
	pause 30
	closepokepic
	showtext ViridianCityWildRattataAppearedText
	opentext
	writetext ViridianCityOldManUsedPokeBallText
	playsound SFX_THROW_BALL
	waitsfx
	playsound SFX_BALL_POOF
	waitsfx
	writetext ViridianCityRattataBrokeFreeText
	waitbutton
	closetext
	end

ViridianCityOldManLeavesMovement:
	step_down
	step_down
	step_down
	step_down
	step_down
	step_down
	step_end

ViridianCityGambler1Script:
	readvar VAR_BADGES
	ifgreater 6, .returned
	checkevent EVENT_BEAT_VIRIDIAN_GYM_GIOVANNI
	iftruefwd .returned
	jumptextfaceplayer ViridianCityGambler1GymAlwaysClosedText

.returned
	jumptextfaceplayer ViridianCityGambler1GymLeaderReturnedText

ViridianCityYoungster2Script:
	faceplayer
	opentext
	writetext ViridianCityYoungster2YouWantToKnowAboutText
	yesorno
	iffalse_jumpopenedtext ViridianCityYoungster2OkThenText
	jumpopenedtext ViridianCityYoungster2CaterpieAndWeedleDescriptionText

ViridianCityGirlScript:
	checkevent EVENT_GOT_POKEDEX
	iftrue_jumptextfaceplayer ViridianCityGirlWhenIGoShopText
	jumptextfaceplayer ViridianCityGirlHasntHadHisCoffeeYetText

ViridianCityFisherScript:
	faceplayer
	checkevent EVENT_GOT_TM42
	iftrue_jumptext ViridianCityFisherTM42ExplanationText
	opentext
	writetext ViridianCityFisherYouCanHaveThisText
	; Yellow TM42 Dream Eater -> PC TM Shadow Ball (item_map.json)
	verbosegivetmhm TM_SHADOW_BALL
	setevent EVENT_GOT_TM42
	jumpopenedtext ViridianCityFisherTM42ExplanationText

ViridianCityWildRattataAppearedText:
	text "Wild Rattata"
	line "appeared!"
	done

ViridianCityOldManUsedPokeBallText:
	text "Old Man used"
	line "# Ball!"
	done

ViridianCityRattataBrokeFreeText:
	text "Darn! The #mon"
	line "broke free!"
	done

ViridianCityYoungster1Text:
	text "Those # BALLs"
	line "at your waist!"
	cont "You have #mon!"

	para "It's great that"
	line "you can carry and"
	cont "use #mon any-"
	cont "time, anywhere!"
	done

ViridianCityGambler1GymAlwaysClosedText:
	text "This #mon Gym"
	line "is always closed."

	para "I wonder who the"
	line "Leader is?"
	done

ViridianCityYoungster2YouWantToKnowAboutText:
	text "You want to know"
	line "about the 2 kinds"
	cont "of caterpillar"
	cont "#mon?"
	done

ViridianCityGirlHasntHadHisCoffeeYetText:
	text "Oh Grandpa! Don't"
	line "be so mean!"
	cont "He hasn't had his"
	cont "coffee yet."
	done

ViridianCityOldManSleepyPrivatePropertyText:
	text "You can't go"
	line "through here!"

	para "This is private"
	line "property!"
	done

ViridianCityFisherYouCanHaveThisText:
	text "Yawn!"
	line "I must have dozed"
	cont "off in the sun."

	para "I had this dream"
	line "about a Drowzee"
	cont "eating my dream."
	cont "What's this?"
	cont "Where did this TM"
	cont "come from?"

	para "This is spooky!"
	line "Here, you can"
	cont "have this TM."
	prompt

ViridianCityOldManWantMeToShowYouAgainText:
	text "Hmm? You want me"
	line "to show you how"
	cont "to catch #mon"
	cont "again?"
	done

ViridianCityOldManHadMyCoffeeNowText:
	text "Ahh, I've had my"
	line "coffee now and I"
	cont "feel great!"

	para "Sure, you can go"
	line "through!"

	para "I'm sorry I was"
	line "so rude to you!"

	para "I see you're using"
	line "a #Dex."

	para "I'll show you how"
	line "to catch #mon"
	cont "as my apology."
	done

ViridianCitySignText:
	text "Viridian City "
	line "The Eternally"
	cont "Green Paradise"
	done

ViridianCityTrainerTips1Text:
	text "Trainer Tips"

	para "Catch #mon"
	line "and expand your"
	cont "collection!"

	para "The more you have,"
	line "the easier it is"
	cont "to fight!"
	done

ViridianCityTrainerTips2Text:
	text "Trainer Tips"

	para "The battle moves"
	line "of #mon are"
	cont "limited by their"
	cont "Power POINTs, PP."

	para "To replenish PP,"
	line "rest your tired"
	cont "#mon at a"
	cont "#mon Center!"
	done

ViridianCityGymSignText:
	text "Viridian City"
	line "#mon Gym"
	done

ViridianCityOldManYouNeedToWeakenTheTargetText:
	text "First, you need"
	line "to weaken the"
	cont "target #mon."
	done

ViridianCityOldManLosingMyTouchText:
	text "That didn't work!"
	line "I must be losing"
	cont "my touch."

	para "I've run out of"
	line "# BALLs too."

	para "I have to get some"
	line "at #mon Mart."
	done

ViridianCityGambler1GymLeaderReturnedText:
	text "Viridian Gym's"
	line "Leader returned!"
	done

ViridianCityYoungster2OkThenText:
	text "Oh, OK then!"
	done

ViridianCityYoungster2CaterpieAndWeedleDescriptionText:
	text "Caterpie has no"
	line "poison, but"
	cont "Weedle does."

	para "Watch out for its"
	line "Poison Sting!"
	done

ViridianCityGirlWhenIGoShopText:
	text "When I go shop in"
	line "Pewter City, I"
	cont "have to take the"
	cont "winding trail in"
	cont "Viridian Forest."
	done

ViridianCityFisherTM42ExplanationText:
	text "That TM contains"
	line "Shadow Ball..."
	cont "...Snore..."
	done

ViridianCityOldManWatchCloselyText:
	text "Dandy! Watch what"
	line "I do closely now!"
	done

ViridianCityOldManNotGoodEnoughForYouText:
	text "Oh... I'm not good"
	line "enough for you."
	done

ViridianCityGymLockedText:
	text "The Gym's doors"
	line "are locked..."
	done

ViridianCityCutTreeCallback:
	; Yellow swaps the cut tree's block; PC puts a cut tree object on the cut block
	changeblock 14,  4, $6f
	changeblock  8, 22, $6f
	endcallback
