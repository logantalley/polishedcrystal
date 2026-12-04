; yellow-import: generated sha1 6fc6545e3c2b61a5d02242772d3b08016cc4c697 (edit freely; any edit keeps --apply from overwriting it)
; TODO(yellow): scripted — 1 item(s); see utils/yellow/README.md
Route6_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  9,  1, ROUTE_6_GATE, 3
	warp_event 10,  1, ROUTE_6_GATE, 3
	warp_event 10,  7, ROUTE_6_GATE, 1
	warp_event 17, 13, UNDERGROUND_PATH_ROUTE_6, 1

	def_coord_events

	def_bg_events
	bg_event 19, 15, BGEVENT_JUMPTEXT, Route6UndergroundPathSignText

	def_object_events
	object_event 10, 21, SPRITE_ACE_TRAINER_M, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 0, GenericTrainerRoute6CooltrainerM1, -1
	object_event 11, 21, SPRITE_LASS, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 0, GenericTrainerRoute6CooltrainerF1, -1
	object_event  0, 15, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, GenericTrainerRoute6Youngster1, -1
	object_event 11, 31, SPRITE_ACE_TRAINER_M, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerRoute6CooltrainerM2, -1
	object_event 11, 30, SPRITE_LASS, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerRoute6CooltrainerF2, -1
	object_event 19, 26, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerRoute6Youngster2, -1

	object_const_def
	const ROUTE6_COOLTRAINER_M1
	const ROUTE6_COOLTRAINER_F1
	const ROUTE6_YOUNGSTER1
	const ROUTE6_COOLTRAINER_M2
	const ROUTE6_COOLTRAINER_F2
	const ROUTE6_YOUNGSTER2

GenericTrainerRoute6CooltrainerM1:
	generictrainer JR_TRAINER_M, JR_TRAINER_M_EARL, EVENT_BEAT_ROUTE_6_TRAINER_0, .SeenText, .BeatenText

	text "My love will leave"
	line "me in disgust."
	done

.SeenText:
	text "I'm doing this"
	line "out of love."
	cont "Leave me alone!"
	done

.BeatenText:
	text "No,"
	line "this can't be..."
	done

GenericTrainerRoute6CooltrainerF1:
	generictrainer JR_TRAINER_F, CARA, EVENT_BEAT_ROUTE_6_TRAINER_1, .SeenText, .BeatenText

	text "Now I understand,"
	line "#mon isn't"
	cont "about calculated"
	cont "numbers."
	done

.SeenText:
	text "I'm training for"
	line "my love. Don't"
	cont "bother me!"
	done

.BeatenText:
	text "My"
	line "textbook never..."
	done

GenericTrainerRoute6Youngster1:
	generictrainer BUG_CATCHER, GREG, EVENT_BEAT_ROUTE_6_TRAINER_2, .SeenText, .BeatenText

	text "I like bugs, so"
	line "I'm going back to"
	cont "Viridian Forest."
	done

.SeenText:
	text "There aren't many"
	line "bugs out here."
	done

.BeatenText:
	text "No!"
	line "You're kidding!"
	done

GenericTrainerRoute6CooltrainerM2:
	generictrainer JR_TRAINER_M, JR_TRAINER_M_CHAD, EVENT_BEAT_ROUTE_6_TRAINER_3, .SeenText, .BeatenText

	text "I should carry"
	line "more #mon with"
	cont "me for safety."
	done

.SeenText:
	text "Huh? You want"
	line "to talk to me?"
	done

.BeatenText:
	text "I"
	line "didn't start it!"
	done

GenericTrainerRoute6CooltrainerF2:
	generictrainer JR_TRAINER_F, ANN, EVENT_BEAT_ROUTE_6_TRAINER_4, .SeenText, .BeatenText

	text "I want to get"
	line "stronger! What's"
	cont "your secret?"
	done

.SeenText:
	text "Me? Well, OK."
	line "I'll play!"
	done

.BeatenText:
	text "Just"
	line "didn't work!"
	done

GenericTrainerRoute6Youngster2:
	generictrainer BUG_CATCHER, JOSH, EVENT_BEAT_ROUTE_6_TRAINER_5, .SeenText, .BeatenText

	text "Are my #mon"
	line "weak? Or, am I"
	cont "just bad?"
	done

.SeenText:
	text "I've never seen"
	line "you around!"
	cont "Are you good?"
	done

.BeatenText:
	text "You"
	line "are too good!"
	done

Route6UndergroundPathSignText:
	text "Underground Path"
	line "Cerulean City -"
	cont "Vermilion City"
	done
