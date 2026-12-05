CinnabarGym_MapScriptHeader:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_TILES, CinnabarGymGatesCallback

	def_warp_events
	warp_event 16, 17, CINNABAR_ISLAND, 2
	warp_event 17, 17, CINNABAR_ISLAND, 2

	def_coord_events

	def_bg_events
	bg_event 17, 13, BGEVENT_UP, CinnabarGymStatueScript
	bg_event 15,  7, BGEVENT_UP, CinnabarGymQuiz1Script
	bg_event 10,  1, BGEVENT_UP, CinnabarGymQuiz2Script
	bg_event  9,  7, BGEVENT_UP, CinnabarGymQuiz3Script
	bg_event  9, 13, BGEVENT_UP, CinnabarGymQuiz4Script
	bg_event  1, 13, BGEVENT_UP, CinnabarGymQuiz5Script
	bg_event  1,  7, BGEVENT_UP, CinnabarGymQuiz6Script

	def_object_events
	object_event  3,  3, SPRITE_BLAINE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, CinnabarGymBlaineScript, -1
	object_event 17,  2, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, CinnabarGymSuperNerd1Script, -1
	object_event 17,  8, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, CinnabarGymSuperNerd2Script, -1
	object_event 11,  4, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, CinnabarGymSuperNerd3Script, -1
	object_event 11,  8, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, CinnabarGymSuperNerd4Script, -1
	object_event 11, 14, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, CinnabarGymSuperNerd5Script, -1
	object_event  3, 14, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, CinnabarGymSuperNerd6Script, -1
	object_event  3,  8, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, CinnabarGymSuperNerd7Script, -1
	object_event 16, 13, SPRITE_GYM_GUY, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, CinnabarGymGymGuideScript, -1

	object_const_def
	const CINNABARGYM_BLAINE
	const CINNABARGYM_SUPER_NERD1
	const CINNABARGYM_SUPER_NERD2
	const CINNABARGYM_SUPER_NERD3
	const CINNABARGYM_SUPER_NERD4
	const CINNABARGYM_SUPER_NERD5
	const CINNABARGYM_SUPER_NERD6
	const CINNABARGYM_SUPER_NERD7
	const CINNABARGYM_GYM_GUIDE

; Yellow's quiz gates (CinnabarGymGateCoords): gate n is opened by answering
; quiz n correctly or by beating the trainer behind it (Super Nerd n+1).
CinnabarGymGatesCallback:
	checkevent EVENT_CINNABAR_GYM_GATE1_UNLOCKED
	iftruefwd .gate1
	changeblock 18, 6, $54
.gate1
	checkevent EVENT_CINNABAR_GYM_GATE2_UNLOCKED
	iftruefwd .gate2
	changeblock 12, 6, $54
.gate2
	checkevent EVENT_CINNABAR_GYM_GATE3_UNLOCKED
	iftruefwd .gate3
	changeblock 12, 12, $54
.gate3
	checkevent EVENT_CINNABAR_GYM_GATE4_UNLOCKED
	iftruefwd .gate4
	changeblock 6, 16, $5f
.gate4
	checkevent EVENT_CINNABAR_GYM_GATE5_UNLOCKED
	iftruefwd .gate5
	changeblock 4, 12, $54
.gate5
	checkevent EVENT_CINNABAR_GYM_GATE6_UNLOCKED
	iftruefwd .gate6
	changeblock 4, 6, $54
.gate6
	endcallback

CinnabarGymQuiz1Script:
	opentext
	writetext CinnabarGymQuizIntroText
	writetext CinnabarGymQuizQuestion1Text
	yesorno
	iffalsefwd .Wrong
	playsound SFX_ITEM
	writetext CinnabarGymQuizCorrectText
	waitbutton
	closetext
	checkevent EVENT_CINNABAR_GYM_GATE1_UNLOCKED
	iftruefwd .done
	setevent EVENT_CINNABAR_GYM_GATE1_UNLOCKED
	playsound SFX_ENTER_DOOR
	changeblock 18, 6, $0e
	refreshmap
