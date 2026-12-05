; yellow-import: generated sha1 cfa0ed66dfd39c0ec7c0bbe965ac22b1c854e745 (edit freely; any edit keeps --apply from overwriting it)
; TODO(yellow): scripted — 17 item(s); see utils/yellow/README.md
CinnabarGym_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event 16, 17, CINNABAR_ISLAND, 2
	warp_event 17, 17, CINNABAR_ISLAND, 2

	def_coord_events

	def_bg_events
	bg_event 17, 13, BGEVENT_READ, CinnabarGymHiddenGymStatuesScript
	bg_event 15,  7, BGEVENT_READ, CinnabarGymHiddenPrintCinnabarQuizScript
	bg_event 10,  1, BGEVENT_READ, CinnabarGymHiddenPrintCinnabarQuiz_2Script
	bg_event  9,  7, BGEVENT_READ, CinnabarGymHiddenPrintCinnabarQuiz_3Script
	bg_event  9, 13, BGEVENT_READ, CinnabarGymHiddenPrintCinnabarQuiz_4Script
	bg_event  1, 13, BGEVENT_READ, CinnabarGymHiddenPrintCinnabarQuiz_5Script
	bg_event  1,  7, BGEVENT_READ, CinnabarGymHiddenPrintCinnabarQuiz_6Script

	def_object_events
	object_event  3,  3, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, CinnabarGymBlaineScript, -1 ; trainer BLAINE, 1
	object_event 17,  2, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, CinnabarGymSuperNerd1Script, -1 ; trainer SUPER_NERD, ORSON
	object_event 17,  8, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, CinnabarGymSuperNerd2Script, -1 ; trainer BURGLAR, BURGLAR_FRED
	object_event 11,  4, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, CinnabarGymSuperNerd3Script, -1 ; trainer SUPER_NERD, PHIL
	object_event 11,  8, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, CinnabarGymSuperNerd4Script, -1 ; trainer BURGLAR, BURGLAR_GIL
	object_event 11, 14, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, CinnabarGymSuperNerd5Script, -1 ; trainer SUPER_NERD, SUPER_NERD_ROY
	object_event  3, 14, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, CinnabarGymSuperNerd6Script, -1 ; trainer BURGLAR, BURGLAR_HAL
	object_event  3,  8, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, CinnabarGymSuperNerd7Script, -1 ; trainer SUPER_NERD, TAD
	object_event 16, 13, SPRITE_GYM_GUY, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, CinnabarGymGymGuideChampInMakingText, -1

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

; yellow: CinnabarGym_Script also calls: CinnabarGymSetMapAndTiles

CinnabarGymBlaineScript:
; TODO(yellow): scripted in Yellow (CinnabarGymBlaineText): checks EVENT_BEAT_BLAINE; checks EVENT_GOT_TM38; call CinnabarGymReceiveTM38; call DisableWaitingAfterTextDisplay; text .PostBattleAdviceText; text .PreBattleText; text .ReceivedVolcanoBadgeText; call SaveEndBattleTextP…
	jumptext CinnabarGymBlainePreBattleText

CinnabarGymSuperNerd1Script:
; TODO(yellow): scripted in Yellow (CinnabarGymSuperNerd1): call CinnabarGymSetTrainerHeader; checks EVENT_BEAT_CINNABAR_GYM_TRAINER_0; text .BattleText; text .EndBattleText; call SaveEndBattleTextPointers; jp CinnabarGymStartBattleScript; text .AfterBattleText; text _CinnabarGy…
	jumptext CinnabarGymSuperNerd1BattleText

CinnabarGymSuperNerd2Script:
; TODO(yellow): scripted in Yellow (CinnabarGymSuperNerd2): call CinnabarGymSetTrainerHeader; checks EVENT_BEAT_CINNABAR_GYM_TRAINER_1; call CinnabarGymCheckWrongAnswer; checks EVENT_CINNABAR_GYM_GATE1_UNLOCKED; jp CinnabarGymPrintTrainerTextE; text .BattleText; text .EndBattleT…
	jumptext CinnabarGymSuperNerd2BattleText

CinnabarGymSuperNerd3Script:
; TODO(yellow): scripted in Yellow (CinnabarGymSuperNerd3): call CinnabarGymSetTrainerHeader; checks EVENT_BEAT_CINNABAR_GYM_TRAINER_2; call CinnabarGymCheckWrongAnswer; checks EVENT_CINNABAR_GYM_GATE2_UNLOCKED; jp CinnabarGymPrintTrainerTextE; text .BattleText; text .EndBattleT…
	jumptext CinnabarGymSuperNerd3BattleText

