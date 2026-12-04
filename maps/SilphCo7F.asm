SilphCo7F_MapScriptHeader:
	def_scene_scripts
	scene_const SCENE_SILPHCO7F_RIVAL
	scene_const SCENE_SILPHCO7F_NOOP

	def_callbacks
	callback MAPCALLBACK_TILES, SilphCo7FCardKeyDoorsCallback

	def_warp_events
	warp_event 16,  0, SILPH_CO_8F, 2
	warp_event 22,  0, SILPH_CO_6F, 1
	warp_event 18,  0, SILPH_CO_ELEVATOR, 1
	warp_event  5,  7, SILPH_CO_11F, 4
	warp_event  5,  3, SILPH_CO_3F, 9
	warp_event 21, 15, SILPH_CO_5F, 4

	def_coord_events
	coord_event  3,  2, SCENE_SILPHCO7F_RIVAL, SilphCo7FRivalEncounter1Script
	coord_event  3,  3, SCENE_SILPHCO7F_RIVAL, SilphCo7FRivalEncounter2Script

	def_bg_events
	bg_event 10,  6, BGEVENT_IFNOTSET, SilphCo7FDoor1Script
	bg_event 11,  6, BGEVENT_IFNOTSET, SilphCo7FDoor1Script
	bg_event 20,  4, BGEVENT_IFNOTSET, SilphCo7FDoor2Script
	bg_event 21,  4, BGEVENT_IFNOTSET, SilphCo7FDoor2Script
	bg_event 20, 12, BGEVENT_IFNOTSET, SilphCo7FDoor3Script
	bg_event 21, 12, BGEVENT_IFNOTSET, SilphCo7FDoor3Script

	def_object_events
	object_event  1,  5, SPRITE_SILPH_EMPLOYEE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, SilphCo7FSilphWorkerM1Script, -1
	object_event 13, 13, SPRITE_SILPH_EMPLOYEE, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, SilphCo7FSilphWorkerM2AfterTheMasterBallScript, -1
	object_event  7, 10, SPRITE_SILPH_EMPLOYEE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, SilphCo7FSilphWorkerM3ItWouldBeBadScript, -1
	object_event 10,  8, SPRITE_TEACHER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, SilphCo7FSilphWorkerM4ItsReallyDangerousHereScript, -1
	object_event 13,  1, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, GenericTrainerSilphCo7FRocket1, EVENT_TOGGLE_SILPH_CO_7F_1
	object_event  2, 13, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerSilphCo7FScientist, EVENT_TOGGLE_SILPH_CO_7F_2
	object_event 20,  2, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerSilphCo7FRocket2, EVENT_TOGGLE_SILPH_CO_7F_3
	object_event 19, 14, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, GenericTrainerSilphCo7FRocket3, EVENT_TOGGLE_SILPH_CO_7F_4
	object_event  3,  7, SPRITE_BLUE, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, SilphCo7FRivalScript, EVENT_TOGGLE_SILPH_CO_7F_RIVAL
	itemball_event  1,  9, CALCIUM, 1, EVENT_SILPH_CO_7F_CALCIUM
	tmhmball_event 24, 11, TM_SWORDS_DANCE, EVENT_SILPH_CO_7F_TM_SWORDS_DANCE

	object_const_def
	const SILPHCO7F_SILPH_WORKER_M1
	const SILPHCO7F_SILPH_WORKER_M2
	const SILPHCO7F_SILPH_WORKER_M3
	const SILPHCO7F_SILPH_WORKER_M4
	const SILPHCO7F_ROCKET1
	const SILPHCO7F_SCIENTIST
	const SILPHCO7F_ROCKET2
	const SILPHCO7F_ROCKET3
	const SILPHCO7F_RIVAL
	const SILPHCO7F_CALCIUM
	const SILPHCO7F_TM_SWORDS_DANCE

SilphCo7FRivalScript:
	jumptextfaceplayer SilphCo7FRivalText