.done
	end

.Wrong:
	playsound SFX_WRONG
	writetext CinnabarGymQuizIncorrectText
	waitbutton
	closetext
	checkevent EVENT_BEAT_CINNABAR_GYM_TRAINER_1
	iftrue .done
	; Yellow steps the follower Pikachu aside here
	special PikachuFollowerHide
	applymovement CINNABARGYM_SUPER_NERD2, CinnabarGymNerdLeftMovement
	turnobject PLAYER, RIGHT
	sjump CinnabarGymSuperNerd2BattleScript

CinnabarGymQuiz2Script:
	opentext
	writetext CinnabarGymQuizShortIntroText
	writetext CinnabarGymQuizQuestion2Text
	yesorno
	iftruefwd .Wrong
	playsound SFX_ITEM
	writetext CinnabarGymQuizCorrectText
	waitbutton
	closetext
	checkevent EVENT_CINNABAR_GYM_GATE2_UNLOCKED
	iftruefwd .done
	setevent EVENT_CINNABAR_GYM_GATE2_UNLOCKED
	playsound SFX_ENTER_DOOR
	changeblock 12, 6, $0e
	refreshmap
.done
	end

.Wrong:
	playsound SFX_WRONG
	writetext CinnabarGymQuizIncorrectText
	waitbutton
	closetext
	checkevent EVENT_BEAT_CINNABAR_GYM_TRAINER_2
	iftrue .done
	; Yellow steps the follower Pikachu aside here
	special PikachuFollowerHide
	applymovement CINNABARGYM_SUPER_NERD3, CinnabarGymNerdLeftAndUpMovement
	turnobject PLAYER, DOWN
	sjump CinnabarGymSuperNerd3BattleScript

CinnabarGymQuiz3Script:
	opentext
	writetext CinnabarGymQuizShortIntroText
	writetext CinnabarGymQuizQuestion3Text
	yesorno
	iftruefwd .Wrong
	playsound SFX_ITEM
	writetext CinnabarGymQuizCorrectText
	waitbutton
	closetext
	checkevent EVENT_CINNABAR_GYM_GATE3_UNLOCKED
	iftruefwd .done
	setevent EVENT_CINNABAR_GYM_GATE3_UNLOCKED
	playsound SFX_ENTER_DOOR
	changeblock 12, 12, $0e
	refreshmap
.done
	end

.Wrong:
	playsound SFX_WRONG
	writetext CinnabarGymQuizIncorrectText
	waitbutton
	closetext
	checkevent EVENT_BEAT_CINNABAR_GYM_TRAINER_3
	iftrue .done
	; Yellow steps the follower Pikachu aside here
	special PikachuFollowerHide
	applymovement CINNABARGYM_SUPER_NERD4, CinnabarGymNerdLeftMovement
	turnobject PLAYER, RIGHT
	sjump CinnabarGymSuperNerd4BattleScript

CinnabarGymQuiz4Script:
	opentext
	writetext CinnabarGymQuizShortIntroText
	writetext CinnabarGymQuizQuestion4Text
	yesorno
	iftruefwd .Wrong
	playsound SFX_ITEM
	writetext CinnabarGymQuizCorrectText
	waitbutton
	closetext
	checkevent EVENT_CINNABAR_GYM_GATE4_UNLOCKED
	iftruefwd .done
	setevent EVENT_CINNABAR_GYM_GATE4_UNLOCKED
	playsound SFX_ENTER_DOOR
	changeblock 6, 16, $0e
	refreshmap
.done
	end

.Wrong:
	playsound SFX_WRONG
	writetext CinnabarGymQuizIncorrectText
	waitbutton
	closetext
	checkevent EVENT_BEAT_CINNABAR_GYM_TRAINER_4
	iftrue .done
	; Yellow steps the follower Pikachu aside here
	special PikachuFollowerHide
	applymovement CINNABARGYM_SUPER_NERD5, CinnabarGymNerdLeftMovement
	turnobject PLAYER, RIGHT
	sjump CinnabarGymSuperNerd5BattleScript