CinnabarGymSuperNerd4Script:
; TODO(yellow): scripted in Yellow (CinnabarGymSuperNerd4): call CinnabarGymSetTrainerHeader; checks EVENT_BEAT_CINNABAR_GYM_TRAINER_3; call CinnabarGymCheckWrongAnswer; checks EVENT_CINNABAR_GYM_GATE3_UNLOCKED; jp CinnabarGymPrintTrainerTextE; text .BattleText; text .EndBattleT…
	jumptext CinnabarGymSuperNerd4BattleText

CinnabarGymSuperNerd5Script:
; TODO(yellow): scripted in Yellow (CinnabarGymSuperNerd5): call CinnabarGymSetTrainerHeader; checks EVENT_BEAT_CINNABAR_GYM_TRAINER_4; call CinnabarGymCheckWrongAnswer; checks EVENT_CINNABAR_GYM_GATE4_UNLOCKED; jp CinnabarGymPrintTrainerTextE; text .BattleText; text .EndBattleT…
	jumptext CinnabarGymSuperNerd5BattleText

CinnabarGymSuperNerd6Script:
; TODO(yellow): scripted in Yellow (CinnabarGymSuperNerd6): call CinnabarGymSetTrainerHeader; checks EVENT_BEAT_CINNABAR_GYM_TRAINER_5; call CinnabarGymCheckWrongAnswer; checks EVENT_CINNABAR_GYM_GATE5_UNLOCKED; jp CinnabarGymPrintTrainerTextE; text .BattleText; text .EndBattleT…
	jumptext CinnabarGymSuperNerd6BattleText

CinnabarGymSuperNerd7Script:
; TODO(yellow): scripted in Yellow (CinnabarGymSuperNerd7): call CinnabarGymSetTrainerHeader; checks EVENT_BEAT_CINNABAR_GYM_TRAINER_6; call CinnabarGymCheckWrongAnswer; checks EVENT_CINNABAR_GYM_GATE6_UNLOCKED; jp CinnabarGymPrintTrainerTextE; text .BattleText; text .EndBattleT…
	jumptext CinnabarGymSuperNerd7BattleText

CinnabarGymHiddenGymStatuesScript:
; TODO(yellow): hidden event GymStatues, SPRITE_FACING_UP
	end

CinnabarGymHiddenPrintCinnabarQuizScript:
; TODO(yellow): hidden event PrintCinnabarQuiz, (FALSE << 4) | 1
	end

CinnabarGymHiddenPrintCinnabarQuiz_2Script:
; TODO(yellow): hidden event PrintCinnabarQuiz, (TRUE  << 4) | 2
	end

CinnabarGymHiddenPrintCinnabarQuiz_3Script:
; TODO(yellow): hidden event PrintCinnabarQuiz, (TRUE  << 4) | 3
	end

CinnabarGymHiddenPrintCinnabarQuiz_4Script:
; TODO(yellow): hidden event PrintCinnabarQuiz, (TRUE  << 4) | 4
	end

CinnabarGymHiddenPrintCinnabarQuiz_5Script:
; TODO(yellow): hidden event PrintCinnabarQuiz, (FALSE << 4) | 5
	end

CinnabarGymHiddenPrintCinnabarQuiz_6Script:
; TODO(yellow): hidden event PrintCinnabarQuiz, (TRUE  << 4) | 6
	end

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
	line "some Burn HEALs!"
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

CinnabarGymBlaineReceivedTM38Text:
	; TODO(yellow): text_ram wStringBuffer -> wStringBuffer1 (verify)
	text "<PLAYER> received"
	line "@"
	text_ram wStringBuffer1
	text "!@"
	text_end

CinnabarGymBlaineTM38ExplanationText:
	text ""

	para "TM38 contains"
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
	prompt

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
	prompt

CinnabarGymSuperNerd2AfterBattleText:
	text "I can't help"
	line "stealing other"
	cont "people's #mon!"
	done

CinnabarGymSuperNerd3EndBattleText:
	text "Waah!"
	line "My studies!"
	prompt

CinnabarGymSuperNerd3AfterBattleText:
	text "My theories are"
	line "too complicated"
	cont "for you!"
	done

CinnabarGymSuperNerd4EndBattleText:
	text "Too hot"
	line "to handle!"
	prompt

CinnabarGymSuperNerd4AfterBattleText:
	text "I wish there was"
	line "a thief #mon!"
	cont "I'd use that!"
	done

CinnabarGymSuperNerd5EndBattleText:
	text "Ow!"
	prompt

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
	prompt

CinnabarGymSuperNerd6AfterBattleText:
	text "Us fire #mon"
	line "fans like Ponyta"
	cont "and Ninetales!"
	done

CinnabarGymSuperNerd7EndBattleText:
	text "Oh!"
	line "Snuffed out!"
	prompt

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

CinnabarGymText_7:
	text "Come on, answer"
	line "the question!"
	done
