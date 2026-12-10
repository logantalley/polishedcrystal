ViridianCity_MapScriptHeader:
	def_scene_scripts
	scene_script DoNothingScript, SCENE_VIRIDIANCITY_GRUMPY_OLD_MAN
	scene_script DoNothingScript, SCENE_VIRIDIANCITY_CATCH_DEMO
	scene_script DoNothingScript, SCENE_VIRIDIANCITY_NOOP

	def_callbacks

INCLUDE "data/maps/yellow_warps/ViridianCity.asm"

	def_coord_events
	coord_event 19,  9, SCENE_VIRIDIANCITY_GRUMPY_OLD_MAN, ViridianCityPrivatePropertyScript
	coord_event 19,  9, SCENE_VIRIDIANCITY_CATCH_DEMO, ViridianCityCatchDemoScript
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
	object_event 13, 20, SPRITE_YOUNGSTER, SPRITEMOVEDATA_WANDER, 2, 2, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, ViridianCityYoungster1Text, -1
	object_event 30, 8, SPRITE_GRAMPS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, ViridianCityGamblerScript, -1
	object_event 30, 25, SPRITE_YOUNGSTER, SPRITEMOVEDATA_WANDER, 2, 2, -1, 0, OBJECTTYPE_SCRIPT, 0, ViridianCityYoungster2Script, -1
	object_event 17, 9, SPRITE_LASS, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, ViridianCityGirlScript, -1
	object_event 18, 9, SPRITE_GRAMPS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, ViridianCityPrivatePropertyText, EVENT_HIDE_LYING_OLD_MAN
	object_event 6, 23, SPRITE_FISHER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, ViridianCityFisherScript, -1
	object_event 17, 5, SPRITE_GRAMPS, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 2, -1, 0, OBJECTTYPE_SCRIPT, 0, ViridianCityOldManScript, EVENT_HIDE_OLD_MAN_1
	object_event 18, 9, SPRITE_GRAMPS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, ViridianCityOldMan2Script, EVENT_HIDE_OLD_MAN_2
	cuttree_event 14, 4, -1
	cuttree_event 8, 22, -1

	object_const_def
	const_skip 7
	const VIRIDIANCITY_OLD_MAN2

ViridianCityPrivatePropertyScript:
	showtext ViridianCityPrivatePropertyText
	applyonemovement PLAYER, step_down
	end

ViridianCityCatchDemoScript:
	turnobject VIRIDIANCITY_OLD_MAN2, RIGHT
	turnobject PLAYER, LEFT
	sjumpfwd ViridianCityCatchDemo

ViridianCityOldMan2Script:
	checkevent EVENT_COMPLETED_CATCH_TRAINING
	iftrue_jumptextfaceplayer ViridianCityLosingMyTouchText
	faceplayer
ViridianCityCatchDemo:
	showtext ViridianCityHadMyCoffeeNowText
	setevent EVENT_INITIAL_CATCH_TRAINING ; this demo's ball fails
	scall ViridianCityCatchTutorialScript
	setevent EVENT_COMPLETED_CATCH_TRAINING
	showtext ViridianCityLosingMyTouchText
	readvar VAR_XCOORD
	ifequalfwd 19, .leave
	pikadodge RIGHT ; from his path
	applyonemovement VIRIDIANCITY_OLD_MAN2, step_right ; out of the player's way
.leave
	applymovement VIRIDIANCITY_OLD_MAN2, ViridianCityOldManLeavesMovement
	disappear VIRIDIANCITY_OLD_MAN2 ; reappears as OLD_MAN_1 once you visit the Mart
	setscene SCENE_VIRIDIANCITY_NOOP
	end

ViridianCityOldManScript:
	faceplayer
	opentext
	writetext ViridianCityWantMeToShowYouAgainText
	yesorno
	iffalse_jumpopenedtext ViridianCityNotGoodEnoughForYouText
	writetext ViridianCityWatchCloselyText
	waitbutton
	closetext
	clearevent EVENT_INITIAL_CATCH_TRAINING
	scall ViridianCityCatchTutorialScript
	setevent EVENT_COMPLETED_CATCH_TRAINING_AGAIN
	jumptext ViridianCityYouNeedToWeakenTheTargetText

ViridianCityCatchTutorialScript:
	loadwildmon RATTATA, 5
	catchtutorial BATTLETYPE_TUTORIAL
	end

; Gen 1 opens the gym once the other 7 badges are in.
ViridianCityGymDoorScript:
	checkevent EVENT_VIRIDIAN_GYM_OPEN
	iftruefwd .open
	readvar VAR_BADGES
	ifgreater 6, .unlock
	showtext ViridianCityGymLockedText
	applyonemovement PLAYER, jump_step_down ; over the ledge
.open
	end

.unlock
	setevent EVENT_VIRIDIAN_GYM_OPEN
	end

ViridianCityGamblerScript:
	readvar VAR_BADGES
	ifgreater 6, .returned
	jumptextfaceplayer ViridianCityGymAlwaysClosedText

