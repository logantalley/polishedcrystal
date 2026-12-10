Route25_MapScriptHeader:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_NEWMAP, .BillsHouseCallback

INCLUDE "data/maps/yellow_warps/Route25.asm"

	def_coord_events

	def_bg_events
	bg_event 43,  3, BGEVENT_JUMPTEXT, .BillSignText ; TEXT_ROUTE25_BILL_SIGN
	bg_event 38,  3, BGEVENT_ITEM + ETHER, EVENT_ROUTE_25_HIDDEN_ETHER ; HiddenItems
	bg_event 10,  1, BGEVENT_ITEM + ELIXIR, EVENT_ROUTE_25_HIDDEN_ELIXIR ; HiddenItems

	def_object_events
	object_event 14, 2, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, .Youngster1Trainer, -1 ; TEXT_ROUTE25_YOUNGSTER1, OPP_YOUNGSTER, 5
	object_event 18, 5, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, .Youngster2Trainer, -1 ; TEXT_ROUTE25_YOUNGSTER2, OPP_YOUNGSTER, 6
	object_event 24, 4, SPRITE_ACE_TRAINER_M, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, .CooltrainerMTrainer, -1 ; TEXT_ROUTE25_COOLTRAINER_M, OPP_JR_TRAINER_M, 2
	object_event 18, 8, SPRITE_ACE_TRAINER_F, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, .CooltrainerF1Trainer, -1 ; TEXT_ROUTE25_COOLTRAINER_F1, OPP_LASS, 9
	object_event 32, 3, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, .Youngster3Trainer, -1 ; TEXT_ROUTE25_YOUNGSTER3, OPP_YOUNGSTER, 7
	object_event 37, 4, SPRITE_ACE_TRAINER_F, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, .CooltrainerF2Trainer, -1 ; TEXT_ROUTE25_COOLTRAINER_F2, OPP_LASS, 10
	object_event 8, 4, SPRITE_HIKER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, .Hiker1Trainer, -1 ; TEXT_ROUTE25_HIKER1, OPP_HIKER, 2
	object_event 23, 9, SPRITE_HIKER, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, .Hiker2Trainer, -1 ; TEXT_ROUTE25_HIKER2, OPP_HIKER, 3
	object_event 13, 7, SPRITE_HIKER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, .Hiker3Trainer, -1 ; TEXT_ROUTE25_HIKER3, OPP_HIKER, 4
	tmhmball_event 22, 2, TM_FOCUS_BLAST, EVENT_HIDE_ROUTE_25_ITEM ; TEXT_ROUTE25_TM_SEISMIC_TOSS
	cuttree_event 26, 3, -1

.Youngster1SeenText:
	text "Local trainers"
	line "come here to"
	cont "practice!"
	done

.Youngster1BeatenText:
	text "You're"
	line "decent."
	done

.Youngster1Trainer:
	generictrainer YOUNGSTER, 5, EVENT_BEAT_ROUTE_25_TRAINER_0, .Youngster1SeenText, .Youngster1BeatenText
	text "All POKéMON have"
	line "weaknesses. It's"
	cont "best to raise"
	cont "different kinds."
	done

.Youngster2SeenText:
	text "Dad took me to a"
	line "great party on"
	cont "S.S.ANNE at"
	cont "VERMILION CITY!"
	done

.Youngster2BeatenText:
	text "I'm"
	line "not mad!"
	done

.Youngster2Trainer:
	generictrainer YOUNGSTER, 6, EVENT_BEAT_ROUTE_25_TRAINER_1, .Youngster2SeenText, .Youngster2BeatenText
	text "On S.S.ANNE, I"
	line "saw trainers from"
	cont "around the world."
	done

.CooltrainerMSeenText:
	text "I'm a cool guy."
	line "I've got a girl"
	cont "friend!"
	done

.CooltrainerMBeatenText:
	text "Aww,"
	line "darn..."
	done

.CooltrainerMTrainer:
	generictrainer CAMPER, 2, EVENT_BEAT_ROUTE_25_TRAINER_2, .CooltrainerMSeenText, .CooltrainerMBeatenText
	text "Oh well. My girl"
	line "will cheer me up."
	done

