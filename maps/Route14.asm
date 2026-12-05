Route14_MapScriptHeader:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_TILES, Route14CutTreeCallback

	def_warp_events

	def_coord_events

	def_bg_events
	bg_event 17, 13, BGEVENT_JUMPTEXT, Route14SignText

	def_object_events
	object_event  4,  4, SPRITE_ACE_TRAINER_M, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, GenericTrainerRoute14CooltrainerM1, -1
	object_event 15,  6, SPRITE_ACE_TRAINER_M, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, GenericTrainerRoute14CooltrainerM2, -1
	object_event 12, 11, SPRITE_ACE_TRAINER_M, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, GenericTrainerRoute14CooltrainerM3, -1
	object_event 14, 15, SPRITE_ACE_TRAINER_M, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerRoute14CooltrainerM4, -1
	object_event 15, 31, SPRITE_ACE_TRAINER_M, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerRoute14CooltrainerM5, -1
	object_event  6, 49, SPRITE_ACE_TRAINER_M, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, GenericTrainerRoute14CooltrainerM6, -1
	object_event  5, 39, SPRITE_BIKER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, GenericTrainerRoute14Biker1, -1
	object_event  4, 30, SPRITE_BIKER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, GenericTrainerRoute14Biker2, -1
	object_event 15, 30, SPRITE_BIKER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerRoute14Biker3, -1
	object_event  4, 31, SPRITE_BIKER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, GenericTrainerRoute14Biker4, -1
	cuttree_event  5, 26, -1
	cuttree_event 11, 32, -1
	cuttree_event  3, 42, -1

	object_const_def
	const ROUTE14_COOLTRAINER_M1
	const ROUTE14_COOLTRAINER_M2
	const ROUTE14_COOLTRAINER_M3
	const ROUTE14_COOLTRAINER_M4
	const ROUTE14_COOLTRAINER_M5
	const ROUTE14_COOLTRAINER_M6
	const ROUTE14_BIKER1
	const ROUTE14_BIKER2
	const ROUTE14_BIKER3
	const ROUTE14_BIKER4
	const ROUTE14_CUT_TREE1
	const ROUTE14_CUT_TREE2
	const ROUTE14_CUT_TREE3

GenericTrainerRoute14CooltrainerM1:
	generictrainer BIRD_KEEPER, ROY, EVENT_BEAT_ROUTE_14_TRAINER_0, .SeenText, .BeatenText

	text "You have some HMs,"
	line "right? #mon"
	cont "can't ever forget"
	cont "those moves."
	done

.SeenText:
	text "You need to use"
	line "TMs to teach good"
	cont "moves to #mon!"
	done

.BeatenText:
	text "Not"
	line "good enough!"
	done

GenericTrainerRoute14CooltrainerM2:
	generictrainer BIRD_KEEPER, BIRD_KEEPER_JOSH, EVENT_BEAT_ROUTE_14_TRAINER_1, .SeenText, .BeatenText

	text "They need to learn"
	line "better moves."
	done

.SeenText:
	text "My bird #mon"
	line "should be ready"
	cont "for battle."
	done

.BeatenText:
	text "Not"
	line "ready yet!"
	done

GenericTrainerRoute14CooltrainerM3:
	generictrainer BIRD_KEEPER, BIRD_KEEPER_SAMMY, EVENT_BEAT_ROUTE_14_TRAINER_2, .SeenText, .BeatenText

	text "Teach #mon"
	line "moves of the same"
	cont "element type for"
	cont "more power."
	done

.SeenText:
	text "TMs are on sale"
	line "in Celadon!"
	cont "But, only a few"
	cont "people have HMs!"
	done

.BeatenText:
	text "Aww,"
	line "bummer!"
	done

GenericTrainerRoute14CooltrainerM4:
	generictrainer BIRD_KEEPER, BIRD_KEEPER_ROBBY, EVENT_BEAT_ROUTE_14_TRAINER_3, .SeenText, .BeatenText

	text "Bird #mon are"
	line "my true love!"
	done

.SeenText:
	text "Have you taught"
	line "your bird #mon"
	cont "how to Fly?"
	done

.BeatenText:
	text "Shot"
	line "down in flames!"
	done

GenericTrainerRoute14CooltrainerM5:
	generictrainer BIRD_KEEPER, BIRD_KEEPER_JOEY, EVENT_BEAT_ROUTE_14_TRAINER_4, .SeenText, .BeatenText

	text "The 3 legendary"
	line "#mon are all"
	cont "birds of prey."
	done

.SeenText:
	text "Have you heard of"
	line "the legendary"
	cont "#mon?"
	done

.BeatenText:
	text "Why?"
	line "Why'd I lose?"
	done

GenericTrainerRoute14CooltrainerM6:
	generictrainer BIRD_KEEPER, BIRD_KEEPER_DILLON, EVENT_BEAT_ROUTE_14_TRAINER_5, .SeenText, .BeatenText

	text "Winning, losing,"
	line "it doesn't matter"
	cont "in the long run!"
	done

.SeenText:
	text "I'm not into it,"
	line "but OK! Let's go!"
	done

.BeatenText:
	text "I"
	line "knew it!"
	done

GenericTrainerRoute14Biker1:
	generictrainer BIKER, BIKER_DEREK, EVENT_BEAT_ROUTE_14_TRAINER_6, .SeenText, .BeatenText

	text "What, what, what?"
	line "What do you want?"
	done

.SeenText:
	text "C'mon, c'mon."
	line "Let's go, let's"
	cont "go, let's go!"
	done

.BeatenText:
	text "Arrg!"
	line "Lost! Get lost!"
	done

GenericTrainerRoute14Biker2:
	generictrainer BIKER, BIKER_DREW, EVENT_BEAT_ROUTE_14_TRAINER_7, .SeenText, .BeatenText

	text "Raising #mon"
	line "is a drag, man."
	done

.SeenText:
	text "Perfect! I need to"
	line "burn some time!"
	done

.BeatenText:
	text "What?"
	line "You!?"
	done

GenericTrainerRoute14Biker3:
	generictrainer BIKER, BIKER_EARL, EVENT_BEAT_ROUTE_14_TRAINER_8, .SeenText, .BeatenText

	text "It's cool you"
	line "made your #mon"
	cont "so strong!"

	para "Might is right!"
	line "And you know it!"
	done

.SeenText:
	text "We ride out here"
	line "because there's"
	cont "more room!"
	done

.BeatenText:
	text "Wipe out!"
	done

GenericTrainerRoute14Biker4:
	generictrainer BIKER, BIKER_ROBBY, EVENT_BEAT_ROUTE_14_TRAINER_9, .SeenText, .BeatenText

	text "You know who'd"
	line "win, you and me"
	cont "one on one!"
	done

.SeenText:
	text "#mon fight?"
	line "Cool! Rumble!"
	done

.BeatenText:
	text "Blown"
	line "away!"
	done

Route14SignText:
	text "Route 14"
	line "West to Fuchsia"
	cont "City"
	done

Route14CutTreeCallback:
	; Yellow swaps the cut tree's block; PC puts a cut tree object on the cut block
	changeblock  4, 26, $4c
	changeblock 10, 32, $4c
	changeblock  2, 42, $4c
	endcallback