SilphCo7FRivalEncounter1Script:
	scall SilphCo7FRivalComesUpScript
	applymovement SILPHCO7F_RIVAL, SilphCo7FRivalUp4Movement
	scall SilphCo7FRivalBattleScript
	applymovement SILPHCO7F_RIVAL, SilphCo7FRivalExitRightMovement
	sjumpfwd SilphCo7FRivalLeavesScript

SilphCo7FRivalEncounter2Script:
	scall SilphCo7FRivalComesUpScript
	applymovement SILPHCO7F_RIVAL, SilphCo7FRivalUp3Movement
	scall SilphCo7FRivalBattleScript
	applymovement SILPHCO7F_RIVAL, SilphCo7FRivalWalkAroundPlayerMovement
SilphCo7FRivalLeavesScript:
	disappear SILPHCO7F_RIVAL
	setscene SCENE_SILPHCO7F_NOOP
	playmapmusic
	end

SilphCo7FRivalComesUpScript:
	turnobject PLAYER, DOWN
	playmusic MUSIC_LOOK_RIVAL_RBY
	showtext SilphCo7FRivalText
	end

SilphCo7FRivalBattleScript:
	showtext SilphCo7FRivalWaitedHereText
	setlasttalked SILPHCO7F_RIVAL
	winlosstext SilphCo7FRivalDefeatedText, SilphCo7FRivalVictoryText
	; Yellow: OPP_RIVAL2, wTrainerNo = 4 + wRivalStarter
	; TODO(yellow): define YELLOW_RIVAL_STARTER once wRivalStarter exists (area 1)
IF DEF(YELLOW_RIVAL_STARTER)
	readmem wRivalStarter
	ifequalfwd 2, .flareon
	ifequalfwd 3, .vaporeon
ENDC
	loadtrainer BLUE_RIVAL2, RIVAL2_SILPH_JOLTEON
IF DEF(YELLOW_RIVAL_STARTER)
	sjumpfwd .battle
.flareon
	loadtrainer BLUE_RIVAL2, RIVAL2_SILPH_FLAREON
	sjumpfwd .battle
.vaporeon
	loadtrainer BLUE_RIVAL2, RIVAL2_SILPH_VAPOREON
.battle
ENDC
	startbattle
	dontrestartmapmusic
	reloadmapafterbattle
	setevent EVENT_BEAT_SILPH_CO_RIVAL
	turnobject PLAYER, DOWN
	turnobject SILPHCO7F_RIVAL, UP
	playmusic MUSIC_LOOK_RIVAL_ALT_START_RBY
	showtext SilphCo7FRivalGoodLuckToYouText
	end

SilphCo7FRivalUp4Movement:
	step_up
SilphCo7FRivalUp3Movement:
	step_up
	step_up
	step_up
	step_end

SilphCo7FRivalExitRightMovement:
	step_right
	step_right
	step_end

SilphCo7FRivalWalkAroundPlayerMovement:
	step_left
	step_up
	step_up
	step_right
	step_right
	step_right
	step_down
	step_end

SilphCo7FSilphWorkerM1Script:
	checkevent EVENT_GOT_LAPRAS
	iffalsefwd .GiveLapras
	checkevent EVENT_BEAT_SILPH_CO_GIOVANNI
	iftrue_jumptextfaceplayer SilphCo7FSilphWorkerM1SavedText
	jumptextfaceplayer SilphCo7FSilphWorkerM1IsOurPresidentOkText

.GiveLapras:
	faceplayer
	opentext
	writetext SilphCo7FSilphWorkerM1HaveThisPokemonText
	givepoke LAPRAS, 15
	iffalse_endtext
	setevent EVENT_GOT_LAPRAS
	jumptext SilphCo7FSilphWorkerM1LaprasDescriptionText

SilphCo7FSilphWorkerM4ItsReallyDangerousHereScript:
	checkevent EVENT_BEAT_SILPH_CO_GIOVANNI
	iftrue_jumptextfaceplayer SilphCo7FSilphWorkerM4SafeAtLastText
	jumptextfaceplayer SilphCo7FSilphWorkerM4ItsReallyDangerousHereText

