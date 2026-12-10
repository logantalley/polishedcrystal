CinnabarGym_MapScriptHeader:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_TILES, .GatesCallback

INCLUDE "data/maps/yellow_warps/CinnabarGym.asm"

	def_coord_events

	def_bg_events
	bg_event 15,  7, BGEVENT_UP, .Quiz1Script
	bg_event 10,  1, BGEVENT_UP, .Quiz2Script
	bg_event  9,  7, BGEVENT_UP, .Quiz3Script
	bg_event  9, 13, BGEVENT_UP, .Quiz4Script
	bg_event  1, 13, BGEVENT_UP, .Quiz5Script
	bg_event  1,  7, BGEVENT_UP, .Quiz6Script
	bg_event 17, 13, BGEVENT_UP, .StatueScript ; GymStatues

	def_object_events
	object_event 3, 3, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, .BlaineScript, -1 ; TEXT_CINNABARGYM_BLAINE, OPP_BLAINE, 1
	object_event 17, 2, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, .Nerd1Script, -1
	object_event 17, 8, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, .Nerd2Script, -1
	object_event 11, 4, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, .Nerd3Script, -1
	object_event 11, 8, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, .Nerd4Script, -1
	object_event 11, 14, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, .Nerd5Script, -1
	object_event 3, 14, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, .Nerd6Script, -1
	object_event 3, 8, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, .Nerd7Script, -1
	object_event 16, 13, SPRITE_GYM_GUY, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, .GuideScript, -1 ; TEXT_CINNABARGYM_GYM_GUIDE

	object_const_def
	const CINNABARGYM_BLAINE
	const CINNABARGYM_NERD1
	const CINNABARGYM_NERD2
	const CINNABARGYM_NERD3
	const CINNABARGYM_NERD4
	const CINNABARGYM_NERD5
	const CINNABARGYM_NERD6
	const CINNABARGYM_NERD7

.BlaineScript:
	gym_leader BLAINE, 1, EVENT_BEAT_BLAINE, VOLCANOBADGE, TM_FIRE_BLAST, .Blaine, 1

.BlaineWon:
	setevent EVENT_BEAT_CINNABAR_GYM_TRAINER_0
	setevent EVENT_BEAT_CINNABAR_GYM_TRAINER_1
	setevent EVENT_BEAT_CINNABAR_GYM_TRAINER_2
	setevent EVENT_BEAT_CINNABAR_GYM_TRAINER_3
	setevent EVENT_BEAT_CINNABAR_GYM_TRAINER_4
	setevent EVENT_BEAT_CINNABAR_GYM_TRAINER_5
	setevent EVENT_BEAT_CINNABAR_GYM_TRAINER_6
	end

.BlainePreText:
	text "Hah!"
	para "I am BLAINE! I"
	line "am the LEADER of"
	cont "CINNABAR GYM!"
	para "My fiery POKéMON"
	line "will incinerate"
	cont "all challengers!"
	para "Hah! You better"
	line "have BURN HEAL!"
	done

.BlaineWinText:
	text "I have"
	line "burnt out!"
	para "You have earned"
	line "the VOLCANOBADGE!"
	done

.BlaineBadgeText:
	text "Hah!"
	para "The VOLCANOBADGE"
	line "heightens the"
	cont "SPECIAL abilities"
	cont "of your POKéMON!"
	para "Here, you can"
	line "have this too!"
	done

.BlainePostText:
	text "FIRE BLAST is the"
	line "ultimate fire"
	cont "technique!"
	para "Don't waste it on"
	line "water POKéMON!"
	done

.BlaineTMText:
	text "TM38 contains"
	line "FIRE BLAST!"
	para "Teach it to fire-"
	line "type POKéMON!"
	para "CHARMELEON or"
	line "PONYTA would be"
	cont "good bets!"
	done

.GatesCallback:
	scall .Gates
	endcallback

.Gates:
	cinnabar_gate EVENT_CINNABAR_GYM_GATE1_UNLOCKED, 9, 3, $54
	cinnabar_gate EVENT_CINNABAR_GYM_GATE2_UNLOCKED, 6, 3, $54
	cinnabar_gate EVENT_CINNABAR_GYM_GATE3_UNLOCKED, 6, 6, $54
	cinnabar_gate EVENT_CINNABAR_GYM_GATE4_UNLOCKED, 3, 8, $5f
	cinnabar_gate EVENT_CINNABAR_GYM_GATE5_UNLOCKED, 2, 6, $54
	cinnabar_gate EVENT_CINNABAR_GYM_GATE6_UNLOCKED, 2, 3, $54
	end

.Quiz1Script:
	cinnabar_quiz 1, .QuizIntroText, YES, CINNABARGYM_NERD2, .NerdLeft, RIGHT, .Nerd2Battle

