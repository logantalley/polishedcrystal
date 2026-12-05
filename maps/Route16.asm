Route16_MapScriptHeader:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_TILES, Route16CutTreeCallback
	callback MAPCALLBACK_NEWMAP, Route16CyclingRoadCallback

	def_warp_events
	warp_event 17, 10, ROUTE_16_GATE_1F, 1
	warp_event 17, 11, ROUTE_16_GATE_1F, 1
	warp_event 24, 10, ROUTE_16_GATE_1F, 3
	warp_event 24, 11, ROUTE_16_GATE_1F, 3
	warp_event 17,  4, ROUTE_16_GATE_1F, 5
	warp_event 17,  5, ROUTE_16_GATE_1F, 5
	warp_event 24,  4, ROUTE_16_GATE_1F, 7
	warp_event 24,  5, ROUTE_16_GATE_1F, 7
	warp_event  7,  5, ROUTE_16_FLY_HOUSE, 1

	def_coord_events

	def_bg_events
	bg_event 27, 11, BGEVENT_JUMPTEXT, Route16CyclingRoadSignText
	bg_event  5, 17, BGEVENT_JUMPTEXT, Route16SignText

	def_object_events
	object_event 17, 12, SPRITE_BIKER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerRoute16Biker1, -1
	object_event 14, 13, SPRITE_BIKER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, GenericTrainerRoute16Biker2, -1
	object_event 11, 12, SPRITE_BIKER, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, GenericTrainerRoute16Biker3, -1
	object_event  9, 11, SPRITE_BIKER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, GenericTrainerRoute16Biker4, -1
	object_event  6, 10, SPRITE_BIKER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, GenericTrainerRoute16Biker5, -1
	object_event  3, 12, SPRITE_BIKER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, GenericTrainerRoute16Biker6, -1
	object_event 26, 10, SPRITE_BIG_SNORLAX, SPRITEMOVEDATA_SNORLAX, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, Route16SnorlaxScript, EVENT_TOGGLE_ROUTE_16_SNORLAX
	cuttree_event 34,  9, -1

	object_const_def
	const ROUTE16_BIKER1
	const ROUTE16_BIKER2
	const ROUTE16_BIKER3
	const ROUTE16_BIKER4
	const ROUTE16_BIKER5
	const ROUTE16_BIKER6
	const ROUTE16_SNORLAX
	const ROUTE16_CUT_TREE1

Route16CyclingRoadCallback:
; Yellow ForcedBikeOrSurfMaps: Cycling Road side of the gate
	readvar VAR_XCOORD
	ifgreater 17, .done
	readvar VAR_YCOORD
	ifless 8, .done
	setflag ENGINE_ALWAYS_ON_BIKE
.done
	endcallback

GenericTrainerRoute16Biker1:
	generictrainer BIKER, BIKER_BRENT, EVENT_BEAT_ROUTE_16_TRAINER_0, .SeenText, .BeatenText

	text "We like just"
	line "hanging here,"
	cont "what's it to you?"
	done

.SeenText:
	text "What do you want?"
	done

.BeatenText:
	text "Don't you"
	line "dare laugh!"
	done

GenericTrainerRoute16Biker2:
	generictrainer ROUGHNECK, ROUGHNECK_PHIL, EVENT_BEAT_ROUTE_16_TRAINER_1, .SeenText, .BeatenText

	text "Forget it, who"
	line "needs your Bike!"
	done

.SeenText:
	text "Nice Bike!"
	line "Hand it over!"
	done

.BeatenText:
	text "Knock-"
	line "out!"
	done

GenericTrainerRoute16Biker3:
	generictrainer ROUGHNECK, ROUGHNECK_ROY, EVENT_BEAT_ROUTE_16_TRAINER_2, .SeenText, .BeatenText

	text "I hate losing!"
	line "Get away from me!"
	done

.SeenText:
	text "Come out and play,"
	line "little mouse!"
	done

.BeatenText:
	text "You"
	line "little rat!"
	done

GenericTrainerRoute16Biker4:
	generictrainer BIKER, BIKER_CHAD, EVENT_BEAT_ROUTE_16_TRAINER_3, .SeenText, .BeatenText

	text "You can also get"
	line "to Fuchsia from"
	cont "Vermilion using a"
	cont "coastal road."
	done

.SeenText:
	text "Hey, you just"
	line "bumped me!"
	done

.BeatenText:
	text "Kaboom!"
	done

GenericTrainerRoute16Biker5:
	generictrainer ROUGHNECK, ROUGHNECK_SAM, EVENT_BEAT_ROUTE_16_TRAINER_4, .SeenText, .BeatenText

	text "I like my #mon"
	line "ferocious! They"
	cont "tear up enemies!"
	done

.SeenText:
	text "I'm feeling"
	line "hungry and mean!"
	done

.BeatenText:
	text "Bad,"
	line "bad, bad!"
	done

GenericTrainerRoute16Biker6:
	generictrainer BIKER, BIKER_COREY, EVENT_BEAT_ROUTE_16_TRAINER_5, .SeenText, .BeatenText

	text "I like harassing"
	line "people with my"
	cont "vicious #mon!"
	done

.SeenText:
	text "Sure, I'll go!"
	done

.BeatenText:
	text "Don't make"
	line "me mad!"
	done

Route16SnorlaxScript:
	opentext
	special SpecialSnorlaxAwake ; Poké Flute played at it
	iffalse_jumpopenedtext Route16Text7
	writetext Route16SnorlaxWokeUpText
	pause 15
	cry SNORLAX
	closetext
	loadwildmon SNORLAX, 30
	startbattle
	reloadmapafterbattle
	disappear ROUTE16_SNORLAX
	setevent EVENT_BEAT_ROUTE16_SNORLAX
	special CheckBattleCaughtResult
	iftrue DoNothingScript
	jumptext Route16SnorlaxReturnedToMountainsText

Route16Text7:
	text "A sleeping #mon"
	line "blocks the way!"
	done

Route16CyclingRoadSignText:
	text "Enjoy the slope!"
	line "Cycling Road"
	done

Route16SignText:
	text "Route 16"
	line "Celadon City -"
	cont "Fuchsia City"
	done

Route16SnorlaxWokeUpText:
	text "Snorlax woke up!"

	para "It attacked in a"
	line "grumpy rage!"
	done

Route16SnorlaxReturnedToMountainsText:
	text "With a big yawn,"
	line "Snorlax returned"
	cont "to the mountains!"
	done

Route16CutTreeCallback:
	; Yellow swaps the cut tree's block; PC puts a cut tree object on the cut block
	changeblock 34,  8, $6e
	endcallback
