; yellow-import: generated sha1 37330d3a19f1d57b582910498d78ada6aa6b0bb2 (edit freely; any edit keeps --apply from overwriting it)
; TODO(yellow): scripted — 1 item(s); see utils/yellow/README.md
Route11_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event 49,  8, ROUTE_11_GATE_1F, 1
	warp_event 49,  9, ROUTE_11_GATE_1F, 1
	warp_event 58,  8, ROUTE_11_GATE_1F, 3
	warp_event 58,  9, ROUTE_11_GATE_1F, 3
	warp_event  4,  5, DIGLETTS_CAVE_ROUTE_11, 1

	def_coord_events

	def_bg_events
	bg_event  1,  5, BGEVENT_JUMPTEXT, Route11DiglettsCaveSignText
	bg_event 48,  5, BGEVENT_ITEM + ESCAPE_ROPE, EVENT_ROUTE_11_HIDDEN_ESCAPE_ROPE

	def_object_events
	object_event 10, 14, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerRoute11Gambler1, -1
	object_event 26,  9, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, GenericTrainerRoute11Gambler2, -1
	object_event 13,  5, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerRoute11Youngster1, -1
	object_event 36, 11, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerRoute11SuperNerd1, -1
	object_event 22,  4, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, GenericTrainerRoute11Youngster2, -1
	object_event 45,  7, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerRoute11Gambler3, -1
	object_event 33,  3, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerRoute11Gambler4, -1
	object_event 43,  5, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, GenericTrainerRoute11Youngster3, -1
	object_event 45, 16, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerRoute11SuperNerd2, -1
	object_event 22, 12, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, GenericTrainerRoute11Youngster4, -1

	object_const_def
	const ROUTE11_GAMBLER1
	const ROUTE11_GAMBLER2
	const ROUTE11_YOUNGSTER1
	const ROUTE11_SUPER_NERD1
	const ROUTE11_YOUNGSTER2
	const ROUTE11_GAMBLER3
	const ROUTE11_GAMBLER4
	const ROUTE11_YOUNGSTER3
	const ROUTE11_SUPER_NERD2
	const ROUTE11_YOUNGSTER4

GenericTrainerRoute11Gambler1:
	generictrainer GAMBLER, GAMBLER_NOLAN, EVENT_BEAT_ROUTE_11_TRAINER_0, .SeenText, .BeatenText

	text "#mon is life!"
	line "And to live is to"
	cont "gamble!"
	done

.SeenText:
	text "Win, lose or draw!"
	done

.BeatenText:
	text "Atcha!"
	line "Didn't go my way!"
	done

GenericTrainerRoute11Gambler2:
	generictrainer GAMBLER, GAMBLER_OTTO, EVENT_BEAT_ROUTE_11_TRAINER_1, .SeenText, .BeatenText

	text "You can't be a"
	line "coward in the"
	cont "world of #mon!"
	done

.SeenText:
	text "Competition! I"
	line "can't get enough!"
	done

.BeatenText:
	text "I had"
	line "a chance!"
	done

GenericTrainerRoute11Youngster1:
	generictrainer YOUNGSTER, OWEN, EVENT_BEAT_ROUTE_11_TRAINER_2, .SeenText, .BeatenText

	text "I did my best! I"
	line "have no regrets!"
	done

.SeenText:
	text "Let's go, but"
	line "don't cheat!"
	done

.BeatenText:
	text "Huh?"
	line "That's not right!"
	done

GenericTrainerRoute11SuperNerd1:
	generictrainer ENGINEER, BERNIE, EVENT_BEAT_ROUTE_11_TRAINER_3, .SeenText, .BeatenText

	text "Spread the word"
	line "to save energy!"
	done

.SeenText:
	text "Careful!"
	line "I'm laying down"
	cont "some cables!"
	done

.BeatenText:
	text "That"
	line "was electric!"
	done

GenericTrainerRoute11Youngster2:
	generictrainer YOUNGSTER, JASON, EVENT_BEAT_ROUTE_11_TRAINER_4, .SeenText, .BeatenText

	text "What do you want?"
	line "Leave me alone!"
	done

.SeenText:
	text "I just became a"
	line "trainer! But, I"
	cont "think I can win!"
	done

.BeatenText:
	text "My"
	line "#mon couldn't!"
	done

GenericTrainerRoute11Gambler3:
	generictrainer GAMBLER, GAMBLER_PAUL, EVENT_BEAT_ROUTE_11_TRAINER_5, .SeenText, .BeatenText

	text "Luck of the draw!"
	line "Just luck!"
	done

.SeenText:
	text "Fwahaha! I have"
	line "never lost!"
	done

.BeatenText:
	text "My"
	line "first loss!"
	done

GenericTrainerRoute11Gambler4:
	generictrainer GAMBLER, GAMBLER_QUINN, EVENT_BEAT_ROUTE_11_TRAINER_6, .SeenText, .BeatenText

	text "It's just luck."
	line "Luck of the draw."
	done

.SeenText:
	text "I have never won"
	line "before..."
	done

.BeatenText:
	text "I saw"
	line "this coming..."
	done

GenericTrainerRoute11Youngster3:
	generictrainer YOUNGSTER, ALFIE, EVENT_BEAT_ROUTE_11_TRAINER_7, .SeenText, .BeatenText

	text "There's a fat"
	line "#mon that"
	cont "comes down from"
	cont "the mountains."

	para "It's strong if"
	line "you can get it."
	done

.SeenText:
	text "I'm the best in"
	line "my class!"
	done

.BeatenText:
	text "Darn!"
	line "I need to make my"
	cont "#mon stronger!"
	done

GenericTrainerRoute11SuperNerd2:
	generictrainer ENGINEER, CAMDEN, EVENT_BEAT_ROUTE_11_TRAINER_8, .SeenText, .BeatenText

	text "Well, better get"
	line "back to work."
	done

.SeenText:
	text "Watch out for"
	line "live wires!"
	done

.BeatenText:
	text "Whoa!"
	line "You spark plug!"
	done

GenericTrainerRoute11Youngster4:
	generictrainer YOUNGSTER, DALE, EVENT_BEAT_ROUTE_11_TRAINER_9, .SeenText, .BeatenText

	text "I better go find"
	line "stronger ones!"
	done

.SeenText:
	text "My #mon should"
	line "be ready by now!"
	done

.BeatenText:
	text "Too"
	line "much, too young!"
	done

Route11DiglettsCaveSignText:
	text "Diglett's Cave"
	done
