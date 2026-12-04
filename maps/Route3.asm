; yellow-import: generated sha1 337f83f7ab5d0d6c43903058126ad15c528c397d (edit freely; any edit keeps --apply from overwriting it)
; TODO(yellow): scripted — 1 item(s); see utils/yellow/README.md
Route3_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events

	def_coord_events

	def_bg_events
	bg_event 59,  9, BGEVENT_JUMPTEXT, Route3SignText

	def_object_events
	object_event 57, 11, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, Route3Text1, -1
	object_event 10,  6, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, GenericTrainerRoute3Youngster1, -1
	object_event 14,  4, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerRoute3Youngster2, -1
	object_event 16,  9, SPRITE_LASS, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, GenericTrainerRoute3CooltrainerF1, -1
	object_event 19,  5, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 1, GenericTrainerRoute3Youngster3, -1
	object_event 23,  4, SPRITE_LASS, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, GenericTrainerRoute3CooltrainerF2, -1
	object_event 22,  9, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerRoute3Youngster4, -1
	object_event 24,  6, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerRoute3Youngster5, -1
	object_event 33, 10, SPRITE_LASS, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, GenericTrainerRoute3CooltrainerF3, -1

	object_const_def
	const ROUTE3_SUPER_NERD
	const ROUTE3_YOUNGSTER1
	const ROUTE3_YOUNGSTER2
	const ROUTE3_COOLTRAINER_F1
	const ROUTE3_YOUNGSTER3
	const ROUTE3_COOLTRAINER_F2
	const ROUTE3_YOUNGSTER4
	const ROUTE3_YOUNGSTER5
	const ROUTE3_COOLTRAINER_F3

GenericTrainerRoute3Youngster1:
	generictrainer BUG_CATCHER, BEN, EVENT_BEAT_ROUTE_3_TRAINER_0, .SeenText, .BeatenText

	text "There are other"
	line "kinds of #mon"
	cont "than those found"
	cont "in the forest!"
	done

.SeenText:
	text "Hey! I met you in"
	line "Viridian Forest!"
	done

.BeatenText:
	text "You"
	line "beat me again!"
	done

GenericTrainerRoute3Youngster2:
	generictrainer YOUNGSTER, REGIS, EVENT_BEAT_ROUTE_3_TRAINER_1, .SeenText, .BeatenText

	text "Are you storing"
	line "your #mon on"
	cont "PC? Each Box can"
	cont "hold 20 #mon!"
	done

.SeenText:
	text "Hi! I like shorts!"
	line "They're comfy and"
	cont "easy to wear!"
	done

.BeatenText:
	text "I don't"
	line "believe it!"
	done

GenericTrainerRoute3CooltrainerF1:
	generictrainer LASS, FERN, EVENT_BEAT_ROUTE_3_TRAINER_2, .SeenText, .BeatenText

	text "Quit staring if"
	line "you don't want to"
	cont "fight!"
	done

.SeenText:
	text "You looked at me,"
	line "didn't you?"
	done

.BeatenText:
	text "You're"
	line "mean!"
	done

GenericTrainerRoute3Youngster3:
	generictrainer BUG_CATCHER, CALVIN, EVENT_BEAT_ROUTE_3_TRAINER_3, .SeenText, .BeatenText

	text "If a #mon Box"
	line "on the PC gets"
	cont "full, just switch"
	cont "to another Box!"
	done

.SeenText:
	text "Are you a trainer?"
	line "Let's fight!"
	done

.BeatenText:
	text "If I"
	line "had new #mon,"
	cont "I would've won!"
	done

GenericTrainerRoute3CooltrainerF2:
	generictrainer LASS, GWEN, EVENT_BEAT_ROUTE_3_TRAINER_4, .SeenText, .BeatenText

	text "Avoid fights by"
	line "not letting"
	cont "people see you!"
	done

.SeenText:
	text "That look you"
	line "gave me, it's so"
	cont "intriguing!"
	done

.BeatenText:
	text "Be nice!"
	done

GenericTrainerRoute3Youngster4:
	generictrainer YOUNGSTER, JIMMY, EVENT_BEAT_ROUTE_3_TRAINER_5, .SeenText, .BeatenText

	text "I always wear"
	line "shorts, even in"
	cont "winter!"
	done

.SeenText:
	text "Hey! You're not"
	line "wearing shorts!"
	done

.BeatenText:
	text "Lost!"
	line "Lost! Lost!"
	done

GenericTrainerRoute3Youngster5:
	generictrainer BUG_CATCHER, DAN, EVENT_BEAT_ROUTE_3_TRAINER_6, .SeenText, .BeatenText

	text "Trained #mon"
	line "are stronger than"
	cont "the wild ones!"
	done

.SeenText:
	text "You can fight my"
	line "new #mon!"
	done

.BeatenText:
	text "Done"
	line "like dinner!"
	done

GenericTrainerRoute3CooltrainerF3:
	generictrainer LASS, LASS_HOLLY, EVENT_BEAT_ROUTE_3_TRAINER_7, .SeenText, .BeatenText

	text "Route 4 is at the"
	line "foot of Mt.Moon."
	done

.SeenText:
	text "Eek! Did you"
	line "touch me?"
	done

.BeatenText:
	text "That's it?"
	done

Route3Text1:
	text "Whew... I better"
	line "take a rest..."
	cont "Groan..."

	para "That tunnel from"
	line "Cerulean takes a"
	cont "lot out of you!"
	done

Route3SignText:
	text "Route 3"
	line "Mt.Moon Ahead"
	done
