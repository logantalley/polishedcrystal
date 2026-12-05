; yellow-import: generated sha1 b802783fe5a0241812b4917c91e3c5c673efab1a (edit freely; any edit keeps --apply from overwriting it)
; TODO(yellow): scripted — 2 item(s); see utils/yellow/README.md
VictoryRoad3F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event 23,  7, VICTORY_ROAD_2F, 4
	warp_event 26,  8, VICTORY_ROAD_2F, 6
	warp_event 27, 15, VICTORY_ROAD_2F, 5
	warp_event  2,  0, VICTORY_ROAD_2F, 7

	def_coord_events

	def_bg_events

	def_object_events
	object_event 28,  5, SPRITE_ACE_TRAINER_M, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 1, GenericTrainerVictoryRoad3FCooltrainerM1, -1
	object_event  7, 13, SPRITE_LASS, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, GenericTrainerVictoryRoad3FCooltrainerF1, -1
	object_event  6, 14, SPRITE_ACE_TRAINER_M, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, GenericTrainerVictoryRoad3FCooltrainerM2, -1
	object_event 13,  3, SPRITE_LASS, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, GenericTrainerVictoryRoad3FCooltrainerF2, -1
	itemball_event 26,  5, MAX_REVIVE, 1, EVENT_VICTORY_ROAD_3F_MAX_REVIVE
	tmhmball_event  7,  7, TM_EXPLOSION, EVENT_VICTORY_ROAD_3F_TM_EXPLOSION
	strengthboulder_event 22,  3
	strengthboulder_event 13, 12
	strengthboulder_event 24, 10
	strengthboulder_event 22, 15, EVENT_TOGGLE_VICTORY_ROAD_3F_BOULDER

	object_const_def
	const VICTORYROAD3F_COOLTRAINER_M1
	const VICTORYROAD3F_COOLTRAINER_F1
	const VICTORYROAD3F_COOLTRAINER_M2
	const VICTORYROAD3F_COOLTRAINER_F2
	const VICTORYROAD3F_MAX_REVIVE
	const VICTORYROAD3F_TM_EXPLOSION
	const VICTORYROAD3F_BOULDER1
	const VICTORYROAD3F_BOULDER2
	const VICTORYROAD3F_BOULDER3
	const VICTORYROAD3F_BOULDER4

; yellow: VictoryRoad3F_Script also calls: VictoryRoad3FCheckBoulderEventScript

GenericTrainerVictoryRoad3FCooltrainerM1:
	generictrainer COOLTRAINERM, COOLTRAINERM_NEIL, EVENT_BEAT_VICTORY_ROAD_3_TRAINER_0, .SeenText, .BeatenText

	text "You beat Giovanni"
	line "of Team Rocket?"
	done

.SeenText:
	text "I heard rumors of"
	line "a child prodigy!"
	done

.BeatenText:
	text "The"
	line "rumors were true!"
	done

GenericTrainerVictoryRoad3FCooltrainerF1:
	generictrainer COOLTRAINERF, BREE, EVENT_BEAT_VICTORY_ROAD_3_TRAINER_1, .SeenText, .BeatenText

	text "You showed me just"
	line "how good I was!"
	done

.SeenText:
	text "I'll show you just"
	line "how good you are!"
	done

.BeatenText:
	text "I'm"
	line "furious!"
	done

GenericTrainerVictoryRoad3FCooltrainerM2:
	generictrainer COOLTRAINERM, COOLTRAINERM_ORSON, EVENT_BEAT_VICTORY_ROAD_3_TRAINER_2, .SeenText, .BeatenText

	text "All trainers here"
	line "are headed to the"
	cont "#mon League!"
	cont "Be careful!"
	done

.SeenText:
	text "Only the chosen"
	line "can pass here!"
	done

.BeatenText:
	text "I"
	line "don't believe it!"
	done

GenericTrainerVictoryRoad3FCooltrainerF2:
	generictrainer COOLTRAINERF, CLEO, EVENT_BEAT_VICTORY_ROAD_3_TRAINER_3, .SeenText, .BeatenText

	text "By fighting tough"
	line "battles, you get"
	cont "stronger!"
	done

.SeenText:
	text "Trainers live to"
	line "seek stronger"
	cont "opponents!"
	done

.BeatenText:
	text "Oh!"
	line "So strong!"
	done