CinnabarGymQuiz5Script:
	opentext
	writetext CinnabarGymQuizShortIntroText
	writetext CinnabarGymQuizQuestion5Text
	yesorno
	iffalsefwd .Wrong
	playsound SFX_ITEM
	writetext CinnabarGymQuizCorrectText
	waitbutton
	closetext
	checkevent EVENT_CINNABAR_GYM_GATE5_UNLOCKED
	iftruefwd .done
	setevent EVENT_CINNABAR_GYM_GATE5_UNLOCKED
	playsound SFX_ENTER_DOOR
	changeblock 4, 12, $0e
	refreshmap
.done
	end

.Wrong:
	playsound SFX_WRONG
	writetext CinnabarGymQuizIncorrectText
	waitbutton
	closetext
	checkevent EVENT_BEAT_CINNABAR_GYM_TRAINER_5
	iftrue .done
	; Yellow steps the follower Pikachu aside here
	special PikachuFollowerHide
	applymovement CINNABARGYM_SUPER_NERD6, CinnabarGymNerdLeftMovement
	turnobject PLAYER, RIGHT
	sjump CinnabarGymSuperNerd6BattleScript

CinnabarGymQuiz6Script:
	opentext
	writetext CinnabarGymQuizShortIntroText
	writetext CinnabarGymQuizQuestion6Text
	yesorno
	iftruefwd .Wrong
	playsound SFX_ITEM
	writetext CinnabarGymQuizCorrectText
	waitbutton
	closetext
	checkevent EVENT_CINNABAR_GYM_GATE6_UNLOCKED
	iftruefwd .done
	setevent EVENT_CINNABAR_GYM_GATE6_UNLOCKED
	playsound SFX_ENTER_DOOR
	changeblock 4, 6, $0e
	refreshmap
.done
	end

.Wrong:
	playsound SFX_WRONG
	writetext CinnabarGymQuizIncorrectText
	waitbutton
	closetext
	checkevent EVENT_BEAT_CINNABAR_GYM_TRAINER_6
	iftrue .done
	; Yellow steps the follower Pikachu aside here
	special PikachuFollowerHide
	applymovement CINNABARGYM_SUPER_NERD7, CinnabarGymNerdLeftMovement
	turnobject PLAYER, RIGHT
	sjump CinnabarGymSuperNerd7BattleScript

CinnabarGymSuperNerd1Script:
	faceplayer
	checkevent EVENT_BEAT_CINNABAR_GYM_TRAINER_0
	iftruefwd .Beaten
	sjumpfwd CinnabarGymSuperNerd1BattleScript

.Beaten:
	jumptext CinnabarGymSuperNerd1AfterBattleText

CinnabarGymSuperNerd1BattleScript:
	showtext CinnabarGymSuperNerd1BattleText
	winlosstext CinnabarGymSuperNerd1EndBattleText, 0
	loadtrainer SUPER_NERD, ORSON
	startbattle
	reloadmapafterbattle
	setevent EVENT_BEAT_CINNABAR_GYM_TRAINER_0
	checkevent EVENT_CINNABAR_GYM_GATE0_UNLOCKED
	iftruefwd .done
	setevent EVENT_CINNABAR_GYM_GATE0_UNLOCKED
.done
	end

CinnabarGymSuperNerd2Script:
	faceplayer
	checkevent EVENT_BEAT_CINNABAR_GYM_TRAINER_1
	iftruefwd .Beaten
	checkevent EVENT_CINNABAR_GYM_GATE1_UNLOCKED
	iftruefwd CinnabarGymSuperNerd2BattleScript
	jumptext CinnabarGymText_1

.Beaten:
	jumptext CinnabarGymSuperNerd2AfterBattleText