.returned
	jumptextfaceplayer ViridianCityGymLeaderReturnedText

ViridianCityYoungster2Script:
	faceplayer
	opentext
	writetext ViridianCityYouWantToKnowAboutText
	yesorno
	iffalse_jumpopenedtext ViridianCityOkThenText
	jumpopenedtext ViridianCityCaterpieAndWeedleText

ViridianCityGirlScript:
	checkevent EVENT_GOT_POKEDEX
	iftrue_jumptextfaceplayer ViridianCityWhenIGoShopText
	jumptextfaceplayer ViridianCityHasntHadHisCoffeeYetText

ViridianCityOldManLeavesMovement:
	step_down
	step_down
	step_down
	step_down
	step_down
	step_down
	step_end

ViridianCityYoungster1Text:
	text "Those POKé BALLs"
	line "at your waist!"
	cont "You have POKéMON!"
	para "It's great that"
	line "you can carry and"
	cont "use POKéMON any-"
	cont "time, anywhere!"
	done

ViridianCitySignText:
	text "VIRIDIAN CITY "
	line "The Eternally"
	cont "Green Paradise"
	done

ViridianCityTrainerTips1Text:
	text "TRAINER TIPS"
	para "Catch POKéMON"
	line "and expand your"
	cont "collection!"
	para "The more you have,"
	line "the easier it is"
	cont "to fight!"
	done

ViridianCityTrainerTips2Text:
	text "TRAINER TIPS"
	para "The battle moves"
	line "of POKéMON are"
	cont "limited by their"
	cont "POWER POINTs, PP."
	para "To replenish PP,"
	line "rest your tired"
	cont "POKéMON at a"
	cont "POKéMON CENTER!"
	done

ViridianCityGymSignText:
	text "VIRIDIAN CITY"
	line "POKéMON GYM"
	done

ViridianCityPrivatePropertyText:
	text "You can't go"
	line "through here!"
	para "This is private"
	line "property!"
	done

ViridianCityHadMyCoffeeNowText:
	text "Ahh, I've had my"
	line "coffee now and I"
	cont "feel great!"
	para "Sure, you can go"
	line "through!"
	para "I'm sorry I was"
	line "so rude to you!"
	para "I see you're using"
	line "a POKéDEX."
	para "I'll show you how"
	line "to catch POKéMON"
	cont "as my apology."
	done

ViridianCityLosingMyTouchText:
	text "That didn't work!"
	line "I must be losing"
	cont "my touch."
	para "I've run out of"
	line "POKé BALLs too."
	para "I have to get some"
	line "at POKéMON MART."
	done

ViridianCityWantMeToShowYouAgainText:
	text "Hmm? You want me"
	line "to show you how"
	cont "to catch POKéMON"
	cont "again?"
	done

ViridianCityWatchCloselyText:
	text "Dandy! Watch what"
	line "I do closely now!"
	done

ViridianCityNotGoodEnoughForYouText:
	text "Oh... I'm not good"
	line "enough for you."
	done

ViridianCityYouNeedToWeakenTheTargetText:
	text "First, you need"
	line "to weaken the"
	cont "target POKéMON."
	done

ViridianCityGymLockedText:
	text "The GYM's doors"
	line "are locked..."
	done

ViridianCityGymAlwaysClosedText:
	text "This POKéMON GYM"
	line "is always closed."
	para "I wonder who the"
	line "LEADER is?"
	done

ViridianCityGymLeaderReturnedText:
	text "VIRIDIAN GYM's"
	line "LEADER returned!"
	done

ViridianCityYouWantToKnowAboutText:
	text "You want to know"
	line "about the 2 kinds"
	cont "of caterpillar"
	cont "POKéMON?"
	done

ViridianCityOkThenText:
	text "Oh, OK then!"
	done

ViridianCityCaterpieAndWeedleText:
	text "CATERPIE has no"
	line "poison, but"
	cont "WEEDLE does."
	para "Watch out for its"
	line "POISON STING!"
	done

ViridianCityWhenIGoShopText:
	text "When I go shop in"
	line "PEWTER CITY, I"
	cont "have to take the"
	cont "winding trail in"
	cont "VIRIDIAN FOREST."
	done

ViridianCityHasntHadHisCoffeeYetText:
	text "Oh Grandpa! Don't"
	line "be so mean!"
	cont "He hasn't had his"
	cont "coffee yet."
	done

ViridianCityFisherScript:
	gift_item EVENT_GOT_TM42, tmhm, TM_SHADOW_BALL, ViridianCityFisherOfferText, ViridianCityFisherText, 0

ViridianCityFisherOfferText:
	text "Yawn!"
	line "I must have dozed"
	cont "off in the sun."

	para "I had this dream"
	line "about a DROWZEE"
	cont "eating my dream."
	cont "What's this?"
	cont "Where did this TM"
	cont "come from?"

	para "This is spooky!"
	line "Here, you can"
	cont "have this TM."
	done

ViridianCityFisherText:
	text "TM42 contains"
	line "DREAM EATER..."
	cont "...Snore..."
	done