.Quiz2Script:
	cinnabar_quiz 2, .QuizShortIntroText, NO, CINNABARGYM_NERD3, .NerdLeftUp, DOWN, .Nerd3Battle

.Quiz3Script:
	cinnabar_quiz 3, .QuizShortIntroText, NO, CINNABARGYM_NERD4, .NerdLeft, RIGHT, .Nerd4Battle

.Quiz4Script:
	cinnabar_quiz 4, .QuizShortIntroText, NO, CINNABARGYM_NERD5, .NerdLeft, RIGHT, .Nerd5Battle

.Quiz5Script:
	cinnabar_quiz 5, .QuizShortIntroText, YES, CINNABARGYM_NERD6, .NerdLeft, RIGHT, .Nerd6Battle

.Quiz6Script:
	cinnabar_quiz 6, .QuizShortIntroText, NO, CINNABARGYM_NERD7, .NerdLeft, RIGHT, .Nerd7Battle

.Nerd1Script:
	cinnabar_nerd EVENT_BEAT_CINNABAR_GYM_TRAINER_0, 0, .Nerd1
.Nerd1Battle:
	cinnabar_nerd_battle SUPER_NERD, 9, EVENT_BEAT_CINNABAR_GYM_TRAINER_0, EVENT_CINNABAR_GYM_GATE0_UNLOCKED, .Nerd1

.Nerd2Script:
	cinnabar_nerd EVENT_BEAT_CINNABAR_GYM_TRAINER_1, EVENT_CINNABAR_GYM_GATE1_UNLOCKED, .Nerd2
.Nerd2Battle:
	cinnabar_nerd_battle BURGLAR, 4, EVENT_BEAT_CINNABAR_GYM_TRAINER_1, EVENT_CINNABAR_GYM_GATE1_UNLOCKED, .Nerd2

.Nerd3Script:
	cinnabar_nerd EVENT_BEAT_CINNABAR_GYM_TRAINER_2, EVENT_CINNABAR_GYM_GATE2_UNLOCKED, .Nerd3
.Nerd3Battle:
	cinnabar_nerd_battle SUPER_NERD, 10, EVENT_BEAT_CINNABAR_GYM_TRAINER_2, EVENT_CINNABAR_GYM_GATE2_UNLOCKED, .Nerd3

.Nerd4Script:
	cinnabar_nerd EVENT_BEAT_CINNABAR_GYM_TRAINER_3, EVENT_CINNABAR_GYM_GATE3_UNLOCKED, .Nerd4
.Nerd4Battle:
	cinnabar_nerd_battle BURGLAR, 5, EVENT_BEAT_CINNABAR_GYM_TRAINER_3, EVENT_CINNABAR_GYM_GATE3_UNLOCKED, .Nerd4

.Nerd5Script:
	cinnabar_nerd EVENT_BEAT_CINNABAR_GYM_TRAINER_4, EVENT_CINNABAR_GYM_GATE4_UNLOCKED, .Nerd5
.Nerd5Battle:
	cinnabar_nerd_battle SUPER_NERD, 11, EVENT_BEAT_CINNABAR_GYM_TRAINER_4, EVENT_CINNABAR_GYM_GATE4_UNLOCKED, .Nerd5

.Nerd6Script:
	cinnabar_nerd EVENT_BEAT_CINNABAR_GYM_TRAINER_5, EVENT_CINNABAR_GYM_GATE5_UNLOCKED, .Nerd6
.Nerd6Battle:
	cinnabar_nerd_battle BURGLAR, 6, EVENT_BEAT_CINNABAR_GYM_TRAINER_5, EVENT_CINNABAR_GYM_GATE5_UNLOCKED, .Nerd6

.Nerd7Script:
	cinnabar_nerd EVENT_BEAT_CINNABAR_GYM_TRAINER_6, EVENT_CINNABAR_GYM_GATE6_UNLOCKED, .Nerd7
.Nerd7Battle:
	cinnabar_nerd_battle SUPER_NERD, 12, EVENT_BEAT_CINNABAR_GYM_TRAINER_6, EVENT_CINNABAR_GYM_GATE6_UNLOCKED, .Nerd7

.NerdLeftUp:
	step_left
	step_up
	step_end

.NerdLeft:
	step_left
	step_end

.Nerd1SeenText:
	text "Do you know how"
	line "hot POKéMON fire"
	cont "breath can get?"
	done

.Nerd1BeatenText:
	text "Yow!"
	line "Hot, hot, hot!"
	done

.Nerd1AfterText:
	text "Fire, or to be"
	line "more precise,"
	cont "combustion..."

	para "Blah, blah, blah,"
	line "blah..."
	done

