; yellow-import: generated sha1 13a9c9b4a448571276c9510135f3c9f1dd5d70e3 (edit freely; any edit keeps --apply from overwriting it)
; TODO(yellow): scripted — 1 item(s); see utils/yellow/README.md
Route15_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  7,  8, ROUTE_15_GATE_1F, 1
	warp_event  7,  9, ROUTE_15_GATE_1F, 1
	warp_event 14,  8, ROUTE_15_GATE_1F, 3
	warp_event 14,  9, ROUTE_15_GATE_1F, 3

	def_coord_events

	def_bg_events
	bg_event 39,  9, BGEVENT_JUMPTEXT, Route15SignText

	def_object_events
	object_event 41, 11, SPRITE_LASS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, GenericTrainerRoute15CooltrainerF1, -1
	object_event 53, 10, SPRITE_LASS, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerRoute15CooltrainerF2, -1
	object_event 31, 13, SPRITE_ACE_TRAINER_M, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerRoute15CooltrainerM1, -1
	object_event 35, 13, SPRITE_ACE_TRAINER_M, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerRoute15CooltrainerM2, -1
	object_event 53, 11, SPRITE_BEAUTY, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, GenericTrainerRoute15Beauty1, -1
	object_event 41, 10, SPRITE_BEAUTY, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerRoute15Beauty2, -1
	object_event 48, 10, SPRITE_BIKER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerRoute15Biker1, -1
	object_event 46, 10, SPRITE_BIKER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerRoute15Biker2, -1
	object_event 37,  5, SPRITE_LASS, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerRoute15CooltrainerF3, -1
	object_event 18, 13, SPRITE_LASS, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerRoute15CooltrainerF4, -1
	tmhmball_event 18,  5, TM_HIDDEN_POWER, EVENT_ROUTE_15_TM_HIDDEN_POWER

	object_const_def
	const ROUTE15_COOLTRAINER_F1
	const ROUTE15_COOLTRAINER_F2
	const ROUTE15_COOLTRAINER_M1
	const ROUTE15_COOLTRAINER_M2
	const ROUTE15_BEAUTY1
	const ROUTE15_BEAUTY2
	const ROUTE15_BIKER1
	const ROUTE15_BIKER2
	const ROUTE15_COOLTRAINER_F3
	const ROUTE15_COOLTRAINER_F4
	const ROUTE15_TM_RAGE

GenericTrainerRoute15CooltrainerF1:
	generictrainer JR_TRAINER_F, JR_TRAINER_F_WENDY, EVENT_BEAT_ROUTE_15_TRAINER_0, .SeenText, .BeatenText

	text "You can't change"
	line "the nickname of"
	cont "any #mon you"
	cont "get in a trade."

	para "Only the Original"
	line "Trainer can."
	done

.SeenText:
	text "Let me try out the"
	line "#mon I just"
	cont "got in a trade!"
	done

.BeatenText:
	text "Not"
	line "good enough!"
	done

GenericTrainerRoute15CooltrainerF2:
	generictrainer JR_TRAINER_F, YOKO, EVENT_BEAT_ROUTE_15_TRAINER_1, .SeenText, .BeatenText

	text "I'm afraid of"
	line "BIKERs, they look"
	cont "so ugly and mean!"
	done

.SeenText:
	text "You look gentle,"
	line "so I think I can"
	cont "beat you!"
	done

.BeatenText:
	text "No,"
	line "wrong!"
	done

GenericTrainerRoute15CooltrainerM1:
	generictrainer BIRD_KEEPER, BIRD_KEEPER_EDDIE, EVENT_BEAT_ROUTE_15_TRAINER_2, .SeenText, .BeatenText

	text "Maybe I'm not cut"
	line "out for battles."
	done

.SeenText:
	text "When I whistle, I"
	line "can summon bird"
	cont "#mon!"
	done

.BeatenText:
	text "Ow!"
	line "That's tragic!"
	done

GenericTrainerRoute15CooltrainerM2:
	generictrainer BIRD_KEEPER, BIRD_KEEPER_GREG, EVENT_BEAT_ROUTE_15_TRAINER_3, .SeenText, .BeatenText

	text "Did you know moves"
	line "like Earthquake"
	cont "don't have any"
	cont "effect on birds?"
	done

.SeenText:
	text "Hmm? My birds are"
	line "shivering! You're"
	cont "good, aren't you?"
	done

.BeatenText:
	text "Just"
	line "as I thought!"
	done

GenericTrainerRoute15Beauty1:
	generictrainer BEAUTY, BEAUTY_KIM, EVENT_BEAT_ROUTE_15_TRAINER_4, .SeenText, .BeatenText

	text "I forgive you!"
	line "I can take it!"
	done

.SeenText:
	text "Oh, you're a"
	line "little cutie!"
	done

.BeatenText:
	text "You looked"
	line "so cute too!"
	done

GenericTrainerRoute15Beauty2:
	generictrainer BEAUTY, LOLA, EVENT_BEAT_ROUTE_15_TRAINER_5, .SeenText, .BeatenText

	text "I just like going"
	line "home to be with"
	cont "my #mon!"
	done

.SeenText:
	text "I raise #mon"
	line "because I live"
	cont "alone!"
	done

.BeatenText:
	text "I didn't"
	line "ask for this!"
	done

GenericTrainerRoute15Biker1:
	generictrainer BIKER, BIKER_GENE, EVENT_BEAT_ROUTE_15_TRAINER_6, .SeenText, .BeatenText

	text "You only live"
	line "once, so I live"
	cont "as an outlaw!"
	cont "Team Rocket Rules!"
	done

.SeenText:
	text "Hey kid! C'mon!"
	line "I just got these!"
	done

.BeatenText:
	text "Why"
	line "not?"
	done

GenericTrainerRoute15Biker2:
	generictrainer BIKER, BIKER_ANDY, EVENT_BEAT_ROUTE_15_TRAINER_7, .SeenText, .BeatenText

	text "I was just joking"
	line "about the money!"
	done

.SeenText:
	text "Fork over all your"
	line "cash when you"
	cont "lose to me, kid!"
	done

.BeatenText:
	text "That"
	line "can't be true!"
	done

GenericTrainerRoute15CooltrainerF3:
	generictrainer JR_TRAINER_F, ZOE, EVENT_BEAT_ROUTE_15_TRAINER_8, .SeenText, .BeatenText

	text "I trade #mon"
	line "with my friends!"
	done

.SeenText:
	text "What's cool?"
	line "Trading #mon!"
	done

.BeatenText:
	text "I"
	line "said trade!"
	done

GenericTrainerRoute15CooltrainerF4:
	generictrainer JR_TRAINER_F, JR_TRAINER_F_AMY, EVENT_BEAT_ROUTE_15_TRAINER_9, .SeenText, .BeatenText

	text "I'll go train with"
	line "weaker people.@"
	text_end

.SeenText:
	text "Want to play with"
	line "my #mon?"
	done

.BeatenText:
	text "I was"
	line "too impatient!"
	done

Route15SignText:
	text "Route 15"
	line "West to Fuchsia"
	cont "City"
	done
