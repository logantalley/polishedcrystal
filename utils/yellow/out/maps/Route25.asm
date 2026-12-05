; yellow-import: generated sha1 86478b352743a7704672d4e5fcf12707fff711e4 (edit freely; any edit keeps --apply from overwriting it)
; TODO(yellow): scripted — 1 item(s); see utils/yellow/README.md
Route25_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event 45,  3, BILLS_HOUSE, 1

	def_coord_events

	def_bg_events
	bg_event 43,  3, BGEVENT_JUMPTEXT, Route25BillSignText
	bg_event 38,  3, BGEVENT_ITEM + ETHER, EVENT_ROUTE_25_HIDDEN_ETHER
	bg_event 10,  1, BGEVENT_ITEM + ELIXIR, EVENT_ROUTE_25_HIDDEN_ELIXIR

	def_object_events
	object_event 14,  2, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, GenericTrainerRoute25Youngster1, -1
	object_event 18,  5, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerRoute25Youngster2, -1
	object_event 24,  4, SPRITE_ACE_TRAINER_M, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerRoute25CooltrainerM, -1
	object_event 18,  8, SPRITE_LASS, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, GenericTrainerRoute25CooltrainerF1, -1
	object_event 32,  3, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, GenericTrainerRoute25Youngster3, -1
	object_event 37,  4, SPRITE_LASS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, GenericTrainerRoute25CooltrainerF2, -1
	object_event  8,  4, SPRITE_HIKER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerRoute25Hiker1, -1
	object_event 23,  9, SPRITE_HIKER, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, GenericTrainerRoute25Hiker2, -1
	object_event 13,  7, SPRITE_HIKER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, GenericTrainerRoute25Hiker3, -1
	tmhmball_event 22,  2, TM_DRAIN_PUNCH, EVENT_ROUTE_25_TM_DRAIN_PUNCH

	object_const_def
	const ROUTE25_YOUNGSTER1
	const ROUTE25_YOUNGSTER2
	const ROUTE25_COOLTRAINER_M
	const ROUTE25_COOLTRAINER_F1
	const ROUTE25_YOUNGSTER3
	const ROUTE25_COOLTRAINER_F2
	const ROUTE25_HIKER1
	const ROUTE25_HIKER2
	const ROUTE25_HIKER3
	const ROUTE25_TM_SEISMIC_TOSS

; yellow: Route25_Script also calls: Route25ToggleBillsScript

GenericTrainerRoute25Youngster1:
	generictrainer YOUNGSTER, ANDY, EVENT_BEAT_ROUTE_25_TRAINER_0, .SeenText, .BeatenText

	text "All #mon have"
	line "weaknesses. It's"
	cont "best to raise"
	cont "different kinds."
	done

.SeenText:
	text "Local trainers"
	line "come here to"
	cont "practice!"
	done

.BeatenText:
	text "You're"
	line "decent."
	done

GenericTrainerRoute25Youngster2:
	generictrainer YOUNGSTER, BRENT, EVENT_BEAT_ROUTE_25_TRAINER_1, .SeenText, .BeatenText

	text "On S.S.Anne, I"
	line "saw trainers from"
	cont "around the world."
	done

.SeenText:
	text "Dad took me to a"
	line "great party on"
	cont "S.S.Anne at"
	cont "Vermilion City!"
	done

.BeatenText:
	text "I'm"
	line "not mad!"
	done

GenericTrainerRoute25CooltrainerM:
	generictrainer JR_TRAINER_M, JR_TRAINER_M_GENE, EVENT_BEAT_ROUTE_25_TRAINER_2, .SeenText, .BeatenText

	text "Oh well. My girl"
	line "will cheer me up."
	done

.SeenText:
	text "I'm a cool guy."
	line "I've got a girl"
	cont "friend!"
	done

.BeatenText:
	text "Aww,"
	line "darn..."
	done

GenericTrainerRoute25CooltrainerF1:
	generictrainer LASS, ELLEN, EVENT_BEAT_ROUTE_25_TRAINER_3, .SeenText, .BeatenText

	text "I wish my guy was"
	line "as good as you!"
	done

.SeenText:
	text "Hi! My boy"
	line "friend is cool!"
	done

.BeatenText:
	text "I'm in"
	line "a slump!"
	done

GenericTrainerRoute25Youngster3:
	generictrainer YOUNGSTER, CHAD, EVENT_BEAT_ROUTE_25_TRAINER_4, .SeenText, .BeatenText

	text "If your #mon"
	line "gets confused or"
	cont "falls asleep,"
	cont "switch it!"
	done

.SeenText:
	text "I knew I had to"
	line "fight you!"
	done

.BeatenText:
	text "I knew"
	line "I'd lose too!"
	done

GenericTrainerRoute25CooltrainerF2:
	generictrainer LASS, LAURA, EVENT_BEAT_ROUTE_25_TRAINER_5, .SeenText, .BeatenText

	text "You came from Mt."
	line "Moon? May I have"
	cont "a Clefairy?"
	done

.SeenText:
	text "My friend has a"
	line "cute #mon."
	cont "I'm so jealous!"
	done

.BeatenText:
	text "I'm"
	line "not so jealous!"
	done

GenericTrainerRoute25Hiker1:
	generictrainer HIKER, HIKER_COREY, EVENT_BEAT_ROUTE_25_TRAINER_6, .SeenText, .BeatenText

	text "Drat!"
	line "A Zubat bit me"
	cont "back in there."
	done

.SeenText:
	text "I just got down"
	line "from Mt.Moon,"
	cont "but I'm ready!"
	done

.BeatenText:
	text "You"
	line "worked hard!"
	done

GenericTrainerRoute25Hiker2:
	generictrainer HIKER, HIKER_DALE, EVENT_BEAT_ROUTE_25_TRAINER_7, .SeenText, .BeatenText

	text "The collector has"
	line "many rare kinds"
	cont "of #mon."
	done

.SeenText:
	text "I'm off to see a"
	line "#mon collector"
	cont "at the cape!"
	done

.BeatenText:
	text "You"
	line "got me."
	done

GenericTrainerRoute25Hiker3:
	generictrainer HIKER, HIKER_DEREK, EVENT_BEAT_ROUTE_25_TRAINER_8, .SeenText, .BeatenText

	text "The trail below"
	line "is a shortcut to"
	cont "Cerulean City."
	done

.SeenText:
	text "You're going to"
	line "see Bill? First,"
	cont "let's fight!"
	done

.BeatenText:
	text "You're"
	line "something."
	done

Route25BillSignText:
	text "Sea Cottage"
	line "Bill lives here!"
	done