SilphCo7FSilphWorkerM3ItWouldBeBadScript:
	checkevent EVENT_BEAT_SILPH_CO_GIOVANNI
	iftrue_jumptextfaceplayer SilphCo7FSilphWorkerM3YouChasedOffTeamRocketText
	jumptextfaceplayer SilphCo7FSilphWorkerM3ItWouldBeBadText

SilphCo7FSilphWorkerM2AfterTheMasterBallScript:
	checkevent EVENT_BEAT_SILPH_CO_GIOVANNI
	iftrue_jumptextfaceplayer SilphCo7FSilphWorkerM2CancelledMasterBallText
	jumptextfaceplayer SilphCo7FSilphWorkerM2AfterTheMasterBallText

SilphCo7FCardKeyDoorsCallback:
	checkevent EVENT_SILPH_CO_7_UNLOCKED_DOOR1
	iftruefwd .door2
	changeblock 10, 6, $54 ; locked door
.door2
	checkevent EVENT_SILPH_CO_7_UNLOCKED_DOOR2
	iftruefwd .door3
	changeblock 20, 4, $54 ; locked door
.door3
	checkevent EVENT_SILPH_CO_7_UNLOCKED_DOOR3
	iftruefwd .done
	changeblock 20, 12, $54 ; locked door
.done
	endcallback

SilphCo7FDoor1Script:
	dw EVENT_SILPH_CO_7_UNLOCKED_DOOR1
	farscall CardKeyDoorScript
	iffalse DoNothingScript
	changeblock 10, 6, $0e
	setevent EVENT_SILPH_CO_7_UNLOCKED_DOOR1
	refreshmap
	end

SilphCo7FDoor2Script:
	dw EVENT_SILPH_CO_7_UNLOCKED_DOOR2
	farscall CardKeyDoorScript
	iffalse DoNothingScript
	changeblock 20, 4, $0e
	setevent EVENT_SILPH_CO_7_UNLOCKED_DOOR2
	refreshmap
	end

SilphCo7FDoor3Script:
	dw EVENT_SILPH_CO_7_UNLOCKED_DOOR3
	farscall CardKeyDoorScript
	iffalse DoNothingScript
	changeblock 20, 12, $0e
	setevent EVENT_SILPH_CO_7_UNLOCKED_DOOR3
	refreshmap
	end

GenericTrainerSilphCo7FRocket1:
	generictrainer GRUNTM, OTTO, EVENT_BEAT_SILPH_CO_7F_TRAINER_0, .SeenText, .BeatenText

	text "You won't find my"
	line "Boss by just"
	cont "scurrying around!"
	done

.SeenText:
	text "Aha! I smell a"
	line "little rat!"
	done

.BeatenText:
	text "Lights"
	line "out!"
	done

GenericTrainerSilphCo7FScientist:
	generictrainer SCIENTIST, SCIENTIST_OWEN, EVENT_BEAT_SILPH_CO_7F_TRAINER_1, .SeenText, .BeatenText

	text "Despite your age,"
	line "you are a skilled"
	cont "trainer!"
	done

.SeenText:
	text "Heheh!"

	para "You mistook me for"
	line "a Silph worker?"
	done

.BeatenText:
	text "I'm"
	line "done!"
	done

GenericTrainerSilphCo7FRocket2:
	generictrainer GRUNTM, GRUNTM_PAUL, EVENT_BEAT_SILPH_CO_7F_TRAINER_2, .SeenText, .BeatenText

	text "Doesn't matter."
	line "My brothers will"
	cont "repay the favor!"
	done

.SeenText:
	text "I am one of the 4"
	line "Rocket Brothers!"
	done

.BeatenText:
	text "Aack!"
	line "Brothers, I lost!"
	done

