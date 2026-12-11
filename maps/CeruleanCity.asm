CeruleanCity_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/CeruleanCity.asm"

	def_coord_events
	coord_event 20,  6, SCENE_ALWAYS, .RivalScript
	coord_event 21,  6, SCENE_ALWAYS, .RivalScript
	coord_event 30,  7, SCENE_ALWAYS, .RocketAboveScript
	coord_event 30,  9, SCENE_ALWAYS, .RocketBelowScript

	def_bg_events
	bg_event 23, 19, BGEVENT_JUMPTEXT, .SignText ; TEXT_CERULEANCITY_SIGN
	bg_event 17, 29, BGEVENT_JUMPTEXT, .TrainerTipsText ; TEXT_CERULEANCITY_TRAINER_TIPS
	bg_event 26, 25, BGEVENT_JUMPSTD, martsign ; TEXT_CERULEANCITY_MART_SIGN
	bg_event 20, 17, BGEVENT_JUMPSTD, pokecentersign ; TEXT_CERULEANCITY_POKECENTER_SIGN
	bg_event 11, 25, BGEVENT_JUMPTEXT, .BikeshopSignText ; TEXT_CERULEANCITY_BIKESHOP_SIGN
	bg_event 27, 21, BGEVENT_JUMPTEXT, .GymSignText ; TEXT_CERULEANCITY_GYM_SIGN
	bg_event 15,  8, BGEVENT_ITEM + RARE_CANDY, EVENT_CERULEAN_CITY_HIDDEN_RARE_CANDY ; HiddenItems

	def_object_events
	object_event 20, 2, SPRITE_BLUE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .RivalPreBattleText, EVENT_HIDE_CERULEAN_RIVAL
	object_event 30, 8, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, .RocketScript, EVENT_HIDE_CERULEAN_ROCKET
	object_event 31, 20, SPRITE_ACE_TRAINER_M, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .CooltrainerMText, -1 ; TEXT_CERULEANCITY_COOLTRAINER_M
	object_event 15, 18, SPRITE_SUPER_NERD, SPRITEMOVEDATA_WALK_UP_DOWN, 2, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .SuperNerd1Text, -1 ; TEXT_CERULEANCITY_SUPER_NERD1
	object_event 9, 21, SPRITE_SUPER_NERD, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 2, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .SuperNerd2Text, -1 ; TEXT_CERULEANCITY_SUPER_NERD2
	object_event 28, 12, SPRITE_OFFICER_F, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Guard1Text, EVENT_HIDE_CERULEAN_GUARD_1 ; TEXT_CERULEANCITY_GUARD1
	object_event 29, 26, SPRITE_ACE_TRAINER_F, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, .CooltrainerF1Script, -1
	object_event 28, 26, SPRITE_BALL_CUT_TREE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, PAL_NPC_ENV_RED, OBJECTTYPE_SCRIPT, 0, .ElectrodeScript, -1
	object_event 9, 27, SPRITE_ACE_TRAINER_F, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 2, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .CooltrainerF2Text, -1 ; TEXT_CERULEANCITY_COOLTRAINER_F2
	object_event 4, 12, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .SuperNerd3Text, EVENT_HIDE_CERULEAN_CAVE_GUY ; TEXT_CERULEANCITY_SUPER_NERD3
	object_event 27, 12, SPRITE_OFFICER_F, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Guard2Text, EVENT_HIDE_CERULEAN_GUARD_2 ; TEXT_CERULEANCITY_GUARD2
	cuttree_event 19, 28, -1

	object_const_def
	const CERULEANCITY_RIVAL
	const CERULEANCITY_ROCKET
	const_skip 3
	const CERULEANCITY_GUARD1
	const_skip 4
	const CERULEANCITY_GUARD2

; The rival comes down the bridge to the player at (20,6) or (21,6).
.RivalScript:
	checkevent EVENT_BEAT_CERULEAN_RIVAL
	iftruefwd .rival_done
	playmusic MUSIC_RIVAL_ENCOUNTER
	readvar VAR_XCOORD
	ifequalfwd 20, .rival_left
	moveobject CERULEANCITY_RIVAL, 21, 2
