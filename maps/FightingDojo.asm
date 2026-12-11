FightingDojo_MapScriptHeader:
	def_scene_scripts
	scene_script DoNothingScript, SCENE_FIGHTINGDOJO_MASTER
	scene_script DoNothingScript, SCENE_FIGHTINGDOJO_NOOP

	def_callbacks

INCLUDE "data/maps/yellow_warps/FightingDojo.asm"

	def_coord_events
	coord_event 4, 3, SCENE_FIGHTINGDOJO_MASTER, .MasterStopsYouScript

	def_bg_events
	bg_event  3,  9, BGEVENT_JUMPTEXT, .FightingDojoText ; PrintFightingDojoText
	bg_event  6,  9, BGEVENT_JUMPTEXT, .FightingDojoText ; PrintFightingDojoText
	bg_event  4,  0, BGEVENT_JUMPTEXT, .EnemiesOnEverySideText ; PrintFightingDojoText2
	bg_event  5,  0, BGEVENT_JUMPTEXT, .WhatGoesAroundComesAroundText ; PrintFightingDojoText3

	def_object_events
	object_event 5, 3, SPRITE_HIKER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, .KarateMasterScript, -1 ; TEXT_FIGHTINGDOJO_KARATE_MASTER, OPP_BLACKBELT, 1
	object_event 3, 4, SPRITE_HIKER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, .Blackbelt1Trainer, -1 ; TEXT_FIGHTINGDOJO_BLACKBELT1, OPP_BLACKBELT, 2
	object_event 3, 6, SPRITE_HIKER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, .Blackbelt2Trainer, -1 ; TEXT_FIGHTINGDOJO_BLACKBELT2, OPP_BLACKBELT, 3
	object_event 5, 5, SPRITE_HIKER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, .Blackbelt3Trainer, -1 ; TEXT_FIGHTINGDOJO_BLACKBELT3, OPP_BLACKBELT, 4
	object_event 5, 7, SPRITE_HIKER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, .Blackbelt4Trainer, -1 ; TEXT_FIGHTINGDOJO_BLACKBELT4, OPP_BLACKBELT, 5
	object_event 4, 1, SPRITE_BALL_CUT_TREE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, PAL_NPC_ENV_RED, OBJECTTYPE_SCRIPT, 0, .HitmonleePokeBallScript, EVENT_HIDE_FIGHTING_DOJO_GIFT_1 ; TEXT_FIGHTINGDOJO_HITMONLEE_POKE_BALL
	object_event 5, 1, SPRITE_BALL_CUT_TREE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, PAL_NPC_ENV_RED, OBJECTTYPE_SCRIPT, 0, .HitmonchanPokeBallScript, EVENT_HIDE_FIGHTING_DOJO_GIFT_2 ; TEXT_FIGHTINGDOJO_HITMONCHAN_POKE_BALL

	object_const_def
	const FIGHTINGDOJO_KARATE_MASTER

.MasterStopsYouScript:
	turnobject PLAYER, RIGHT
	turnobject FIGHTINGDOJO_KARATE_MASTER, LEFT
	sjumpfwd .MasterBattle

.KarateMasterScript:
	faceplayer
	checkevent EVENT_DEFEATED_FIGHTING_DOJO
	iftrue_jumptext .StayAndTrainText
	checkevent EVENT_BEAT_KARATE_MASTER
	iftrue_jumptext .GiveYouAPokemonText
.MasterBattle:
	showtext .KarateMasterText
	playmusic MUSIC_YOUNGSTER_ENCOUNTER ; Yellow's sighting theme
	winlosstext .KarateMasterBeatenText, 0
	loadtrainer BLACKBELT_T, 1
	startbattle
	reloadmapafterbattle
	faceplayer
	setevent EVENT_BEAT_KARATE_MASTER
	setevent EVENT_BEAT_FIGHTING_DOJO_TRAINER_0
	setevent EVENT_BEAT_FIGHTING_DOJO_TRAINER_1
	setevent EVENT_BEAT_FIGHTING_DOJO_TRAINER_2
	setevent EVENT_BEAT_FIGHTING_DOJO_TRAINER_3
	setscene SCENE_FIGHTINGDOJO_NOOP
	jumptext .GiveYouAPokemonText