CinnabarGymSuperNerd2BattleScript:
	showtext CinnabarGymSuperNerd2BattleText
	winlosstext CinnabarGymSuperNerd2EndBattleText, 0
	loadtrainer BURGLAR, BURGLAR_FRED
	startbattle
	reloadmapafterbattle
	setevent EVENT_BEAT_CINNABAR_GYM_TRAINER_1
	checkevent EVENT_CINNABAR_GYM_GATE1_UNLOCKED
	iftruefwd .done
	setevent EVENT_CINNABAR_GYM_GATE1_UNLOCKED
	pause 30
	playsound SFX_ENTER_DOOR
	changeblock 18, 6, $0e
	refreshmap
.done
	end

CinnabarGymSuperNerd3Script:
	faceplayer
	checkevent EVENT_BEAT_CINNABAR_GYM_TRAINER_2
	iftruefwd .Beaten
	checkevent EVENT_CINNABAR_GYM_GATE2_UNLOCKED
	iftruefwd CinnabarGymSuperNerd3BattleScript
	jumptext CinnabarGymText_2

.Beaten:
	jumptext CinnabarGymSuperNerd3AfterBattleText

CinnabarGymSuperNerd3BattleScript:
	showtext CinnabarGymSuperNerd3BattleText
	winlosstext CinnabarGymSuperNerd3EndBattleText, 0
	loadtrainer SUPER_NERD, PHIL
	startbattle
	reloadmapafterbattle
	setevent EVENT_BEAT_CINNABAR_GYM_TRAINER_2
	checkevent EVENT_CINNABAR_GYM_GATE2_UNLOCKED
	iftruefwd .done
	setevent EVENT_CINNABAR_GYM_GATE2_UNLOCKED
	pause 30
	playsound SFX_ENTER_DOOR
	changeblock 12, 6, $0e
	refreshmap
.done
	end

CinnabarGymSuperNerd4Script:
	faceplayer
	checkevent EVENT_BEAT_CINNABAR_GYM_TRAINER_3
	iftruefwd .Beaten
	checkevent EVENT_CINNABAR_GYM_GATE3_UNLOCKED
	iftruefwd CinnabarGymSuperNerd4BattleScript
	jumptext CinnabarGymText_3

.Beaten:
	jumptext CinnabarGymSuperNerd4AfterBattleText

CinnabarGymSuperNerd4BattleScript:
	showtext CinnabarGymSuperNerd4BattleText
	winlosstext CinnabarGymSuperNerd4EndBattleText, 0
	loadtrainer BURGLAR, BURGLAR_GIL
	startbattle
	reloadmapafterbattle
	setevent EVENT_BEAT_CINNABAR_GYM_TRAINER_3
	checkevent EVENT_CINNABAR_GYM_GATE3_UNLOCKED
	iftruefwd .done
	setevent EVENT_CINNABAR_GYM_GATE3_UNLOCKED
	pause 30
	playsound SFX_ENTER_DOOR
	changeblock 12, 12, $0e
	refreshmap
.done
	end

CinnabarGymSuperNerd5Script:
	faceplayer
	checkevent EVENT_BEAT_CINNABAR_GYM_TRAINER_4
	iftruefwd .Beaten
	checkevent EVENT_CINNABAR_GYM_GATE4_UNLOCKED
	iftruefwd CinnabarGymSuperNerd5BattleScript
	jumptext CinnabarGymText_4

.Beaten:
	jumptext CinnabarGymSuperNerd5AfterBattleText

CinnabarGymSuperNerd5BattleScript:
	showtext CinnabarGymSuperNerd5BattleText
	winlosstext CinnabarGymSuperNerd5EndBattleText, 0
	loadtrainer SUPER_NERD, SUPER_NERD_ROY
	startbattle
	reloadmapafterbattle
	setevent EVENT_BEAT_CINNABAR_GYM_TRAINER_4
	checkevent EVENT_CINNABAR_GYM_GATE4_UNLOCKED
	iftruefwd .done
	setevent EVENT_CINNABAR_GYM_GATE4_UNLOCKED
	pause 30
	playsound SFX_ENTER_DOOR
	changeblock 6, 16, $0e
	refreshmap
