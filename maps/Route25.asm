Route25_MapScriptHeader:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_NEWMAP, Route25ToggleBillsCallback
	callback MAPCALLBACK_TILES, Route25CutTreeCallback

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
	cuttree_event 26,  3, -1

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
	const ROUTE25_CUT_TREE

Route25ToggleBillsCallback:
	checkevent EVENT_LEFT_BILLS_HOUSE_AFTER_HELPING
	iftruefwd .done
	checkevent EVENT_MET_BILL_2
	iftruefwd .met_bill
	clearevent EVENT_BILL_SAID_USE_CELL_SEPARATOR
	clearevent EVENT_TOGGLE_BILL_POKEMON
	endcallback

.met_bill
	checkevent EVENT_GOT_SS_TICKET
	iffalsefwd .done
	setevent EVENT_LEFT_BILLS_HOUSE_AFTER_HELPING
	setevent EVENT_TOGGLE_NUGGET_BRIDGE_GUY
	setevent EVENT_TOGGLE_BILL_1
	clearevent EVENT_TOGGLE_BILL_2
.done
	endcallback

Route25CutTreeCallback:
	; Yellow swaps the cut tree's block; PC uses a cut tree object on the cut block
	changeblock 26, 2, $6e
	endcallback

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