.rival_left
	appear CERULEANCITY_RIVAL
	setevent EVENT_HIDE_CERULEAN_RIVAL ; hidden again after a loss, as in Yellow
	applymovement CERULEANCITY_RIVAL, .RivalDown3
	turnobject PLAYER, UP
	showtext .RivalPreBattleText
	winlosstext .RivalDefeatedText, .RivalVictoryText
	loadtrainer RIVAL0, 3
	startbattle
	dontrestartmapmusic
	reloadmapafterbattle
	setevent EVENT_BEAT_CERULEAN_RIVAL
	playmusic MUSIC_RIVAL_AFTER
	turnobject CERULEANCITY_RIVAL, DOWN
	showtext .RivalIWentToBillsText
	readvar VAR_XCOORD
	ifequalfwd 20, .rival_right
	applymovement CERULEANCITY_RIVAL, .RivalExitLeft
	sjumpfwd .rival_gone
.rival_right
	applymovement CERULEANCITY_RIVAL, .RivalExitRight
.rival_gone
	disappear CERULEANCITY_RIVAL
	playmapmusic
.rival_done
	end

.RivalExitLeft:
	step_left
	step_down
	step_down
	step_down
	step_down
	step_down
	step_down
	step_end

.RivalExitRight:
	step_right
	step_down
	step_down
	step_down
	step_down
	step_down
	step_down
	step_end

.RivalDown3:
	step_down
	step_down
	step_down
	step_end

; The thief catches the player beside him, above or below.
.RocketAboveScript:
	checkevent EVENT_BEAT_CERULEAN_ROCKET_THIEF
	iftruefwd .rocket_done
	turnobject PLAYER, DOWN
	turnobject CERULEANCITY_ROCKET, UP
	sjumpfwd .RocketBattle

.RocketBelowScript:
	checkevent EVENT_BEAT_CERULEAN_ROCKET_THIEF
	iftruefwd .rocket_done
	turnobject PLAYER, UP
	turnobject CERULEANCITY_ROCKET, DOWN
	sjumpfwd .RocketBattle

.RocketScript:
	faceplayer
	checkevent EVENT_BEAT_CERULEAN_ROCKET_THIEF
	iftruefwd .RocketReturnsTM
.RocketBattle:
	showtext .RocketText
	playmusic MUSIC_ROCKET_ENCOUNTER ; Yellow's sighting theme
	winlosstext .RocketIGiveUpText, 0
	loadtrainer GRUNTM, 5
	startbattle
	reloadmapafterbattle
	setevent EVENT_BEAT_CERULEAN_ROCKET_THIEF
.RocketReturnsTM:
	opentext
	writetext .RocketIllReturnTheTMText
	promptbutton
	verbosegivetmhm TM_DIG
	writetext .RocketIBetterGetMovingText
	waitbutton
	closetext
	special Special_FadeBlackQuickly
	appear CERULEANCITY_GUARD1
	disappear CERULEANCITY_GUARD2
	disappear CERULEANCITY_ROCKET
	special Special_ReloadSpritesNoPalettes
	pause 15
	special Special_FadeInQuickly
.rocket_done
	end

.CooltrainerF1Script: ; Yellow's odds, in 64ths
	faceplayer
	random 64
	ifgreater 44, .SonicboomText
	ifgreater 24, .TackleText
	jumptext .SwiftText

.SonicboomText:
	jumptext .CooltrainerF1SonicboomText
.TackleText:
	jumptext .CooltrainerF1TackleText

.ElectrodeScript:
	random 64
	ifgreater 44, .SnoozeText
	ifgreater 29, .LoafingText
	ifgreater 14, .TurnedAwayText
	jumptext .ElectrodeIgnoredOrdersText

.SnoozeText:
	jumptext .ElectrodeTookASnoozeText
.LoafingText:
	jumptext .ElectrodeIsLoafingAroundText
.TurnedAwayText:
	jumptext .ElectrodeTurnedAwayText

.RivalPreBattleText:
	text "<RIVAL>: Yo!"
	line "<PLAYER>!"

	para "You're still"
	line "struggling along"
	cont "back here?"

	para "I'm doing great!"
	line "I caught a bunch"
	cont "of strong and"
	cont "smart POKéMON!"

	para "Here, let me see"
	line "what you caught,"
	cont "<PLAYER>!"
	done

.RivalDefeatedText:
	text "Hey!"
	line "Take it easy!"
	cont "You won already!"
	done