.done
	end

CinnabarGymSuperNerd6Script:
	faceplayer
	checkevent EVENT_BEAT_CINNABAR_GYM_TRAINER_5
	iftruefwd .Beaten
	checkevent EVENT_CINNABAR_GYM_GATE5_UNLOCKED
	iftruefwd CinnabarGymSuperNerd6BattleScript
	jumptext CinnabarGymText_5

.Beaten:
	jumptext CinnabarGymSuperNerd6AfterBattleText

CinnabarGymSuperNerd6BattleScript:
	showtext CinnabarGymSuperNerd6BattleText
	winlosstext CinnabarGymSuperNerd6EndBattleText, 0
	loadtrainer BURGLAR, BURGLAR_HAL
	startbattle
	reloadmapafterbattle
	setevent EVENT_BEAT_CINNABAR_GYM_TRAINER_5
	checkevent EVENT_CINNABAR_GYM_GATE5_UNLOCKED
	iftruefwd .done
	setevent EVENT_CINNABAR_GYM_GATE5_UNLOCKED
	pause 30
	playsound SFX_ENTER_DOOR
	changeblock 4, 12, $0e
	refreshmap
.done
	end

CinnabarGymSuperNerd7Script:
	faceplayer
	checkevent EVENT_BEAT_CINNABAR_GYM_TRAINER_6
	iftruefwd .Beaten
	checkevent EVENT_CINNABAR_GYM_GATE6_UNLOCKED
	iftruefwd CinnabarGymSuperNerd7BattleScript
	jumptext CinnabarGymText_6

.Beaten:
	jumptext CinnabarGymSuperNerd7AfterBattleText

CinnabarGymSuperNerd7BattleScript:
	showtext CinnabarGymSuperNerd7BattleText
	winlosstext CinnabarGymSuperNerd7EndBattleText, 0
	loadtrainer SUPER_NERD, TAD
	startbattle
	reloadmapafterbattle
	setevent EVENT_BEAT_CINNABAR_GYM_TRAINER_6
	checkevent EVENT_CINNABAR_GYM_GATE6_UNLOCKED
	iftruefwd .done
	setevent EVENT_CINNABAR_GYM_GATE6_UNLOCKED
	pause 30
	playsound SFX_ENTER_DOOR
	changeblock 4, 6, $0e
	refreshmap
.done
	end

CinnabarGymNerdLeftAndUpMovement:
	step_left
	step_up
	step_end

CinnabarGymNerdLeftMovement:
	step_left
	step_end

CinnabarGymBlaineScript:
	faceplayer
	opentext
	checkevent EVENT_BEAT_BLAINE
	iftruefwd .Beaten
	writetext CinnabarGymBlainePreBattleText
	waitbutton
	closetext
	winlosstext CinnabarGymBlaineReceivedVolcanoBadgeText, 0
	loadtrainer BLAINE, 1
	startbattle
	reloadmapafterbattle
	setevent EVENT_BEAT_BLAINE
	opentext
	givebadge VOLCANOBADGE
	; deactivate gym trainers
	setevent EVENT_BEAT_CINNABAR_GYM_TRAINER_0
	setevent EVENT_BEAT_CINNABAR_GYM_TRAINER_1
	setevent EVENT_BEAT_CINNABAR_GYM_TRAINER_2
	setevent EVENT_BEAT_CINNABAR_GYM_TRAINER_3
	setevent EVENT_BEAT_CINNABAR_GYM_TRAINER_4
	setevent EVENT_BEAT_CINNABAR_GYM_TRAINER_5
	setevent EVENT_BEAT_CINNABAR_GYM_TRAINER_6
