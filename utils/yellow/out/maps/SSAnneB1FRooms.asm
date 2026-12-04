; yellow-import: generated sha1 f2562002e8869b7d4dc4e01f5fd8a4c1f2258492 (edit freely; any edit keeps --apply from overwriting it)
; TODO(yellow): scripted — 1 item(s); see utils/yellow/README.md
SSAnneB1FRooms_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  2,  5, SS_ANNE_B1F, 5
	warp_event  3,  5, SS_ANNE_B1F, 5
	warp_event 12,  5, SS_ANNE_B1F, 4
	warp_event 13,  5, SS_ANNE_B1F, 4
	warp_event 22,  5, SS_ANNE_B1F, 3
	warp_event 23,  5, SS_ANNE_B1F, 3
	warp_event  2, 15, SS_ANNE_B1F, 2
	warp_event  3, 15, SS_ANNE_B1F, 2
	warp_event 12, 15, SS_ANNE_B1F, 1
	warp_event 13, 15, SS_ANNE_B1F, 1

	def_coord_events

	def_bg_events
	bg_event  3,  1, BGEVENT_ITEM + HYPER_POTION, EVENT_SS_ANNE_B1F_ROOMS_HIDDEN_HYPER_POTION

	def_object_events
	object_event  0, 13, SPRITE_SAILOR, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, GenericTrainerSSAnneB1FRoomsSailor1, -1
	object_event  2, 11, SPRITE_SAILOR, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerSSAnneB1FRoomsSailor2, -1
	object_event 12,  3, SPRITE_SAILOR, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, GenericTrainerSSAnneB1FRoomsSailor3, -1
	object_event 22,  2, SPRITE_SAILOR, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, GenericTrainerSSAnneB1FRoomsSailor4, -1
	object_event  0,  2, SPRITE_SAILOR, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, GenericTrainerSSAnneB1FRoomsSailor5, -1
	object_event  0,  4, SPRITE_FISHER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerSSAnneB1FRoomsFisher, -1
	object_event 10, 13, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, SSAnneB1FRoomsSuperNerdText, -1
	pokemon_event 11, 12, MACHOKE, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_RED, SSAnneB1FRoomsMachokeText, -1
	itemball_event 20,  2, ETHER, 1, EVENT_SS_ANNE_B1F_ROOMS_ETHER
	tmhmball_event 10,  2, TM_REST, EVENT_SS_ANNE_B1F_ROOMS_TM_REST
	itemball_event 12, 11, MAX_POTION, 1, EVENT_SS_ANNE_B1F_ROOMS_MAX_POTION

	object_const_def
	const SSANNEB1FROOMS_SAILOR1
	const SSANNEB1FROOMS_SAILOR2
	const SSANNEB1FROOMS_SAILOR3
	const SSANNEB1FROOMS_SAILOR4
	const SSANNEB1FROOMS_SAILOR5
	const SSANNEB1FROOMS_FISHER
	const SSANNEB1FROOMS_SUPER_NERD
	const SSANNEB1FROOMS_MACHOKE
	const SSANNEB1FROOMS_ETHER
	const SSANNEB1FROOMS_TM_REST
	const SSANNEB1FROOMS_MAX_POTION

GenericTrainerSSAnneB1FRoomsSailor1:
	generictrainer SAILOR, JUDE, EVENT_BEAT_SS_ANNE_10_TRAINER_0, .SeenText, .BeatenText

	text "Haha! Want to be"
	line "a sailor, mate?"
	done

.SeenText:
	text "You know what they"
	line "say about sailors"
	cont "and fighting!"
	done

.BeatenText:
	text "Right!"
	line "Good fight, mate!"
	done

GenericTrainerSSAnneB1FRoomsSailor2:
	generictrainer SAILOR, SAILOR_KYLE, EVENT_BEAT_SS_ANNE_10_TRAINER_1, .SeenText, .BeatenText

	text "Did you see the"
	line "Fishing Guru in"
	cont "Vermilion City?"
	done

.SeenText:
	text "My sailor's pride"
	line "is at stake!"
	done

.BeatenText:
	text "Your"
	line "spirit sank me!"
	done

GenericTrainerSSAnneB1FRoomsSailor3:
	generictrainer SAILOR, SAILOR_LLOYD, EVENT_BEAT_SS_ANNE_10_TRAINER_2, .SeenText, .BeatenText

	text "We caught all our"
	line "#mon while"
	cont "out at sea!"
	done

.SeenText:
	text "Us sailors have"
	line "#mon too!"
	done

.BeatenText:
	text "OK, "
	line "you're not bad."
	done

GenericTrainerSSAnneB1FRoomsSailor4:
	generictrainer SAILOR, SAILOR_MAX, EVENT_BEAT_SS_ANNE_10_TRAINER_3, .SeenText, .BeatenText

	text "Sea #mon live"
	line "in deep water."
	cont "You'll need a Rod!"
	done

.SeenText:
	text "I like feisty"
	line "kids like you!@"
	text_end

.BeatenText:
	text "Argh!"
	line "Lost it!"
	done

GenericTrainerSSAnneB1FRoomsSailor5:
	generictrainer SAILOR, NOEL, EVENT_BEAT_SS_ANNE_10_TRAINER_4, .SeenText, .BeatenText

	text "Jellyfish some-"
	line "times drift into"
	cont "the ship."
	done

.SeenText:
	text "Matey, you're"
	line "walking the plank"
	cont "if you lose!"
	done

.BeatenText:
	text "Argh!"
	line "Beaten by a kid!"
	done

GenericTrainerSSAnneB1FRoomsFisher:
	generictrainer FISHER, ZEKE, EVENT_BEAT_SS_ANNE_10_TRAINER_5, .SeenText, .BeatenText

	text "I was going to"
	line "make you my"
	cont "assistant too!"
	done

.SeenText:
	text "Hello stranger!"
	line "Stop and chat!"

	para "All my #mon"
	line "are from the sea!"
	done

.BeatenText:
	text "Darn!"
	line "I let that one"
	cont "get away!"
	done

SSAnneB1FRoomsSuperNerdText:
	text "My buddy, Machoke,"
	line "is super strong!"

	para "He has enough"
	line "Strength to move"
	cont "big rocks!"
	done

SSAnneB1FRoomsMachokeText:
	text "Machoke: Gwoh!"
	line "Goggoh!@"
	text_end
