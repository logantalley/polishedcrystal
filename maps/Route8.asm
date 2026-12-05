; yellow-import: generated sha1 b114f213b28455d3f09c13cb69d64c1e419d049d (edit freely; any edit keeps --apply from overwriting it)
Route8_MapScriptHeader:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_TILES, Route8CutTreeCallback

	def_warp_events
	warp_event  1,  9, ROUTE_8_GATE, 1
	warp_event  1, 10, ROUTE_8_GATE, 1
	warp_event  8,  9, ROUTE_8_GATE, 3
	warp_event  8, 10, ROUTE_8_GATE, 3
	warp_event 13,  3, UNDERGROUND_PATH_ROUTE_8, 1

	def_coord_events

	def_bg_events
	bg_event 17,  3, BGEVENT_JUMPTEXT, Route8UndergroundSignText

	def_object_events
	object_event  8,  5, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, GenericTrainerRoute8SuperNerd1, -1
	object_event 13,  9, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, GenericTrainerRoute8Gambler1, -1
	object_event 42,  6, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, GenericTrainerRoute8SuperNerd2, -1
	object_event 26,  3, SPRITE_LASS, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, GenericTrainerRoute8CooltrainerF1, -1
	object_event 26,  4, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerRoute8SuperNerd3, -1
	object_event 26,  5, SPRITE_LASS, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerRoute8CooltrainerF2, -1
	object_event 26,  6, SPRITE_LASS, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, GenericTrainerRoute8CooltrainerF3, -1
	object_event 46, 13, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, GenericTrainerRoute8Gambler2, -1
	object_event 51, 12, SPRITE_LASS, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, GenericTrainerRoute8CooltrainerF4, -1
	cuttree_event 41, 10, -1
	cuttree_event 29, 12, -1

	object_const_def
	const ROUTE8_SUPER_NERD1
	const ROUTE8_GAMBLER1
	const ROUTE8_SUPER_NERD2
	const ROUTE8_COOLTRAINER_F1
	const ROUTE8_SUPER_NERD3
	const ROUTE8_COOLTRAINER_F2
	const ROUTE8_COOLTRAINER_F3
	const ROUTE8_GAMBLER2
	const ROUTE8_COOLTRAINER_F4
	const ROUTE8_CUT_TREE1
	const ROUTE8_CUT_TREE2

GenericTrainerRoute8SuperNerd1:
	generictrainer SUPER_NERD, SAM, EVENT_BEAT_ROUTE_8_TRAINER_0, .SeenText, .BeatenText

	text "I am better at"
	line "school than this!"
	done

.SeenText:
	text "You look good at"
	line "#mon, but"
	cont "how's your chem?"
	done

.BeatenText:
	text "Ow!"
	line "Meltdown!"
	done

GenericTrainerRoute8Gambler1:
	generictrainer GAMBLER, GAMBLER_RAY, EVENT_BEAT_ROUTE_8_TRAINER_1, .SeenText, .BeatenText

	text "Lady Luck's not"
	line "with me today!"
	done

.SeenText:
	text "All right! Let's"
	line "roll the dice!"
	done

.BeatenText:
	text "Drat!"
	line "Came up short!"
	done

GenericTrainerRoute8SuperNerd2:
	generictrainer SUPER_NERD, TYRONE, EVENT_BEAT_ROUTE_8_TRAINER_2, .SeenText, .BeatenText

	text "Go with Grimer"
	line "first...and..."
	cont "...and...then..."
	done

.SeenText:
	text "You need strategy"
	line "to win at this!"
	done

.BeatenText:
	text "It's"
	line "not logical!"
	done

GenericTrainerRoute8CooltrainerF1:
	generictrainer LASS, MEADOW, EVENT_BEAT_ROUTE_8_TRAINER_3, .SeenText, .BeatenText

	text "When #mon grow"
	line "up they get ugly!"
	cont "They shouldn't"
	cont "evolve!"
	done

.SeenText:
	text "I like Nidoran, so"
	line "I collect them!"
	done

.BeatenText:
	text "Why? Why??"
	done

GenericTrainerRoute8SuperNerd3:
	generictrainer SUPER_NERD, KARL, EVENT_BEAT_ROUTE_8_TRAINER_4, .SeenText, .BeatenText

	text "We're stuck here"
	line "because of the"
	cont "gates at Saffron."
	done

.SeenText:
	text "School is fun, but"
	line "so are #mon."
	done

.BeatenText:
	text "I'll"
	line "stay with school."
	done

GenericTrainerRoute8CooltrainerF2:
	generictrainer LASS, MONA, EVENT_BEAT_ROUTE_8_TRAINER_5, .SeenText, .BeatenText

	text "I think Pidgey"
	line "and Rattata"
	cont "are cute too!"
	done

.SeenText:
	text "Meowth is so cute,"
	line "meow, meow, meow!"
	done

.BeatenText:
	text "Meow!"
	done

GenericTrainerRoute8CooltrainerF3:
	generictrainer LASS, NORA, EVENT_BEAT_ROUTE_8_TRAINER_6, .SeenText, .BeatenText

	text "Saffron's gate-"
	line "keeper won't let"
	cont "us through."
	cont "He's so mean!"
	done

.SeenText:
	text "We must look"
	line "silly standing"
	cont "here like this!"
	done

.BeatenText:
	text "Look what"
	line "you did!"
	done

GenericTrainerRoute8Gambler2:
	generictrainer GAMBLER, GAMBLER_ROD, EVENT_BEAT_ROUTE_8_TRAINER_7, .SeenText, .BeatenText

	text "Gambling and"
	line "#mon are like"
	cont "eating peanuts!"
	cont "Just can't stop!"
	done

.SeenText:
	text "I'm a rambling,"
	line "gambling dude!"
	done

.BeatenText:
	text "Missed"
	line "the big score!"
	done

GenericTrainerRoute8CooltrainerF4:
	generictrainer LASS, ORA, EVENT_BEAT_ROUTE_8_TRAINER_8, .SeenText, .BeatenText

	text "I heard that"
	line "Clefairy evolves"
	cont "when it's exposed"
	cont "to a Moon Stone."
	done

.SeenText:
	text "What's a cute,"
	line "round and fluffy"
	cont "#mon?"
	done

.BeatenText:
	text "Stop!"

	para "Don't be so mean"
	line "to my Clefairy!"
	done

Route8UndergroundSignText:
	text "Underground Path"
	line "Celadon City -"
	cont "Lavender Town"
	done

Route8CutTreeCallback:
	; Yellow swaps the cut tree's block; PC puts a cut tree object on the cut block
	changeblock 40, 10, $4c
	changeblock 28, 12, $4c
	endcallback
