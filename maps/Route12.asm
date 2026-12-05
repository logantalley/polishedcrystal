Route12_MapScriptHeader:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_TILES, Route12CutTreeCallback

	def_warp_events
	warp_event 10, 15, ROUTE_12_GATE_1F, 1
	warp_event 11, 15, ROUTE_12_GATE_1F, 1
	warp_event 10, 21, ROUTE_12_GATE_1F, 3
	warp_event 11, 77, ROUTE_12_SUPER_ROD_HOUSE, 1

	def_coord_events

	def_bg_events
	bg_event 13, 13, BGEVENT_JUMPTEXT, Route12SignText
	bg_event 11, 63, BGEVENT_JUMPTEXT, Route12SportFishingSignText
	bg_event  2, 63, BGEVENT_ITEM + HYPER_POTION, EVENT_ROUTE_12_HIDDEN_HYPER_POTION

	def_object_events
	object_event 10, 62, SPRITE_BIG_SNORLAX, SPRITEMOVEDATA_SNORLAX, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, Route12SnorlaxScript, EVENT_TOGGLE_ROUTE_12_SNORLAX
	object_event 14, 31, SPRITE_FISHER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, GenericTrainerRoute12Fisher1, -1
	object_event  5, 39, SPRITE_FISHER, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, GenericTrainerRoute12Fisher2, -1
	object_event 11, 92, SPRITE_ACE_TRAINER_M, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, GenericTrainerRoute12CooltrainerM, -1
	object_event 14, 76, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, GenericTrainerRoute12SuperNerd, -1
	object_event 12, 40, SPRITE_FISHER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, GenericTrainerRoute12Fisher3, -1
	object_event  9, 52, SPRITE_FISHER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, GenericTrainerRoute12Fisher4, -1
	object_event  6, 87, SPRITE_FISHER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 1, GenericTrainerRoute12Fisher5, -1
	tmhmball_event 14, 35, TM_THIEF, EVENT_ROUTE_12_TM_THIEF
	itemball_event  5, 89, IRON, 1, EVENT_ROUTE_12_IRON
	cuttree_event  7, 88, -1
	cuttree_event  9, 99, -1

	object_const_def
	const ROUTE12_SNORLAX
	const ROUTE12_FISHER1
	const ROUTE12_FISHER2
	const ROUTE12_COOLTRAINER_M
	const ROUTE12_SUPER_NERD
	const ROUTE12_FISHER3
	const ROUTE12_FISHER4
	const ROUTE12_FISHER5
	const ROUTE12_TM_PAY_DAY
	const ROUTE12_IRON
	const ROUTE12_CUT_TREE1
	const ROUTE12_CUT_TREE2

GenericTrainerRoute12Fisher1:
	generictrainer FISHER, KYLE, EVENT_BEAT_ROUTE_12_TRAINER_0, .SeenText, .BeatenText

	text "Hang on! My line's"
	line "snagged!"
	done

.SeenText:
	text "Yeah! I got a"
	line "bite, here!"
	done

.BeatenText:
	text "Tch!"
	line "Just a small fry!"
	done

GenericTrainerRoute12Fisher2:
	generictrainer FISHER, MARTIN, EVENT_BEAT_ROUTE_12_TRAINER_1, .SeenText, .BeatenText

	text "With a better Rod,"
	line "I could catch"
	cont "better #mon!"
	done

.SeenText:
	text "Be patient!"
	line "Fishing is a"
	cont "waiting game!"
	done

.BeatenText:
	text "That"
	line "one got away!"
	done

GenericTrainerRoute12CooltrainerM:
	generictrainer JR_TRAINER_M, JR_TRAINER_M_DREW, EVENT_BEAT_ROUTE_12_TRAINER_2, .SeenText, .BeatenText

	text "I could have made"
	line "my #mon evolve"
	cont "with Moon Stone!"
	done

.SeenText:
	text "Have you found a"
	line "Moon Stone?"
	done

.BeatenText:
	text "Oww!"
	done

GenericTrainerRoute12SuperNerd:
	generictrainer GUITARISTM, GUITARISTM_REX, EVENT_BEAT_ROUTE_12_TRAINER_3, .SeenText, .BeatenText

	text "Water conducts"
	line "electricity, so"
	cont "you should zap"
	cont "sea #mon!"
	done

.SeenText:
	text "Electricity is my"
	line "specialty!"
	done

.BeatenText:
	text "Unplugged!"
	done

GenericTrainerRoute12Fisher3:
	generictrainer FISHER, STEPHEN, EVENT_BEAT_ROUTE_12_TRAINER_4, .SeenText, .BeatenText

	text "You beat me at"
	line "#mon, but I'm"
	cont "good at fishing!"
	done

.SeenText:
	text "The Fishing Fool"
	line "vs. #mon Kid!"
	done

.BeatenText:
	text "Too"
	line "much!"
	done

GenericTrainerRoute12Fisher4:
	generictrainer FISHER, BARNEY, EVENT_BEAT_ROUTE_12_TRAINER_5, .SeenText, .BeatenText

	text "It's all right."
	line "Losing doesn't"
	cont "bug me anymore."
	done

.SeenText:
	text "I'd rather be"
	line "working!"
	done

.BeatenText:
	text "It's"
	line "not easy..."
	done

GenericTrainerRoute12Fisher5:
	generictrainer FISHER, KYLER, EVENT_BEAT_ROUTE_12_TRAINER_6, .SeenText, .BeatenText

	text "I catch Magikarp"
	line "all the time, but"
	cont "they're so weak!"
	done

.SeenText:
	text "You never know"
	line "what you could"
	cont "catch!"
	done

.BeatenText:
	text "Lost"
	line "it!"
	done

Route12SnorlaxScript:
	opentext
	special SpecialSnorlaxAwake ; Poké Flute played at it
	iffalse_jumpopenedtext Route12SnorlaxText
	writetext Route12SnorlaxWokeUpText
	pause 15
	cry SNORLAX
	closetext
	loadwildmon SNORLAX, 30
	startbattle
	reloadmapafterbattle
	disappear ROUTE12_SNORLAX
	setevent EVENT_BEAT_ROUTE12_SNORLAX
	special CheckBattleCaughtResult
	iftrue DoNothingScript
	jumptext Route12SnorlaxCalmedDownText

Route12SnorlaxText:
	text "A sleeping #mon"
	line "blocks the way!"
	done

Route12SignText:
	text "Route 12 "
	line "North to Lavender"
	done

Route12SportFishingSignText:
	text "Sport Fishing Area"
	done

Route12SnorlaxWokeUpText:
	text "Snorlax woke up!"

	para "It attacked in a"
	line "grumpy rage!"
	done

Route12SnorlaxCalmedDownText:
	text "Snorlax calmed"
	line "down! With a big"
	cont "yawn, it returned"
	cont "to the mountains!"
	done

Route12CutTreeCallback:
	; Yellow swaps the cut tree's block; PC puts a cut tree object on the cut block
	changeblock  6, 88, $4c
	changeblock  8, 98, $6c
	endcallback
