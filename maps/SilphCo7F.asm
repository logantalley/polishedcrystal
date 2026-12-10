SilphCo7F_MapScriptHeader:
	def_scene_scripts
	scene_script DoNothingScript, SCENE_SILPHCO7F_RIVAL
	scene_script DoNothingScript, SCENE_SILPHCO7F_NOOP

	def_callbacks
	callback MAPCALLBACK_TILES, .CardKeyDoors

INCLUDE "data/maps/yellow_warps/SilphCo7F.asm"

	def_coord_events
	coord_event 3, 2, SCENE_SILPHCO7F_RIVAL, .RivalFarScript
	coord_event 3, 3, SCENE_SILPHCO7F_RIVAL, .RivalNearScript

	def_bg_events
	bg_event 10,  6, BGEVENT_IFNOTSET, .CardKeyDoor1
	bg_event 11,  6, BGEVENT_IFNOTSET, .CardKeyDoor1
	bg_event 20,  4, BGEVENT_IFNOTSET, .CardKeyDoor2
	bg_event 21,  4, BGEVENT_IFNOTSET, .CardKeyDoor2
	bg_event 20, 12, BGEVENT_IFNOTSET, .CardKeyDoor3
	bg_event 21, 12, BGEVENT_IFNOTSET, .CardKeyDoor3

	def_object_events
	object_event 1, 5, SPRITE_SILPH_EMPLOYEE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, .LaprasGuyScript, -1 ; TEXT_SILPHCO7F_SILPH_WORKER_M1
	object_event 13, 13, SPRITE_SILPH_EMPLOYEE, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, .SilphWorkerM2Script, -1 ; TEXT_SILPHCO7F_SILPH_WORKER_M2
	object_event 7, 10, SPRITE_SILPH_EMPLOYEE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, .SilphWorkerM3Script, -1 ; TEXT_SILPHCO7F_SILPH_WORKER_M3
	object_event 10, 8, SPRITE_LADY, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, .SilphWorkerM4Script, -1 ; TEXT_SILPHCO7F_SILPH_WORKER_M4
	object_event 13, 1, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, .Rocket1Trainer, EVENT_HIDE_SILPH_CO_7F_1 ; TEXT_SILPHCO7F_ROCKET1, OPP_ROCKET, 32
	object_event 2, 13, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, .ScientistTrainer, EVENT_HIDE_SILPH_CO_7F_2 ; TEXT_SILPHCO7F_SCIENTIST, OPP_SCIENTIST, 8
	object_event 20, 2, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, .Rocket2Trainer, EVENT_HIDE_SILPH_CO_7F_3 ; TEXT_SILPHCO7F_ROCKET2, OPP_ROCKET, 33
	object_event 19, 14, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, .Rocket3Trainer, EVENT_HIDE_SILPH_CO_7F_4 ; TEXT_SILPHCO7F_ROCKET3, OPP_ROCKET, 34
	object_event 3, 7, SPRITE_BLUE, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, DoNothingScript, EVENT_HIDE_SILPH_CO_7F_RIVAL ; TEXT_SILPHCO7F_RIVAL
	itemball_event 1, 9, CALCIUM, 1, EVENT_HIDE_SILPH_CO_7F_ITEM_1 ; TEXT_SILPHCO7F_CALCIUM
	tmhmball_event 24, 11, TM_SWORDS_DANCE, EVENT_HIDE_SILPH_CO_7F_ITEM_2 ; TEXT_SILPHCO7F_TM_SWORDS_DANCE

.CardKeyDoor1:
	card_key_door EVENT_SILPH_CO_7_UNLOCKED_DOOR1, 10, 6, $0e

.CardKeyDoor2:
	card_key_door EVENT_SILPH_CO_7_UNLOCKED_DOOR2, 20, 4, $0e

.CardKeyDoor3:
	card_key_door EVENT_SILPH_CO_7_UNLOCKED_DOOR3, 20, 12, $0e

.CardKeyDoors:
	card_key_lock EVENT_SILPH_CO_7_UNLOCKED_DOOR1, 10, 6, $54
	card_key_lock EVENT_SILPH_CO_7_UNLOCKED_DOOR2, 20, 4, $54
	card_key_lock EVENT_SILPH_CO_7_UNLOCKED_DOOR3, 20, 12, $54
	endcallback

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