.Nerd2SeenText:
	text "I was a thief, but"
	line "I became straight"
	cont "as a trainer!"
	done

.Nerd2BeatenText:
	text "I"
	line "surrender!"
	done

.Nerd2AfterText:
	text "I can't help"
	line "stealing other"
	cont "people's POKéMON!"
	done

.Nerd2GateText:
	text "This GYM is also"
	line "known as the QUIZ"
	cont "GYM."

	para "You have to take a"
	line "quiz if you want"
	cont "to see BLAINE."

	para "You don't have to"
	line "fight us if you"
	cont "get it right."
	done

.Nerd3SeenText:
	text "You can't win!"
	line "I have studied"
	cont "POKéMON totally!"
	done

.Nerd3BeatenText:
	text "Waah!"
	line "My studies!"
	done

.Nerd3AfterText:
	text "My theories are"
	line "too complicated"
	cont "for you!"
	done

.Nerd3GateText:
	text "Think you can do"
	line "it?"
	done

.Nerd4SeenText:
	text "I just like using"
	line "fire POKéMON!"
	done

.Nerd4BeatenText:
	text "Too hot"
	line "to handle!"
	done

.Nerd4AfterText:
	text "I wish there was"
	line "a thief POKéMON!"
	cont "I'd use that!"
	done

.Nerd4GateText:
	text "This one's tricky!"
	done

.Nerd5SeenText:
	text "I know why BLAINE"
	line "became a trainer!"
	done

.Nerd5BeatenText:
	text "Ow!"
	done

.Nerd5AfterText:
	text "BLAINE was lost"
	line "in the mountains"
	cont "when a fiery bird"
	cont "POKéMON appeared."

	para "Its light enabled"
	line "BLAINE to find"
	cont "his way down!"
	done

.Nerd5GateText:
	text "POKéMON enjoy"
	line "quizzes too!"
	done

.Nerd6SeenText:
	text "I've been to many"
	line "GYMs, but this is"
	cont "my favorite!"
	done

.Nerd6BeatenText:
	text "Yowza!"
	line "Too hot!"
	done

.Nerd6AfterText:
	text "Us fire POKéMON"
	line "fans like PONYTA"
	cont "and NINETALES!"
	done

.Nerd6GateText:
	text "I like it here at"
	line "QUIZ GYM."
	done

.Nerd7SeenText:
	text "Fire is weak"
	line "against H2O!"
	done

.Nerd7BeatenText:
	text "Oh!"
	line "Snuffed out!"
	done

.Nerd7AfterText:
	text "Water beats fire!"
	line "But, fire melts"
	cont "ice POKéMON!"
	done

.Nerd7GateText:
	text "This is the last"
	line "question."
	done

.QuizIntroText:
	text "POKéMON Quiz!"

	para "Get it right and"
	line "the door opens to"
	cont "the next room!"

	para "Get it wrong and"
	line "face the trainer"
	cont "blocking the way!"

	para "If you want to"
	line "conserve your"
	cont "POKéMON for the"
	cont "GYM LEADER..."

	para "Then get it right!"
	line "Here we go!"
	done

.QuizShortIntroText:
	text "POKéMON Quiz!"
	line "Test your skill!"
	done

.Quiz1Text:
	text "CATERPIE evolves"
	line "into BUTTERFREE?"
	done

.Quiz2Text:
	text "There are 9"
	line "certified POKéMON"
	cont "LEAGUE BADGEs?"
	done

.Quiz3Text:
	text "POLIWAG evolves 3"
	line "times?"
	done

.Quiz4Text:
	text "Are thunder moves"
	line "effective against"
	cont "ground element-"
	cont "type POKéMON?"
	done

.Quiz5Text:
	text "POKéMON of the"
	line "same kind and"
	cont "level are not"
	cont "identical?"
	done

.Quiz6Text:
	text "TM28 contains"
	line "TOMBSTONER?"
	done

.QuizCorrectText:
	text "You're absolutely"
	line "correct!"

	para "Go on through!"
	done

.QuizIncorrectText:
	text "Sorry! Bad call!"
	done

.GuideScript:
	checkevent EVENT_BEAT_BLAINE
	iftrue_jumptextfaceplayer .GuidePostText
	jumptextfaceplayer .GuidePreText

.GuidePreText:
	text "Yo! Champ in"
	line "making!"
	para "The hot-headed"
	line "BLAINE is a fire"
	cont "POKéMON pro!"
	para "Douse his spirits"
	line "with water!"
	para "You better take"
	line "some BURN HEALs!"
	done

.GuidePostText:
	text "<PLAYER>! You beat"
	line "that fire brand!"
	done

.StatueScript:
	gym_statue BLAINE, 1, EVENT_BEAT_BLAINE