.GiveTM:
	writetext CinnabarGymBlaineVolcanoBadgeInfoText
	promptbutton
	verbosegivetmhm TM_FIRE_BLAST ; Yellow: TM38 Fire Blast
	setevent EVENT_GOT_TM38
	jumpopenedtext CinnabarGymBlaineTM38ExplanationText

.Beaten:
	checkevent EVENT_GOT_TM38
	iffalse .GiveTM
	jumpopenedtext CinnabarGymBlainePostBattleAdviceText

CinnabarGymGymGuideScript:
	checkevent EVENT_BEAT_BLAINE
	iftruefwd .Beaten
	jumptextfaceplayer CinnabarGymGymGuideChampInMakingText

.Beaten:
	jumptextfaceplayer CinnabarGymGymGuideBeatBlaineText

CinnabarGymStatueScript:
	; Polished Crystal's gym statue text
	gettrainername BLAINE, 1, STRING_BUFFER_4
	checkflag ENGINE_VOLCANOBADGE
	iftruefwd .Beaten
	jumpstd gymstatue1
.Beaten:
	jumpstd gymstatue2

CinnabarGymQuizIntroText:
	text "#mon Quiz!"

	para "Get it right and"
	line "the door opens to"
	cont "the next room!"

	para "Get it wrong and"
	line "face the trainer"
	cont "blocking the way!"

	para "If you want to"
	line "conserve your"
	cont "#mon for the"
	cont "Gym Leader..."

	para "Then get it right!"
	line "Here we go!"
	prompt

CinnabarGymQuizShortIntroText:
	text "#mon Quiz!"
	line "Test your skill!"
	prompt

CinnabarGymQuizQuestion1Text:
	text "Caterpie evolves"
	line "into Butterfree?"
	done

CinnabarGymQuizQuestion2Text:
	text "There are 9"
	line "certified #mon"
	cont "League badges?"
	done

CinnabarGymQuizQuestion3Text:
	text "Poliwag evolves 3"
	line "times?"
	done

CinnabarGymQuizQuestion4Text:
	text "Are thunder moves"
	line "effective against"
	cont "ground element-"
	cont "type #mon?"
	done

CinnabarGymQuizQuestion5Text:
	text "#mon of the"
	line "same kind and"
	cont "level are not"
	cont "identical?"
	done

CinnabarGymQuizQuestion6Text:
	text "TM28 contains"
	line "Tombstoner?"
	done

CinnabarGymQuizCorrectText:
	text "You're absolutely"
	line "correct!"

	para "Go on through!"
	done

CinnabarGymQuizIncorrectText:
	text "Sorry! Bad call!"
	done

CinnabarGymBlainePreBattleText:
	text "Hah!"

	para "I am Blaine! I"
	line "am the Leader of"
	cont "Cinnabar Gym!"

	para "My fiery #mon"
	line "will incinerate"
	cont "all challengers!"

	para "Hah! You better"
	line "have Burn Heal!"
	done

CinnabarGymSuperNerd1BattleText:
	text "Do you know how"
	line "hot #mon fire"
	cont "breath can get?"
	done

CinnabarGymSuperNerd2BattleText:
	text "I was a thief, but"
	line "I became straight"
	cont "as a trainer!"
	done

CinnabarGymSuperNerd3BattleText:
	text "You can't win!"
	line "I have studied"
	cont "#mon totally!"
	done

CinnabarGymSuperNerd4BattleText:
	text "I just like using"
	line "fire #mon!"
	done

CinnabarGymSuperNerd5BattleText:
	text "I know why Blaine"
	line "became a trainer!"
	done

CinnabarGymSuperNerd6BattleText:
	text "I've been to many"
	line "GYMs, but this is"
	cont "my favorite!"
	done

CinnabarGymSuperNerd7BattleText:
	text "Fire is weak"
	line "against H2O!"
	done

CinnabarGymGymGuideChampInMakingText:
	text "Yo! Champ in"
	line "making!"

	para "The hot-headed"
	line "Blaine is a fire"
	cont "#mon pro!"

	para "Douse his spirits"
	line "with water!"

	para "You better take"
	line "some Burn Heals!"
	done