.KarateMasterText:
	text "Grunt!"

	para "I am the KARATE"
	line "MASTER! I am the"
	cont "LEADER here!"

	para "You wish to"
	line "challenge us?"
	cont "Expect no mercy!"

	para "Fwaaa!"
	done

.KarateMasterBeatenText:
	text "Hwa!"
	line "Arrgh! Beaten!"
	done

.GiveYouAPokemonText:
	text "Indeed, I have"
	line "lost!"

	para "But, I beseech"
	line "you, do not take"
	cont "our emblem as"
	cont "your trophy!"

	para "In return, I will"
	line "give you a prized"
	cont "fighting POKéMON!"

	para "Choose whichever"
	line "one you like!"
	done

.StayAndTrainText:
	text "Ho!"

	para "Stay and train at"
	line "Karate with us!"
	done

.Blackbelt1SeenText:
	text "Hoargh! Take your"
	line "shoes off!"
	done

.Blackbelt1BeatenText:
	text "I give"
	line "up!"
	done

.Blackbelt1Trainer:
	generictrainer BLACKBELT_T, 2, EVENT_BEAT_FIGHTING_DOJO_TRAINER_0, .Blackbelt1SeenText, .Blackbelt1BeatenText
	text "You wait 'til you"
	line "see our Master!"
	para "I'm a small fry"
	line "compared to him!"
	done

.Blackbelt2SeenText:
	text "I hear you're"
	line "good! Show me!"
	done

.Blackbelt2BeatenText:
	text "Judge!"
	line "1 point!"
	done

.Blackbelt2Trainer:
	generictrainer BLACKBELT_T, 3, EVENT_BEAT_FIGHTING_DOJO_TRAINER_1, .Blackbelt2SeenText, .Blackbelt2BeatenText
	text "Our Master is a"
	line "pro fighter!"
	done

.Blackbelt3SeenText:
	text "Nothing tough"
	line "frightens me!"
	para "I break boulders"
	line "for training!"
	done

.Blackbelt3BeatenText:
	text "Yow!"
	line "Stubbed fingers!"
	done

.Blackbelt3Trainer:
	generictrainer BLACKBELT_T, 4, EVENT_BEAT_FIGHTING_DOJO_TRAINER_2, .Blackbelt3SeenText, .Blackbelt3BeatenText
	text "The only thing"
	line "that frightens us"
	cont "is psychic power!"
	done

.Blackbelt4SeenText:
	text "Hoohah!"
	para "You're trespassing"
	line "in our FIGHTING"
	cont "DOJO!"
	done

.Blackbelt4BeatenText:
	text "Oof!"
	line "I give up!"
	done

.Blackbelt4Trainer:
	generictrainer BLACKBELT_T, 5, EVENT_BEAT_FIGHTING_DOJO_TRAINER_3, .Blackbelt4SeenText, .Blackbelt4BeatenText
	text "The prime fighters"
	line "across the land"
	cont "train here."
	done

.RefusedText:
	text "Better not get"
	line "greedy..."
	done

.HitmonleePokeBallScript:
	checkevent EVENT_GOT_HITMONLEE
	iftrue_jumptext .RefusedText
	checkevent EVENT_GOT_HITMONCHAN
	iftrue_jumptext .RefusedText
	gift_mon HITMONLEE, 30, .HitmonleePokeBallText, EVENT_GOT_HITMONLEE, EVENT_DEFEATED_FIGHTING_DOJO

.HitmonleePokeBallText:
	text "You want the"
	line "hard-kicking"
	cont "HITMONLEE?"
	done

.HitmonchanPokeBallScript:
	checkevent EVENT_GOT_HITMONLEE
	iftrue_jumptext .RefusedText
	checkevent EVENT_GOT_HITMONCHAN
	iftrue_jumptext .RefusedText
	gift_mon HITMONCHAN, 30, .HitmonchanPokeBallText, EVENT_GOT_HITMONCHAN, EVENT_DEFEATED_FIGHTING_DOJO

.HitmonchanPokeBallText:
	text "You want the"
	line "piston-punching"
	cont "HITMONCHAN?"
	done

.FightingDojoText:
	text "FIGHTING DOJO"
	done

.EnemiesOnEverySideText:
	text "Enemies on every"
	line "side!"
	done

.WhatGoesAroundComesAroundText:
	text "What goes around"
	line "comes around!"
	done
