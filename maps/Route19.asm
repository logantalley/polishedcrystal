; yellow-import: generated sha1 67295d1be4684b8ffd10be18d05d9a1205d32e33 (edit freely; any edit keeps --apply from overwriting it)
Route19_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  5,  9, SUMMER_BEACH_HOUSE, 1

	def_coord_events

	def_bg_events
	bg_event 11, 11, BGEVENT_JUMPTEXT, Route19SignText

	def_object_events
	object_event  9,  7, SPRITE_ACE_TRAINER_M, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, GenericTrainerRoute19CooltrainerM1, -1
	object_event 12,  9, SPRITE_ACE_TRAINER_M, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, GenericTrainerRoute19CooltrainerM2, -1
	object_event 13, 25, SPRITE_SWIMMER_GUY, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerRoute19Swimmer1, -1
	object_event  4, 27, SPRITE_SWIMMER_GUY, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, GenericTrainerRoute19Swimmer2, -1
	object_event 16, 31, SPRITE_SWIMMER_GUY, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, GenericTrainerRoute19Swimmer3, -1
	object_event  9, 13, SPRITE_SWIMMER_GUY, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, GenericTrainerRoute19Swimmer4, -1
	object_event  8, 43, SPRITE_SWIMMER_GUY, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerRoute19Swimmer5, -1
	object_event 11, 43, SPRITE_SWIMMER_GUY, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, GenericTrainerRoute19Swimmer6, -1
	object_event  9, 42, SPRITE_SWIMMER_GUY, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, GenericTrainerRoute19Swimmer7, -1
	object_event 10, 44, SPRITE_SWIMMER_GUY, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, GenericTrainerRoute19Swimmer8, -1

	object_const_def
	const ROUTE19_COOLTRAINER_M1
	const ROUTE19_COOLTRAINER_M2
	const ROUTE19_SWIMMER1
	const ROUTE19_SWIMMER2
	const ROUTE19_SWIMMER3
	const ROUTE19_SWIMMER4
	const ROUTE19_SWIMMER5
	const ROUTE19_SWIMMER6
	const ROUTE19_SWIMMER7
	const ROUTE19_SWIMMER8

GenericTrainerRoute19CooltrainerM1:
	generictrainer SWIMMERM, TUCKER, EVENT_BEAT_ROUTE_19_TRAINER_0, .SeenText, .BeatenText

	text "Thanks, kid! I'm"
	line "ready for a swim!"
	done

.SeenText:
	text "Have to warm up"
	line "before my swim!"
	done

.BeatenText:
	text "All"
	line "warmed up!"
	done

GenericTrainerRoute19CooltrainerM2:
	generictrainer SWIMMERM, JEROME, EVENT_BEAT_ROUTE_19_TRAINER_1, .SeenText, .BeatenText

	text "Watch out for"
	line "Tentacool!"
	done

.SeenText:
	text "Wait! You'll have"
	line "a heart attack!"
	done

.BeatenText:
	text "Ooh!"
	line "That's chilly!"
	done

GenericTrainerRoute19Swimmer1:
	generictrainer SWIMMERM, HAROLD, EVENT_BEAT_ROUTE_19_TRAINER_2, .SeenText, .BeatenText

	text "I can beat #mon"
	line "at swimming!"
	done

.SeenText:
	text "I love swimming!"
	line "What about you?"
	done

.BeatenText:
	text "Belly"
	line "flop!"
	done

GenericTrainerRoute19Swimmer2:
	generictrainer SWIMMERM, SWIMMERM_PAUL, EVENT_BEAT_ROUTE_19_TRAINER_3, .SeenText, .BeatenText

	text "I see a couple of"
	line "islands!"
	done

.SeenText:
	text "What's beyond the"
	line "horizon?"
	done

.BeatenText:
	text "Glub!"
	done

GenericTrainerRoute19Swimmer3:
	generictrainer SWIMMERM, SWIMMERM_QUINN, EVENT_BEAT_ROUTE_19_TRAINER_4, .SeenText, .BeatenText

	text "You have to fish"
	line "for sea #mon!"
	done

.SeenText:
	text "I tried diving"
	line "for #mon, but"
	cont "it was a no go!"
	done

.BeatenText:
	text "Help!"
	done

GenericTrainerRoute19Swimmer4:
	generictrainer SWIMMERM, SWIMMERM_RAY, EVENT_BEAT_ROUTE_19_TRAINER_5, .SeenText, .BeatenText

	text "I'm looking at the"
	line "sea to forget!"
	done

.SeenText:
	text "I look at the"
	line "sea to forget!"
	done

.BeatenText:
	text "Ooh!"
	line "Traumatic!"
	done

GenericTrainerRoute19Swimmer5:
	generictrainer BEAUTY, NELL, EVENT_BEAT_ROUTE_19_TRAINER_6, .SeenText, .BeatenText

	text "It's still a long"
	line "way to go to"
	cont "Seafoam Islands."
	done

.SeenText:
	text "Oh, I just love"
	line "your ride! Can I"
	cont "have it if I win?"
	done

.BeatenText:
	text "Oh!"
	line "I lost!"
	done

GenericTrainerRoute19Swimmer6:
	generictrainer BEAUTY, OPAL, EVENT_BEAT_ROUTE_19_TRAINER_7, .SeenText, .BeatenText

	text "My boy friend"
	line "wanted to swim to"
	cont "Seafoam Islands."
	done

.SeenText:
	text "Swimming's great!"
	line "Sunburns aren't!"
	done

.BeatenText:
	text "Shocker!"
	done

GenericTrainerRoute19Swimmer7:
	generictrainer SWIMMERM, SWIMMERM_REED, EVENT_BEAT_ROUTE_19_TRAINER_8, .SeenText, .BeatenText

	text "I got a cramp!"
	line "Glub, glub..."
	done

.SeenText:
	text "These waters are"
	line "treacherous!"
	done

.BeatenText:
	text "Ooh!"
	line "Dangerous!"
	done

GenericTrainerRoute19Swimmer8:
	generictrainer BEAUTY, PEG, EVENT_BEAT_ROUTE_19_TRAINER_9, .SeenText, .BeatenText

	text "Lapras is so big,"
	line "it must keep you"
	cont "dry on water."
	done

.SeenText:
	text "I swam here, but"
	line "I'm tired."
	done

.BeatenText:
	text "I'm"
	line "exhausted..."
	done

Route19SignText:
	text "Sea Route 19"
	line "Fuchsia City -"
	cont "Seafoam Islands"
	done
