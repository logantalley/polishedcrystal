; yellow-import: generated sha1 4dc22a0b2312d9655cdf2937961d1e9a3621af03 (edit freely; any edit keeps --apply from overwriting it)
Route9_MapScriptHeader:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_TILES, Route9CutTreeCallback

	def_warp_events

	def_coord_events

	def_bg_events
	bg_event 25,  7, BGEVENT_JUMPTEXT, Route9SignText
	bg_event 14,  7, BGEVENT_ITEM + ETHER, EVENT_ROUTE_9_HIDDEN_ETHER

	def_object_events
	object_event 13, 10, SPRITE_LASS, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerRoute9CooltrainerF1, -1
	object_event 24,  7, SPRITE_ACE_TRAINER_M, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, GenericTrainerRoute9AJ, -1
	object_event 31,  7, SPRITE_ACE_TRAINER_M, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, GenericTrainerRoute9CooltrainerM2, -1
	object_event 48,  8, SPRITE_LASS, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, GenericTrainerRoute9CooltrainerF2, -1
	object_event 16, 15, SPRITE_HIKER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, GenericTrainerRoute9Hiker1, -1
	object_event 43,  3, SPRITE_HIKER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerRoute9Hiker2, -1
	object_event 22,  2, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, GenericTrainerRoute9Youngster1, -1
	object_event 45, 15, SPRITE_HIKER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, GenericTrainerRoute9Hiker3, -1
	object_event 40,  8, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, GenericTrainerRoute9Youngster2, -1
	tmhmball_event 10, 15, TM_CALM_MIND, EVENT_ROUTE_9_TM_CALM_MIND
	cuttree_event  5,  8, -1

	object_const_def
	const ROUTE9_COOLTRAINER_F1
	const ROUTE9_COOLTRAINER_M1
	const ROUTE9_COOLTRAINER_M2
	const ROUTE9_COOLTRAINER_F2
	const ROUTE9_HIKER1
	const ROUTE9_HIKER2
	const ROUTE9_YOUNGSTER1
	const ROUTE9_HIKER3
	const ROUTE9_YOUNGSTER2
	const ROUTE9_TM_TELEPORT
	const ROUTE9_CUT_TREE1

GenericTrainerRoute9CooltrainerF1:
	generictrainer JR_TRAINER_F, JR_TRAINER_F_IRIS, EVENT_BEAT_ROUTE_9_TRAINER_0, .SeenText, .BeatenText

	text "You need light to"
	line "get through that"
	cont "dark tunnel ahead."
	done

.SeenText:
	text "You have #mon"
	line "with you!"
	cont "You're mine!"
	done

.BeatenText:
	text "You"
	line "deceived me!"
	done

GenericTrainerRoute9AJ:
	generictrainer YOUNGSTER, DREW, EVENT_BEAT_ROUTE_9_TRAINER_1, .SeenText, .BeatenText

	text "I'll restart my"
	line "100-win streak"
	cont "with Sandshrew."
	done

.SeenText:
	text "I aim to be the"
	line "ultimate trainer!"
	done

.BeatenText:
	text "My"
	line "Sandshrew lost?"
	done

GenericTrainerRoute9CooltrainerM2:
	generictrainer JR_TRAINER_M, JR_TRAINER_M_DEREK, EVENT_BEAT_ROUTE_9_TRAINER_2, .SeenText, .BeatenText

	text "Are you off to"
	line "Rock Tunnel too?"
	done

.SeenText:
	text "I'm taking Rock"
	line "Tunnel to go to"
	cont "Lavender..."
	done

.BeatenText:
	text "Can't"
	line "measure up!"
	done

GenericTrainerRoute9CooltrainerF2:
	generictrainer JR_TRAINER_F, RELI, EVENT_BEAT_ROUTE_9_TRAINER_3, .SeenText, .BeatenText

	text "You're obviously"
	line "talented! Good"
	cont "luck to you!"
	done

.SeenText:
	text "Don't you dare"
	line "condescend me!"
	done

.BeatenText:
	text "No!"
	line "You're too much!"
	done

GenericTrainerRoute9Hiker1:
	generictrainer HIKER, EOIN, EVENT_BEAT_ROUTE_9_TRAINER_4, .SeenText, .BeatenText

	text "You sure had guts"
	line "standing up to me"
	cont "there, eh?"
	done

.SeenText:
	text "Bwahaha!"
	line "Great! I was"
	cont "bored, eh!"
	done

.BeatenText:
	text "Keep it"
	line "coming, eh!"

	para "Oh wait. I'm out"
	line "of #mon!"
	done

GenericTrainerRoute9Hiker2:
	generictrainer HIKER, CLARKE, EVENT_BEAT_ROUTE_9_TRAINER_5, .SeenText, .BeatenText

	text "Hahaha! Kids"
	line "should be tough!"
	done

.SeenText:
	text "Hahaha!"
	line "Aren't you a"
	cont "little toughie!"
	done

.BeatenText:
	text "What's"
	line "that?"
	done

GenericTrainerRoute9Youngster1:
	generictrainer BUG_CATCHER, RICK, EVENT_BEAT_ROUTE_9_TRAINER_6, .SeenText, .BeatenText

	text "I have to collect"
	line "more than bugs to"
	cont "get stronger..."
	done

.SeenText:
	text "I got up early"
	line "every day to"
	cont "raise my #mon"
	cont "from cocoons!"
	done

.BeatenText:
	text "What?"

	para "What a total"
	line "waste of time!"
	done

GenericTrainerRoute9Hiker3:
	generictrainer HIKER, HIKER_DREW, EVENT_BEAT_ROUTE_9_TRAINER_7, .SeenText, .BeatenText

	text "Hahahaha!"
	line "Us hearty guys"
	cont "always laugh!"
	done

.SeenText:
	text "Hahahaha!"
	line "Come on, dude!"
	done

.BeatenText:
	text "Hahahaha!"
	line "You beat me fair!"
	done

GenericTrainerRoute9Youngster2:
	generictrainer BUG_CATCHER, BUG_CATCHER_DOUG, EVENT_BEAT_ROUTE_9_TRAINER_8, .SeenText, .BeatenText

	text "If you don't like"
	line "bug #mon, you"
	cont "bug me!"
	done

.SeenText:
	text "Go, my super bug"
	line "#mon!"
	done

.BeatenText:
	text "My"
	line "bugs..."
	done

Route9SignText:
	text "Route 9"
	line "Cerulean City-"
	cont "Rock Tunnel"
	done

Route9CutTreeCallback:
	; Yellow swaps the cut tree's block; PC puts a cut tree object on the cut block
	changeblock  4,  8, $4c
	endcallback
