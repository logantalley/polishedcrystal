; yellow-import: generated sha1 cae9cd7b0d5c5e8e14b58c59758dd64e8569b489 (edit freely; any edit keeps --apply from overwriting it)
; TODO(yellow): scripted — 5 item(s); see utils/yellow/README.md
Route24_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events

	def_coord_events

	def_bg_events

	def_object_events
	object_event 11, 15, SPRITE_ACE_TRAINER_M, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, Route24CooltrainerM1Script, EVENT_TOGGLE_NUGGET_BRIDGE_GUY ; trainer GRUNTM, GRUNT
	object_event  5, 20, SPRITE_ACE_TRAINER_M, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, GenericTrainerRoute24CooltrainerM2, -1
	object_event 11, 19, SPRITE_ACE_TRAINER_M, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 1, GenericTrainerRoute24CooltrainerM3, -1
	object_event 10, 22, SPRITE_LASS, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 1, GenericTrainerRoute24CooltrainerF1, -1
	object_event 11, 25, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 1, GenericTrainerRoute24Youngster1, -1
	object_event 10, 28, SPRITE_LASS, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 1, GenericTrainerRoute24CooltrainerF2, -1
	object_event 11, 31, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 1, GenericTrainerRoute24Youngster2, -1
	tmhmball_event 10,  5, TM_THUNDER_WAVE, EVENT_ROUTE_24_TM_THUNDER_WAVE
	object_event  6,  5, SPRITE_ACE_TRAINER_M, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, Route24CooltrainerM4TodoText, -1

	object_const_def
	const ROUTE24_COOLTRAINER_M1
	const ROUTE24_COOLTRAINER_M2
	const ROUTE24_COOLTRAINER_M3
	const ROUTE24_COOLTRAINER_F1
	const ROUTE24_YOUNGSTER1
	const ROUTE24_COOLTRAINER_F2
	const ROUTE24_YOUNGSTER2
	const ROUTE24_TM_THUNDER_WAVE
	const ROUTE24_COOLTRAINER_M4

Route24CooltrainerM1Script:
; TODO(yellow): scripted in Yellow (Route24CooltrainerM1Text): resets EVENT_NUGGET_REWARD_AVAILABLE; checks EVENT_GOT_NUGGET; text .YouBeatOurContestText; gives NUGGET, 1; sets EVENT_GOT_NUGGET; text .ReceivedNuggetText; text .JoinTeamRocketText; text .DefeatedText; call SaveEndBat…
	jumptext Route24CooltrainerM1YouBeatOurContestText

GenericTrainerRoute24CooltrainerM2:
	generictrainer JR_TRAINER_M, JR_TRAINER_M_GENE, EVENT_BEAT_ROUTE_24_TRAINER_0, .SeenText, .BeatenText

	text "I hid because the"
	line "people on the"
	cont "bridge scared me!"
	done

.SeenText:
	text "I saw your feat"
	line "from the grass!"
	done

.BeatenText:
	text "I"
	line "thought not!"
	done

GenericTrainerRoute24CooltrainerM3:
	generictrainer JR_TRAINER_M, JR_TRAINER_M_ANDY, EVENT_BEAT_ROUTE_24_TRAINER_1, .SeenText, .BeatenText

	text "I did my best, I"
	line "have no regrets!"
	done

.SeenText:
	text "OK! I'm No. 5!"
	line "I'll stomp you!"
	done

.BeatenText:
	text "Whoa!"
	line "Too much!"
	done

GenericTrainerRoute24CooltrainerF1:
	generictrainer LASS, IDA, EVENT_BEAT_ROUTE_24_TRAINER_2, .SeenText, .BeatenText

	text "I did my best, so"
	line "I've no regrets!"
	done

.SeenText:
	text "I'm No. 4!"
	line "Getting tired?"
	done

.BeatenText:
	text "I lost"
	line "too!"
	done

GenericTrainerRoute24Youngster1:
	generictrainer YOUNGSTER, GENE, EVENT_BEAT_ROUTE_24_TRAINER_3, .SeenText, .BeatenText

	text "I did my best, I"
	line "have no regrets!"
	done

.SeenText:
	text "Here's No. 3!"
	line "I won't be easy!"
	done

.BeatenText:
	text "Ow!"
	line "Stomped flat!"
	done

GenericTrainerRoute24CooltrainerF2:
	generictrainer LASS, LASS_JOY, EVENT_BEAT_ROUTE_24_TRAINER_4, .SeenText, .BeatenText

	text "I did my best, I"
	line "have no regrets!"
	done

.SeenText:
	text "I'm second!"
	line "Now it's serious!"
	done

.BeatenText:
	text "How could I"
	line "lose?"
	done

GenericTrainerRoute24Youngster2:
	generictrainer BUG_CATCHER, EDDIE, EVENT_BEAT_ROUTE_24_TRAINER_5, .SeenText, .BeatenText

	text "I did my best, I"
	line "have no regrets!"
	done

.SeenText:
	text "This is Nugget"
	line "Bridge! Beat us 5"
	cont "trainers and win"
	cont "a fabulous prize!"

	para "Think you got"
	line "what it takes?"
	done

.BeatenText:
	text "Whoo!"
	line "Good stuff!"
	done

Route24CooltrainerM1YouBeatOurContestText:
	text "Congratulations!"
	line "You beat our 5"
	cont "contest trainers!@"
	text_end

Route24CooltrainerM4TodoText:
	; TODO(yellow): placeholder; checks EVENT_GOT_CHARMANDER_ON_ROUTE_24; yes/no; call GetMonName; gives mon CHARMANDER, 10; call WaitForTextScrollButtonPress; sets EVENT_GOT_CHARMANDER_ON_ROUTE_24
	text "…"
	done

Route24CooltrainerM1YouJustEarnedAPrizeText:
	text ""

	para "You just earned a"
	line "fabulous prize!"
	prompt

Route24CooltrainerM1ReceivedNuggetText:
	; TODO(yellow): text_ram wStringBuffer -> wStringBuffer1 (verify)
	text "<PLAYER> received"
	line "a @"
	text_ram wStringBuffer1
	text "!@"
	text_end

Route24CooltrainerM1NoRoomText:
	text "You don't have"
	line "any room!"
	done

Route24CooltrainerM1JoinTeamRocketText:
	text "By the way, would"
	line "you like to join"
	cont "Team Rocket?"

	para "We're a group"
	line "dedicated to evil"
	cont "using #mon!"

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

Route24CooltrainerM1DefeatedText:
	text "Arrgh!"
	line "You are good!"
	prompt

Route24CooltrainerM1YouCouldBecomeATopLeaderText:
	text "With your ability,"
	line "you could become"
	cont "a top leader in"
	cont "Team Rocket!"
	done

Route24DamianText1:
	text "I'm not good at"
	line "raising #mon."

	para "I should release"
	line "my Charmander"
	cont "because I haven't"
	cont "raised it well..."

	para "If you promise me"
	line "you'll care for"
	cont "it, it's yours."
	done

Route24DamianText2:
	text "Take good care of"
	line "my Charmander!@"
	text_end

Route24DamianText3:
	text "Oh... I'd better"
	line "release it then."
	done

Route24DamianText4:
	text "How's Charmander"
	line "doing?"
	done
