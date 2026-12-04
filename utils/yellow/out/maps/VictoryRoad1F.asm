; yellow-import: generated sha1 47d6dfa2154bb4d03955c35446f14840763f33de (edit freely; any edit keeps --apply from overwriting it)
; TODO(yellow): scripted — 2 item(s); see utils/yellow/README.md
VictoryRoad1F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  8, 17, ROUTE_23, 3
	warp_event  9, 17, ROUTE_23, 3
	warp_event  1,  1, VICTORY_ROAD_2F, 1

	def_coord_events

	def_bg_events

	def_object_events
	object_event  7,  5, SPRITE_LASS, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, GenericTrainerVictoryRoad1FCooltrainerF, -1
	object_event  3,  2, SPRITE_ACE_TRAINER_M, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, GenericTrainerVictoryRoad1FCooltrainerM, -1
	tmhmball_event 11,  0, TM_ACROBATICS, EVENT_VICTORY_ROAD_1F_TM_ACROBATICS
	itemball_event  9,  2, RARE_CANDY, 1, EVENT_VICTORY_ROAD_1F_RARE_CANDY
	strengthboulder_event  5, 15
	strengthboulder_event 14,  2
	strengthboulder_event  2, 10

	object_const_def
	const VICTORYROAD1F_COOLTRAINER_F
	const VICTORYROAD1F_COOLTRAINER_M
	const VICTORYROAD1F_TM_SKY_ATTACK
	const VICTORYROAD1F_RARE_CANDY
	const VICTORYROAD1F_BOULDER1
	const VICTORYROAD1F_BOULDER2
	const VICTORYROAD1F_BOULDER3

; yellow: VictoryRoad1F_Script also calls: .next

GenericTrainerVictoryRoad1FCooltrainerF:
	generictrainer COOLTRAINERF, EDIE, EVENT_BEAT_VICTORY_ROAD_1_TRAINER_0, .SeenText, .BeatenText

	text "I never wanted to"
	line "lose to anybody!"
	done

.SeenText:
	text "I wonder if you"
	line "are good enough"
	cont "for me!"
	done

.BeatenText:
	text "I"
	line "lost out!"
	done

GenericTrainerVictoryRoad1FCooltrainerM:
	generictrainer COOLTRAINERM, COOLTRAINERM_ROY, EVENT_BEAT_VICTORY_ROAD_1_TRAINER_1, .SeenText, .BeatenText

	text "I concede, you're"
	line "better than me!"
	done

.SeenText:
	text "I can see you're"
	line "good! Let me see"
	cont "exactly how good!"
	done

.BeatenText:
	text "I"
	line "had a chance..."
	done
