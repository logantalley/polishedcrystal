Route18_MapScriptHeader:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_NEWMAP, Route18CyclingRoadCallback

	def_warp_events
	warp_event 33,  8, ROUTE_18_GATE_1F, 1
	warp_event 33,  9, ROUTE_18_GATE_1F, 1
	warp_event 40,  8, ROUTE_18_GATE_1F, 3
	warp_event 40,  9, ROUTE_18_GATE_1F, 3

	def_coord_events

	def_bg_events
	bg_event 43,  7, BGEVENT_JUMPTEXT, Route18SignText
	bg_event 33,  5, BGEVENT_JUMPTEXT, Route18CyclingRoadSignText

	def_object_events
	object_event 36, 11, SPRITE_ACE_TRAINER_M, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerRoute18CooltrainerM1, -1
	object_event 40, 15, SPRITE_ACE_TRAINER_M, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerRoute18CooltrainerM2, -1
	object_event 42, 13, SPRITE_ACE_TRAINER_M, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, GenericTrainerRoute18CooltrainerM3, -1

	object_const_def
	const ROUTE18_COOLTRAINER_M1
	const ROUTE18_COOLTRAINER_M2
	const ROUTE18_COOLTRAINER_M3

Route18CyclingRoadCallback:
; Yellow ForcedBikeOrSurfMaps: Cycling Road side of the gate
	readvar VAR_XCOORD
	ifgreater 33, .done
	setflag ENGINE_ALWAYS_ON_BIKE
.done
	endcallback

GenericTrainerRoute18CooltrainerM1:
	generictrainer BIRD_KEEPER, BORIS, EVENT_BEAT_ROUTE_18_TRAINER_0, .SeenText, .BeatenText

	text "I wish I had a"
	line "Bike!"
	done

.SeenText:
	text "I always check"
	line "every grassy area"
	cont "for new #mon."
	done

.BeatenText:
	text "Tch!"
	done

GenericTrainerRoute18CooltrainerM2:
	generictrainer BIRD_KEEPER, BOB, EVENT_BEAT_ROUTE_18_TRAINER_1, .SeenText, .BeatenText

	text "I also collect sea"
	line "#mon on"
	cont "weekends!"
	done

.SeenText:
	text "Kurukkoo!"
	line "How do you like"
	cont "my bird call?"
	done

.BeatenText:
	text "I"
	line "had to bug you!"
	done

GenericTrainerRoute18CooltrainerM3:
	generictrainer BIRD_KEEPER, BIRD_KEEPER_KENT, EVENT_BEAT_ROUTE_18_TRAINER_2, .SeenText, .BeatenText

	text "This is my fave"
	line "#mon hunting"
	cont "area!"
	done

.SeenText:
	text "This is my turf!"
	line "Get out of here!"
	done

.BeatenText:
	text "Darn!"
	done

Route18SignText:
	text "Route 18"
	line "Celadon City -"
	cont "Fuchsia City"
	done

Route18CyclingRoadSignText:
	text "Cycling Road"
	line "No pedestrians"
	cont "permitted!"
	done