.RivalFarScript: ; the player at (3,2): he stops below, then leaves right to the warp
	scall .RivalBattle
	applymovement SILPHCO7F_RIVAL, .RivalExitRight
	sjumpfwd .RivalLeaves

.RivalNearScript: ; the player at (3,3): he stops below, then walks around to the warp
	scall .RivalBattle
	applymovement SILPHCO7F_RIVAL, .RivalWalkAround
.RivalLeaves:
	disappear SILPHCO7F_RIVAL
	setscene SCENE_SILPHCO7F_NOOP
	playmapmusic
	end

.RivalBattle:
	turnobject PLAYER, DOWN
	playmusic MUSIC_RIVAL_ENCOUNTER
	showtext .RivalText
	readvar VAR_YCOORD
	ifequalfwd 3, .near
	applyonemovement SILPHCO7F_RIVAL, step_up
.near
	applymovement SILPHCO7F_RIVAL, .RivalUp3
	showtext .RivalWaitedHereText
	winlosstext .RivalDefeatedText, .RivalVictoryText
	setlasttalked SILPHCO7F_RIVAL
	load_rival RIVAL1, 5
	startbattle
	dontrestartmapmusic
	reloadmapafterbattle
	turnobject PLAYER, DOWN ; the reload resets facings
	setevent EVENT_BEAT_SILPH_CO_RIVAL
	playmusic MUSIC_RIVAL_AFTER
	showtext .RivalGoodLuckToYouText
	end

.RivalUp3:
	step_up
	step_up
	step_up
	step_end

.RivalExitRight:
	step_right
	step_right
	step_end

.RivalWalkAround:
	step_left
	step_up
	step_up
	step_right
	step_right
	step_right
	step_down
	step_end

.LaprasGuyScript:
	faceplayer
	checkevent EVENT_GOT_LAPRAS
	iftruefwd .GotLapras
	opentext
	writetext .HaveThisPokemonText
	promptbutton
	givepoke LAPRAS, 15
	iffalse_jumpopenedtext .BoxFullText
	setevent EVENT_GOT_LAPRAS
	jumpopenedtext .LaprasDescriptionText

.GotLapras:
	checkevent EVENT_BEAT_SILPH_CO_GIOVANNI
	iftrue_jumptext .SavedText
	jumptext .IsOurPresidentOkText

.BoxFullText:
	text_far _YellowBoxFullText
	text_end

.HaveThisPokemonText:
	text "Oh! Hi! You're"
	line "not a ROCKET! You"
	cont "came to save us?"
	cont "Why, thank you!"

	para "I want you to"
	line "have this POKéMON"
	cont "for saving us."
	done

.LaprasDescriptionText:
	text "It's LAPRAS. It's"
	line "very intelligent."

	para "We kept it in our"
	line "lab, but it will"
	cont "be much better"
	cont "off with you!"

	para "I think you will"
	line "be a good trainer"
	cont "for LAPRAS!"

	para "It's a good"
	line "swimmer. It'll"
	cont "give you a lift!"
	done

.IsOurPresidentOkText:
	text "TEAM ROCKET's"
	line "BOSS went to the"
	cont "boardroom! Is our"
	cont "PRESIDENT OK?"
	done

.SavedText:
	text "Saved at last!"
	line "Thank you!"
	done

.RivalText:
	text "<RIVAL>: What"
	line "kept you <PLAYER>?"
	done

.RivalWaitedHereText:
	text "<RIVAL>: Hahaha!"
	line "I thought you'd"
	cont "turn up if I"
	cont "waited here!"

	para "I guess TEAM"
	line "ROCKET slowed you"
	cont "down! Not that I"
	cont "care!"

	para "I saw you in"
	line "SAFFRON, so I"
	cont "decided to see if"
	cont "you got better!"
	done

.RivalDefeatedText:
	text "Oh-oh!"
	line "So, you are ready"
	cont "for BOSS ROCKET!"
	done

.RivalVictoryText:
	text "<RIVAL>: How can"
	line "I put this?"

	para "You're not good"
	line "enough to play"
	cont "with us big boys!"
	done

