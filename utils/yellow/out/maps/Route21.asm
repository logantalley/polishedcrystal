; yellow-import: generated sha1 1ed17155b366553aa7cc7210599549018c76426e (edit freely; any edit keeps --apply from overwriting it)
; TODO(yellow): scripted — 1 item(s); see utils/yellow/README.md
Route21_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events

	def_coord_events

	def_bg_events

	def_object_events
	object_event  4, 24, SPRITE_FISHER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 0, GenericTrainerRoute21Fisher1, -1
	object_event  6, 25, SPRITE_FISHER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 0, GenericTrainerRoute21Fisher2, -1
	object_event 10, 31, SPRITE_SWIMMER_GUY, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, GenericTrainerRoute21Swimmer1, -1
	object_event 12, 30, SPRITE_SWIMMER_GUY, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, GenericTrainerRoute21Swimmer2, -1
	object_event 16, 63, SPRITE_SWIMMER_GUY, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, GenericTrainerRoute21Swimmer3, -1
	object_event  5, 71, SPRITE_SWIMMER_GUY, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, GenericTrainerRoute21Swimmer4, -1
	object_event 15, 71, SPRITE_SWIMMER_GUY, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerRoute21Swimmer5, -1
	object_event 14, 56, SPRITE_FISHER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 0, GenericTrainerRoute21Fisher3, -1
	object_event 17, 57, SPRITE_FISHER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 0, GenericTrainerRoute21Fisher4, -1

	object_const_def
	const ROUTE21_FISHER1
	const ROUTE21_FISHER2
	const ROUTE21_SWIMMER1
	const ROUTE21_SWIMMER2
	const ROUTE21_SWIMMER3
	const ROUTE21_SWIMMER4
	const ROUTE21_SWIMMER5
	const ROUTE21_FISHER3
	const ROUTE21_FISHER4

GenericTrainerRoute21Fisher1:
	generictrainer FISHER, MURPHY, EVENT_BEAT_ROUTE_21_TRAINER_0, .SeenText, .BeatenText

	text "I can't catch"
	line "anything good!"
	done

.SeenText:
	text "You want to know"
	line "if the fish are"
	cont "biting?"
	done

.BeatenText:
	text "Dang!"
	done

GenericTrainerRoute21Fisher2:
	generictrainer FISHER, ARNOLD, EVENT_BEAT_ROUTE_21_TRAINER_1, .SeenText, .BeatenText

	text "I seem to only"
	line "catch Magikarp!"
	done

.SeenText:
	text "I got a big haul!"
	line "Wanna go for it?"
	done

.BeatenText:
	text "Darn"
	line "Magikarp!"
	done

GenericTrainerRoute21Swimmer1:
	generictrainer SWIMMERM, ESTEBAN, EVENT_BEAT_ROUTE_21_TRAINER_2, .SeenText, .BeatenText

	text "I like the"
	line "mountains too!"
	done

.SeenText:
	text "The sea cleanses"
	line "my body and soul!"
	done

.BeatenText:
	text "Ayah!"
	done

GenericTrainerRoute21Swimmer2:
	generictrainer ROUGHNECK, VAN, EVENT_BEAT_ROUTE_21_TRAINER_3, .SeenText, .BeatenText

	text "I look like what?"
	line "A studded inner"
	cont "tube? Get lost!"
	done

.SeenText:
	text "What's wrong with"
	line "me swimming?"
	done

.BeatenText:
	text "Cheap"
	line "shot!"
	done

GenericTrainerRoute21Swimmer3:
	generictrainer SWIMMERM, DUANE, EVENT_BEAT_ROUTE_21_TRAINER_4, .SeenText, .BeatenText

	text "Where'd you catch"
	line "your #mon?"
	done

.SeenText:
	text "I caught all my"
	line "#mon at sea!"
	done

.BeatenText:
	text "Diver!!"
	line "Down!!"
	done

GenericTrainerRoute21Swimmer4:
	generictrainer SWIMMERM, TYSON, EVENT_BEAT_ROUTE_21_TRAINER_5, .SeenText, .BeatenText

	text "I'm beat!"
	line "But, I still have"
	cont "the bike race and"
	cont "marathon left!"
	done

.SeenText:
	text "Right now, I'm in"
	line "a triathlon meet!"
	done

.BeatenText:
	text "Pant..."
	line "pant...pant..."
	done

GenericTrainerRoute21Swimmer5:
	generictrainer SWIMMERM, SWIMMERM_ROD, EVENT_BEAT_ROUTE_21_TRAINER_6, .SeenText, .BeatenText

	text "I'm sunburnt to a"
	line "crisp!"
	done

.SeenText:
	text "Ahh! Feel the sun"
	line "and the wind!"
	done

.BeatenText:
	text "Yow!"
	line "I lost!"
	done

GenericTrainerRoute21Fisher3:
	generictrainer FISHER, LIAM, EVENT_BEAT_ROUTE_21_TRAINER_7, .SeenText, .BeatenText

	text "I was just angry"
	line "that I couldn't"
	cont "catch anything."
	done

.SeenText:
	text "Hey, don't scare"
	line "away the fish!"
	done

.BeatenText:
	text "Sorry!"
	line "I didn't mean it!"
	done

GenericTrainerRoute21Fisher4:
	generictrainer FISHER, GIDEON, EVENT_BEAT_ROUTE_21_TRAINER_8, .SeenText, .BeatenText

	text "Oh wait! I got a"
	line "bite! Yeah!"
	done

.SeenText:
	text "Keep me company"
	line "'til I get a hit!"
	done

.BeatenText:
	text "That"
	line "burned some time."
	done
