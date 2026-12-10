Route24_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/Route24.asm"

	def_coord_events
	coord_event 10, 15, SCENE_ALWAYS, .RocketStops

	def_bg_events

	def_object_events
	object_event 11, 15, SPRITE_ACE_TRAINER_M, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, .RocketScript, EVENT_HIDE_NUGGET_BRIDGE_GUY ; TEXT_ROUTE24_COOLTRAINER_M1, OPP_ROCKET, 6
	object_event 5, 20, SPRITE_ACE_TRAINER_M, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, .CooltrainerM2Trainer, -1 ; TEXT_ROUTE24_COOLTRAINER_M2, OPP_JR_TRAINER_M, 2
	object_event 11, 19, SPRITE_ACE_TRAINER_M, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 1, .CooltrainerM3Trainer, -1 ; TEXT_ROUTE24_COOLTRAINER_M3, OPP_JR_TRAINER_M, 3
	object_event 10, 22, SPRITE_ACE_TRAINER_F, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 1, .CooltrainerF1Trainer, -1 ; TEXT_ROUTE24_COOLTRAINER_F1, OPP_LASS, 7
	object_event 11, 25, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 1, .Youngster1Trainer, -1 ; TEXT_ROUTE24_YOUNGSTER1, OPP_YOUNGSTER, 4
	object_event 10, 28, SPRITE_ACE_TRAINER_F, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 1, .CooltrainerF2Trainer, -1 ; TEXT_ROUTE24_COOLTRAINER_F2, OPP_LASS, 8
	object_event 11, 31, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 1, .Youngster2Trainer, -1 ; TEXT_ROUTE24_YOUNGSTER2, OPP_BUG_CATCHER, 9
	tmhmball_event 10, 5, TM_THUNDER_WAVE, EVENT_HIDE_ROUTE_24_ITEM ; TEXT_ROUTE24_TM_THUNDER_WAVE
	object_event 6, 5, SPRITE_ACE_TRAINER_M, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, .DamianScript, -1 ; TEXT_ROUTE24_COOLTRAINER_M4

.CooltrainerM2SeenText:
	text "I saw your feat"
	line "from the grass!"
	done

.CooltrainerM2BeatenText:
	text "I"
	line "thought not!"
	done

.CooltrainerM2Trainer:
	generictrainer CAMPER, 2, EVENT_BEAT_ROUTE_24_TRAINER_0, .CooltrainerM2SeenText, .CooltrainerM2BeatenText
	text "I hid because the"
	line "people on the"
	cont "bridge scared me!"
	done

.CooltrainerM3SeenText:
	text "OK! I'm No. 5!"
	line "I'll stomp you!"
	done

.CooltrainerM3BeatenText:
	text "Whoa!"
	line "Too much!"
	done

.CooltrainerM3Trainer:
	generictrainer CAMPER, 3, EVENT_BEAT_ROUTE_24_TRAINER_1, .CooltrainerM3SeenText, .CooltrainerM3BeatenText
	text "I did my best, I"
	line "have no regrets!"
	done

.CooltrainerF1SeenText:
	text "I'm No. 4!"
	line "Getting tired?"
	done

.CooltrainerF1BeatenText:
	text "I lost"
	line "too!"
	done

.CooltrainerF1Trainer:
	generictrainer LASS, 7, EVENT_BEAT_ROUTE_24_TRAINER_2, .CooltrainerF1SeenText, .CooltrainerF1BeatenText
	text "I did my best, so"
	line "I've no regrets!"
	done

.Youngster1SeenText:
	text "Here's No. 3!"
	line "I won't be easy!"
	done

.Youngster1BeatenText:
	text "Ow!"
	line "Stomped flat!"
	done

.Youngster1Trainer:
	generictrainer YOUNGSTER, 4, EVENT_BEAT_ROUTE_24_TRAINER_3, .Youngster1SeenText, .Youngster1BeatenText
	text "I did my best, I"
	line "have no regrets!"
	done

.CooltrainerF2SeenText:
	text "I'm second!"
	line "Now it's serious!"
	done

.CooltrainerF2BeatenText:
	text "How could I"
	line "lose?"
	done

.CooltrainerF2Trainer:
	generictrainer LASS, 8, EVENT_BEAT_ROUTE_24_TRAINER_4, .CooltrainerF2SeenText, .CooltrainerF2BeatenText
	text "I did my best, I"
	line "have no regrets!"
	done

.Youngster2SeenText:
	text "This is NUGGET"
	line "BRIDGE! Beat us 5"
	cont "trainers and win"
	cont "a fabulous prize!"
	para "Think you got"
	line "what it takes?"
	done

.Youngster2BeatenText:
	text "Whoo!"
	line "Good stuff!"
	done

.Youngster2Trainer:
	generictrainer BUG_CATCHER, 9, EVENT_BEAT_ROUTE_24_TRAINER_5, .Youngster2SeenText, .Youngster2BeatenText
	text "I did my best, I"
	line "have no regrets!"
	done

.RocketStops:
	checkevent EVENT_GOT_NUGGET
	iftrue DoNothingScript
	scall .Nugget
	checkevent EVENT_GOT_NUGGET
	iftrue DoNothingScript
	applyonemovement PLAYER, step_down ; bag full: Yellow walks the player back
	end

.RocketScript:
	faceplayer
	checkevent EVENT_GOT_NUGGET
	iftrue_jumptext .TopLeaderText
.Nugget:
	opentext
	writetext .ContestText
	promptbutton
	verbosegiveitem NUGGET, iffalse_jumpopenedtext .NoRoomText
	setevent EVENT_GOT_NUGGET
	writetext .JoinTeamRocketText
	waitbutton
	closetext
	winlosstext .DefeatedText, 0
	loadtrainer GRUNTM, 6
	startbattle
	reloadmapafterbattle
	setevent EVENT_BEAT_ROUTE24_ROCKET
	jumptext .TopLeaderText

.DamianScript:
	offer_mon EVENT_GOT_CHARMANDER_ON_ROUTE_24, CHARMANDER, 10, .DamianOfferText, .DamianThanksText, .DamianRefusedText, .DamianAfterText

.ContestText:
	text "Congratulations!"
	line "You beat our 5"
	cont "contest trainers!"

	para "You just earned a"
	line "fabulous prize!"
	done

.NoRoomText:
	text "You don't have"
	line "any room!"
	done

.JoinTeamRocketText:
	text "By the way, would"
	line "you like to join"
	cont "TEAM ROCKET?"

	para "We're a group"
	line "dedicated to evil"
	cont "using POKéMON!"

	para "Want to join?"

	para "Are you sure?"

	para "Come on, join us!"

	para "I'm telling you"
	line "to join!"

	para "OK, you need"
	line "convincing!"

	para "I'll make you an"
	line "offer you can't"
	cont "refuse!"
	done

.DefeatedText:
	text "Arrgh!"
	line "You are good!"
	done

.TopLeaderText:
	text "With your ability,"
	line "you could become"
	cont "a top leader in"
	cont "TEAM ROCKET!"
	done

.DamianOfferText:
	text "I'm not good at"
	line "raising POKéMON."

	para "I should release"
	line "my CHARMANDER"
	cont "because I haven't"
	cont "raised it well..."

	para "If you promise me"
	line "you'll care for"
	cont "it, it's yours."
	done

.DamianThanksText:
	text "Take good care of"
	line "my CHARMANDER!"
	done

.DamianRefusedText:
	text "Oh... I'd better"
	line "release it then."
	done

.DamianAfterText:
	text "How's CHARMANDER"
	line "doing?"
	done
