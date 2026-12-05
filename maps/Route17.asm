Route17_MapScriptHeader:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_NEWMAP, Route17CyclingRoadCallback

	def_warp_events

	def_coord_events

	def_bg_events
	bg_event  9, 51, BGEVENT_JUMPTEXT, Route17NoticeSign1Text
	bg_event  9, 63, BGEVENT_JUMPTEXT, Route17TrainerTips1Text
	bg_event  9, 75, BGEVENT_JUMPTEXT, Route17TrainerTips2Text
	bg_event  9, 87, BGEVENT_JUMPTEXT, Route17SignText
	bg_event  9, 111, BGEVENT_JUMPTEXT, Route17NoticeSign2Text
	bg_event  9, 141, BGEVENT_JUMPTEXT, Route17CyclingRoadEndsSignText
	bg_event 15, 14, BGEVENT_ITEM + RARE_CANDY, EVENT_ROUTE_17_HIDDEN_RARE_CANDY
	bg_event  8, 45, BGEVENT_ITEM + FULL_RESTORE, EVENT_ROUTE_17_HIDDEN_FULL_RESTORE
	bg_event 17, 72, BGEVENT_ITEM + PP_UP, EVENT_ROUTE_17_HIDDEN_PP_UP
	bg_event  4, 91, BGEVENT_ITEM + MAX_REVIVE, EVENT_ROUTE_17_HIDDEN_MAX_REVIVE
	bg_event  8, 121, BGEVENT_ITEM + MAX_ELIXIR, EVENT_ROUTE_17_HIDDEN_MAX_ELIXIR

	def_object_events
	object_event 12, 19, SPRITE_BIKER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerRoute17Biker1, -1
	object_event 11, 16, SPRITE_BIKER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, GenericTrainerRoute17Biker2, -1
	object_event  4, 18, SPRITE_BIKER, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, GenericTrainerRoute17Biker3, -1
	object_event  7, 32, SPRITE_BIKER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, GenericTrainerRoute17Biker4, -1
	object_event 14, 34, SPRITE_BIKER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerRoute17Biker5, -1
	object_event 17, 58, SPRITE_BIKER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, GenericTrainerRoute17Biker6, -1
	object_event  2, 68, SPRITE_BIKER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, GenericTrainerRoute17Biker7, -1
	object_event 14, 98, SPRITE_BIKER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, GenericTrainerRoute17Biker8, -1
	object_event  5, 98, SPRITE_BIKER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerRoute17Biker9, -1
	object_event 10, 118, SPRITE_BIKER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, GenericTrainerRoute17Biker10, -1

	object_const_def
	const ROUTE17_BIKER1
	const ROUTE17_BIKER2
	const ROUTE17_BIKER3
	const ROUTE17_BIKER4
	const ROUTE17_BIKER5
	const ROUTE17_BIKER6
	const ROUTE17_BIKER7
	const ROUTE17_BIKER8
	const ROUTE17_BIKER9
	const ROUTE17_BIKER10

Route17CyclingRoadCallback:
; Yellow ForcedBikeOrSurfMaps: Cycling Road side of the gate
	setflag ENGINE_DOWNHILL
	setflag ENGINE_ALWAYS_ON_BIKE
	endcallback

GenericTrainerRoute17Biker1:
	generictrainer ROUGHNECK, BRIAN, EVENT_BEAT_ROUTE_17_TRAINER_0, .SeenText, .BeatenText

	text "Good stuff is"
	line "lying around on"
	cont "Cycling Road!"
	done

.SeenText:
	text "There's no money"
	line "in fighting kids!"
	done

.BeatenText:
	text "Burned"
	line "out!"
	done

GenericTrainerRoute17Biker2:
	generictrainer ROUGHNECK, THERON, EVENT_BEAT_ROUTE_17_TRAINER_1, .SeenText, .BeatenText

	text "I could belly-"
	line "bump you outta"
	cont "here!"
	done

.SeenText:
	text "What do you want,"
	line "kiddo?"
	done

.BeatenText:
	text "Whoo!"
	done