CinnabarGymBlaineReceivedVolcanoBadgeText:
	text "I have"
	line "burnt out!"

	para "You have earned"
	line "the Volcanobadge!@"
	text_end

CinnabarGymBlainePostBattleAdviceText:
	text "Fire Blast is the"
	line "ultimate fire"
	cont "technique!"

	para "Don't waste it on"
	line "water #mon!"
	done

CinnabarGymBlaineVolcanoBadgeInfoText:
	text "Hah!"

	para "The Volcanobadge"
	line "heightens the"
	cont "Special abilities"
	cont "of your #mon!"

	para "Here, you can"
	line "have this too!"
	done

CinnabarGymBlaineTM38ExplanationText:
	text "TM38 contains"
	line "Fire Blast!"

	para "Teach it to fire-"
	line "type #mon!"

	para "Charmeleon or"
	line "Ponyta would be"
	cont "good bets!"
	done

CinnabarGymBlaineTM38NoRoomText:
	text "Make room for my"
	line "gift!"
	done

CinnabarGymSuperNerd1EndBattleText:
	text "Yow!"
	line "Hot, hot, hot!"
	done

CinnabarGymSuperNerd1AfterBattleText:
	text "Fire, or to be"
	line "more precise,"
	cont "combustion..."

	para "Blah, blah, blah,"
	line "blah..."
	done

CinnabarGymSuperNerd2EndBattleText:
	text "I"
	line "surrender!"
	done

CinnabarGymSuperNerd2AfterBattleText:
	text "I can't help"
	line "stealing other"
	cont "people's #mon!"
	done

CinnabarGymSuperNerd3EndBattleText:
	text "Waah!"
	line "My studies!"
	done

CinnabarGymSuperNerd3AfterBattleText:
	text "My theories are"
	line "too complicated"
	cont "for you!"
	done

CinnabarGymSuperNerd4EndBattleText:
	text "Too hot"
	line "to handle!"
	done

CinnabarGymSuperNerd4AfterBattleText:
	text "I wish there was"
	line "a thief #mon!"
	cont "I'd use that!"
	done

CinnabarGymSuperNerd5EndBattleText:
	text "Ow!"
	done

CinnabarGymSuperNerd5AfterBattleText:
	text "Blaine was lost"
	line "in the mountains"
	cont "when a fiery bird"
	cont "#mon appeared."

	para "Its light enabled"
	line "Blaine to find"
	cont "his way down!"
	done

CinnabarGymSuperNerd6EndBattleText:
	text "Yowza!"
	line "Too hot!"
	done

CinnabarGymSuperNerd6AfterBattleText:
	text "Us fire #mon"
	line "fans like Ponyta"
	cont "and Ninetales!"
	done

CinnabarGymSuperNerd7EndBattleText:
	text "Oh!"
	line "Snuffed out!"
	done

CinnabarGymSuperNerd7AfterBattleText:
	text "Water beats fire!"
	line "But, fire melts"
	cont "ice #mon!"
	done

CinnabarGymGymGuideBeatBlaineText:
	text "<PLAYER>! You beat"
	line "that fire brand!"
	done

CinnabarGymText_1:
	text "This Gym is also"
	line "known as the Quiz"
	cont "Gym."

	para "You have to take a"
	line "quiz if you want"
	cont "to see Blaine."

	para "You don't have to"
	line "fight us if you"
	cont "get it right."
	done

CinnabarGymText_2:
	text "Think you can do"
	line "it?"
	done

CinnabarGymText_3:
	text "This one's tricky!"
	done

CinnabarGymText_4:
	text "#mon enjoy"
	line "quizzes too!"
	done

CinnabarGymText_5:
	text "I like it here at"
	line "Quiz Gym."
	done

CinnabarGymText_6:
	text "This is the last"
	line "question."
	done