.RivalIWentToBillsText:
	text "<RIVAL>: Hey,"
	line "guess what?"

	para "I went to BILL's"
	line "and got him to"
	cont "show me his rare"
	cont "POKéMON!"

	para "That added a lot"
	line "of pages to my"
	cont "POKéDEX!"

	para "After all, BILL's"
	line "world famous as a"
	cont "POKéMANIAC!"

	para "He invented the"
	line "POKéMON Storage"
	cont "System on PC!"

	para "Since you're using"
	line "his system, go"
	cont "thank him!"

	para "Well, I better"
	line "get rolling!"
	cont "Smell ya later!"
	done

.RocketText:
	text "Hey! Stay out!"
	line "It's not your"
	cont "yard! Huh? Me?"

	para "I'm an innocent"
	line "bystander! Don't"
	cont "you believe me?"
	done

.RocketIGiveUpText:
	text "Stop!"
	line "I give up! I'll"
	cont "leave quietly!"
	done

.RocketIllReturnTheTMText:
	text "OK! I'll return"
	line "the TM I stole!"
	done

.RocketIBetterGetMovingText:
	text "I better get"
	line "moving! Bye!"
	done

.CooltrainerF1SonicboomText:
	text "OK! ELECTRODE!"
	line "Use SONICBOOM!"
	cont "Please ELECTRODE,"
	cont "pay attention!"
	done

.CooltrainerF1TackleText:
	text "ELECTRODE, TACKLE!"
	line "No! You blew it"
	cont "again!"
	done

.SwiftText:
	text "ELECTRODE, SWIFT!"
	line "No! That's wrong!"

	para "Training POKéMON"
	line "is difficult!"

	para "Your POKéMON's"
	line "obedience depends"
	cont "on your abilities"
	cont "as a trainer!"
	done

.ElectrodeTookASnoozeText:
	text "ELECTRODE took a"
	line "snooze..."
	done

.ElectrodeIsLoafingAroundText:
	text "ELECTRODE is"
	line "loafing around..."
	done

.ElectrodeTurnedAwayText:
	text "ELECTRODE turned"
	line "away..."
	done

.ElectrodeIgnoredOrdersText:
	text "ELECTRODE"
	line "ignored orders..."
	done

.CooltrainerMText:
	text "You're a trainer"
	line "too? Collecting,"
	cont "fighting, it's a"
	cont "tough life."
	done

.SuperNerd1Text:
	text "That bush in"
	line "front of the shop"
	cont "is in the way."
	para "There might be a"
	line "way around."
	done

.SuperNerd2Text:
	text "You're making an"
	line "encyclopedia on"
	cont "POKéMON? That"
	cont "sounds amusing."
	done

.Guard1Text:
	text "These poor people"
	line "here were robbed."
	para "We're positive"
	line "that TEAM ROCKET"
	cont "is behind this"
	cont "terrible deed."
	para "Even our POLICE"
	line "FORCE has trouble"
	cont "with the ROCKETs!"
	done

.CooltrainerF2Text:
	text "I want a bright"
	line "red BICYCLE!"
	para "I'll keep it at"
	line "home, so it won't"
	cont "get dirty!"
	done

.SuperNerd3Text:
	text "This is CERULEAN"
	line "CAVE! Horribly"
	cont "strong POKéMON"
	cont "live in there!"
	para "The POKéMON LEAGUE"
	line "champion is the"
	cont "only person who"
	cont "is allowed in!"
	done

.Guard2Text:
	text "These poor people"
	line "here were robbed."
	para "We're positive"
	line "that TEAM ROCKET"
	cont "is behind this"
	cont "terrible deed."
	para "Even our POLICE"
	line "FORCE has trouble"
	cont "with the ROCKETs!"
	done

.SignText:
	text "CERULEAN CITY"
	line "A Mysterious,"
	cont "Blue Aura"
	cont "Surrounds It"
	done

.TrainerTipsText:
	text "TRAINER TIPS"
	para "Pressing B Button"
	line "during evolution"
	cont "cancels the whole"
	cont "process."
	done

.BikeshopSignText:
	text "Grass and caves"
	line "handled easily!"
	cont "BIKE SHOP"
	done

.GymSignText:
	text "CERULEAN CITY"
	line "POKéMON GYM"
	cont "LEADER: MISTY"
	para "The Tomboyish"
	line "Mermaid!"
	done

.RivalVictoryText:
	text "Heh!"
	line "You're no match"
	cont "for my genius!"
	done