.CooltrainerF1SeenText:
	text "Hi! My boy"
	line "friend is cool!"
	done

.CooltrainerF1BeatenText:
	text "I'm in"
	line "a slump!"
	done

.CooltrainerF1Trainer:
	generictrainer LASS, 9, EVENT_BEAT_ROUTE_25_TRAINER_3, .CooltrainerF1SeenText, .CooltrainerF1BeatenText
	text "I wish my guy was"
	line "as good as you!"
	done

.Youngster3SeenText:
	text "I knew I had to"
	line "fight you!"
	done

.Youngster3BeatenText:
	text "I knew"
	line "I'd lose too!"
	done

.Youngster3Trainer:
	generictrainer YOUNGSTER, 7, EVENT_BEAT_ROUTE_25_TRAINER_4, .Youngster3SeenText, .Youngster3BeatenText
	text "If your POKéMON"
	line "gets confused or"
	cont "falls asleep,"
	cont "switch it!"
	done

.CooltrainerF2SeenText:
	text "My friend has a"
	line "cute POKéMON."
	cont "I'm so jealous!"
	done

.CooltrainerF2BeatenText:
	text "I'm"
	line "not so jealous!"
	done

.CooltrainerF2Trainer:
	generictrainer LASS, 10, EVENT_BEAT_ROUTE_25_TRAINER_5, .CooltrainerF2SeenText, .CooltrainerF2BeatenText
	text "You came from MT."
	line "MOON? May I have"
	cont "a CLEFAIRY?"
	done

.Hiker1SeenText:
	text "I just got down"
	line "from MT.MOON,"
	cont "but I'm ready!"
	done

.Hiker1BeatenText:
	text "You"
	line "worked hard!"
	done

.Hiker1Trainer:
	generictrainer HIKER, 2, EVENT_BEAT_ROUTE_25_TRAINER_6, .Hiker1SeenText, .Hiker1BeatenText
	text "Drat!"
	line "A ZUBAT bit me"
	cont "back in there."
	done

.Hiker2SeenText:
	text "I'm off to see a"
	line "POKéMON collector"
	cont "at the cape!"
	done

.Hiker2BeatenText:
	text "You"
	line "got me."
	done

.Hiker2Trainer:
	generictrainer HIKER, 3, EVENT_BEAT_ROUTE_25_TRAINER_7, .Hiker2SeenText, .Hiker2BeatenText
	text "The collector has"
	line "many rare kinds"
	cont "of POKéMON."
	done

.Hiker3SeenText:
	text "You're going to"
	line "see BILL? First,"
	cont "let's fight!"
	done

.Hiker3BeatenText:
	text "You're"
	line "something."
	done

.Hiker3Trainer:
	generictrainer HIKER, 4, EVENT_BEAT_ROUTE_25_TRAINER_8, .Hiker3SeenText, .Hiker3BeatenText
	text "The trail below"
	line "is a shortcut to"
	cont "CERULEAN CITY."
	done

.BillsHouseCallback: ; Yellow resets Bill's house when you leave it
	checkevent EVENT_LEFT_BILLS_HOUSE_AFTER_HELPING
	iftruefwd .done
	checkevent EVENT_MET_BILL_2
	iftruefwd .met_bill
	clearevent EVENT_BILL_SAID_USE_CELL_SEPARATOR ; left mid-way: Bill is a Pokémon again
	clearevent EVENT_HIDE_BILL_POKEMON
	endcallback
.met_bill
	checkevent EVENT_GOT_SS_TICKET
	iffalsefwd .done
	setevent EVENT_LEFT_BILLS_HOUSE_AFTER_HELPING
	setevent EVENT_HIDE_NUGGET_BRIDGE_GUY
	setevent EVENT_HIDE_BILL_1
	clearevent EVENT_HIDE_BILL_2
.done
	endcallback

.BillSignText:
	text "SEA COTTAGE"
	line "BILL lives here!"
	done