GenericTrainerRoute17Biker3:
	generictrainer BIKER, REILLY, EVENT_BEAT_ROUTE_17_TRAINER_2, .SeenText, .BeatenText

	text "I love racing"
	line "downhill!"
	done

.SeenText:
	text "You heading to"
	line "Fuchsia?"
	done

.BeatenText:
	text "Crash and"
	line "burn!"
	done

GenericTrainerRoute17Biker4:
	generictrainer BIKER, JOEL, EVENT_BEAT_ROUTE_17_TRAINER_3, .SeenText, .BeatenText

	text "Are you looking"
	line "for adventure?"
	done

.SeenText:
	text "We're BIKERs!"
	line "Highway stars!"
	done

.BeatenText:
	text "Smoked!"
	done

GenericTrainerRoute17Biker5:
	generictrainer BIKER, GLENN, EVENT_BEAT_ROUTE_17_TRAINER_4, .SeenText, .BeatenText

	text "I got my Voltorb"
	line "at the abandoned"
	cont "Power Plant."
	done

.SeenText:
	text "Let Voltorb"
	line "electrify you!"
	done

.BeatenText:
	text "Grounded"
	line "out!"
	done

GenericTrainerRoute17Biker6:
	generictrainer ROUGHNECK, MARKEY, EVENT_BEAT_ROUTE_17_TRAINER_5, .SeenText, .BeatenText

	text "Maybe some #mon"
	line "need element"
	cont "STONEs to evolve."
	done

.SeenText:
	text "My #mon won't"
	line "evolve! Why?"
	done

.BeatenText:
	text "Why,"
	line "you!"
	done

GenericTrainerRoute17Biker7:
	generictrainer ROUGHNECK, ROUGHNECK_TAD, EVENT_BEAT_ROUTE_17_TRAINER_6, .SeenText, .BeatenText

	text "I'm sure I lost"
	line "weight there!"
	done

.SeenText:
	text "I need a little"
	line "exercise!"
	done

.BeatenText:
	text "Whew!"
	line "Good workout!"
	done

GenericTrainerRoute17Biker8:
	generictrainer ROUGHNECK, UGO, EVENT_BEAT_ROUTE_17_TRAINER_7, .SeenText, .BeatenText

	text "Be ready to fight"
	line "for your beliefs!"
	done

.SeenText:
	text "Be a rebel!"
	done

.BeatenText:
	text "Aaaargh!"
	done

GenericTrainerRoute17Biker9:
	generictrainer BIKER, BIKER_DALE, EVENT_BEAT_ROUTE_17_TRAINER_8, .SeenText, .BeatenText

	text "The slope makes"
	line "it hard to steer!"
	done

.SeenText:
	text "Nice Bike!"
	line "How's it handle?"
	done

.BeatenText:
	text "Shoot!"
	done

GenericTrainerRoute17Biker10:
	generictrainer BIKER, JACOB, EVENT_BEAT_ROUTE_17_TRAINER_9, .SeenText, .BeatenText

	text "I need to catch"
	line "a few Zs!"
	done

.SeenText:
	text "Get lost, kid!"
	line "I'm bushed!"
	done

.BeatenText:
	text "Are you"
	line "satisfied?"
	done

Route17NoticeSign1Text:
	text "It's a notice!"

	para "Watch out for"
	line "discarded items!"
	done

Route17TrainerTips1Text:
	text "Trainer Tips"

	para "All #mon are"
	line "unique."

	para "Even #mon of"
	line "the same type and"
	cont "level grow at"
	cont "different rates."
	done

Route17TrainerTips2Text:
	text "Trainer Tips"

	para "Press the A or B"
	line "Button to stay in"
	cont "place while on a"
	cont "slope."
	done

Route17SignText:
	text "Route 17"
	line "Celadon City -"
	cont "Fuchsia City"
	done

Route17NoticeSign2Text:
	text "It's a notice!"

	para "Don't throw the"
	line "game, throw #"
	cont "BALLs instead!"
	done

Route17CyclingRoadEndsSignText:
	text "Cycling Road"
	line "Slope ends here!"
	done