.RivalGoodLuckToYouText:
	text "Well, <PLAYER>!"

	para "I'm moving on up"
	line "and ahead!"

	para "By checking my"
	line "POKéDEX, I'm"
	cont "starting to see"
	cont "what's strong and"
	cont "how they evolve!"

	para "I'm going to the"
	line "POKéMON LEAGUE"
	cont "to boot out the"
	cont "ELITE FOUR!"

	para "I'll become the"
	line "world's most"
	cont "powerful trainer!"

	para "<PLAYER>, well"
	line "good luck to you!"
	cont "Don't sweat it!"
	cont "Smell ya!"
	done

.SilphWorkerM2BeforeText:
	text "TEAM ROCKET was"
	line "after the MASTER"
	cont "BALL which will"
	cont "catch any POKéMON!"
	done

.SilphWorkerM2AfterText:
	text "We canceled the"
	line "MASTER BALL"
	cont "project because"
	cont "of TEAM ROCKET."
	done

.SilphWorkerM2Script:
	checkevent EVENT_BEAT_SILPH_CO_GIOVANNI
	iftrue_jumptextfaceplayer .SilphWorkerM2AfterText
	jumptextfaceplayer .SilphWorkerM2BeforeText

.SilphWorkerM3BeforeText:
	text "It would be bad"
	line "if TEAM ROCKET"
	cont "took over SILPH"
	cont "or our POKéMON!"
	done

.SilphWorkerM3AfterText:
	text "Wow! You chased"
	line "off TEAM ROCKET"
	cont "all by yourself?"
	done

.SilphWorkerM3Script:
	checkevent EVENT_BEAT_SILPH_CO_GIOVANNI
	iftrue_jumptextfaceplayer .SilphWorkerM3AfterText
	jumptextfaceplayer .SilphWorkerM3BeforeText

.SilphWorkerM4BeforeText:
	text "You! It's really"
	line "dangerous here!"
	cont "You came to save"
	cont "me? You can't!"
	done

.SilphWorkerM4AfterText:
	text "Safe at last!"
	line "Oh thank you!"
	done

.SilphWorkerM4Script:
	checkevent EVENT_BEAT_SILPH_CO_GIOVANNI
	iftrue_jumptextfaceplayer .SilphWorkerM4AfterText
	jumptextfaceplayer .SilphWorkerM4BeforeText

.Rocket1SeenText:
	text "Aha! I smell a"
	line "little rat!"
	done

.Rocket1BeatenText:
	text "Lights"
	line "out!"
	done

.Rocket1Trainer:
	generictrainer GRUNTM, 32, EVENT_BEAT_SILPH_CO_7F_TRAINER_0, .Rocket1SeenText, .Rocket1BeatenText
	text "You won't find my"
	line "BOSS by just"
	cont "scurrying around!"
	done

.ScientistSeenText:
	text "Heheh!"
	para "You mistook me for"
	line "a SILPH worker?"
	done

.ScientistBeatenText:
	text "I'm"
	line "done!"
	done

.ScientistTrainer:
	generictrainer SCIENTIST, 8, EVENT_BEAT_SILPH_CO_7F_TRAINER_1, .ScientistSeenText, .ScientistBeatenText
	text "Despite your age,"
	line "you are a skilled"
	cont "trainer!"
	done

.Rocket2SeenText:
	text "I am one of the 4"
	line "ROCKET BROTHERS!"
	done

.Rocket2BeatenText:
	text "Aack!"
	line "Brothers, I lost!"
	done

.Rocket2Trainer:
	generictrainer GRUNTM, 33, EVENT_BEAT_SILPH_CO_7F_TRAINER_2, .Rocket2SeenText, .Rocket2BeatenText
	text "Doesn't matter."
	line "My brothers will"
	cont "repay the favor!"
	done

.Rocket3SeenText:
	text "A child intruder?"
	line "That must be you!"
	done

.Rocket3BeatenText:
	text "Fine!"
	line "I lost!"
	done

.Rocket3Trainer:
	generictrainer GRUNTM, 34, EVENT_BEAT_SILPH_CO_7F_TRAINER_3, .Rocket3SeenText, .Rocket3BeatenText
	text "Go on home"
	line "before my BOSS"
	cont "gets ticked off!"
	done