GenericTrainerSilphCo7FRocket3:
	generictrainer GRUNTM, QUINN, EVENT_BEAT_SILPH_CO_7F_TRAINER_3, .SeenText, .BeatenText

	text "Go on home"
	line "before my Boss"
	cont "gets ticked off!"
	done

.SeenText:
	text "A child intruder?"
	line "That must be you!"
	done

.BeatenText:
	text "Fine!"
	line "I lost!"
	done

SilphCo7FSilphWorkerM1HaveThisPokemonText:
	text "Oh! Hi! You're"
	line "not a Rocket! You"
	cont "came to save us?"
	cont "Why, thank you!"

	para "I want you to"
	line "have this #mon"
	cont "for saving us."
	prompt

SilphCo7FSilphWorkerM2AfterTheMasterBallText:
	text "Team Rocket was"
	line "after the Master"
	cont "Ball which will"
	cont "catch any #mon!"
	done

SilphCo7FSilphWorkerM3ItWouldBeBadText:
	text "It would be bad"
	line "if Team Rocket"
	cont "took over Silph"
	cont "or our #mon!"
	done

SilphCo7FSilphWorkerM4ItsReallyDangerousHereText:
	text "You! It's really"
	line "dangerous here!"
	cont "You came to save"
	cont "me? You can't!"
	done

SilphCo7FRivalText:
	text "<RIVAL>: What"
	line "kept you <PLAYER>?"
	done

SilphCo7FSilphWorkerM1LaprasDescriptionText:
	text "It's Lapras. It's"
	line "very intelligent."

	para "We kept it in our"
	line "lab, but it will"
	cont "be much better"
	cont "off with you!"

	para "I think you will"
	line "be a good trainer"
	cont "for Lapras!"

	para "It's a good"
	line "swimmer. It'll"
	cont "give you a lift!"
	done

SilphCo7FSilphWorkerM1IsOurPresidentOkText:
	text "Team Rocket's"
	line "Boss went to the"
	cont "boardroom! Is our"
	cont "President OK?"
	done

SilphCo7FSilphWorkerM1SavedText:
	text "Saved at last!"
	line "Thank you!"
	done

SilphCo7FSilphWorkerM2CancelledMasterBallText:
	text "We canceled the"
	line "Master Ball"
	cont "project because"
	cont "of Team Rocket."
	done

SilphCo7FSilphWorkerM3YouChasedOffTeamRocketText:
	text "Wow! You chased"
	line "off Team Rocket"
	cont "all by yourself?"
	done

SilphCo7FSilphWorkerM4SafeAtLastText:
	text "Safe at last!"
	line "Oh thank you!"
	done

SilphCo7FRivalWaitedHereText:
	text "<RIVAL>: Hahaha!"
	line "I thought you'd"
	cont "turn up if I"
	cont "waited here!"

	para "I guess Team"
	line "Rocket slowed you"
	cont "down! Not that I"
	cont "care!"

	para "I saw you in"
	line "Saffron, so I"
	cont "decided to see if"
	cont "you got better!"
	done

SilphCo7FRivalDefeatedText:
	text "Oh-oh!"
	line "So, you are ready"
	cont "for Boss Rocket!"
	done

SilphCo7FRivalVictoryText:
	text "<RIVAL>: How can"
	line "I put this?"

	para "You're not good"
	line "enough to play"
	cont "with us big boys!"
	done

SilphCo7FRivalGoodLuckToYouText:
	text "Well, <PLAYER>!"

	para "I'm moving on up"
	line "and ahead!"

	para "By checking my"
	line "#Dex, I'm"
	cont "starting to see"
	cont "what's strong and"
	cont "how they evolve!"

	para "I'm going to the"
	line "#mon League"
	cont "to boot out the"
	cont "Elite Four!"

	para "I'll become the"
	line "world's most"
	cont "powerful trainer!"

	para "<PLAYER>, well"
	line "good luck to you!"
	cont "Don't sweat it!"
	cont "Smell ya!"
	done
