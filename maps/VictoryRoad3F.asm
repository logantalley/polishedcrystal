VictoryRoad3F_MapScriptHeader:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_TILES, .Tiles
	callback MAPCALLBACK_CMDQUEUE, .Stones

INCLUDE "data/maps/yellow_warps/VictoryRoad3F.asm"

	def_coord_events

	def_bg_events

	def_object_events
	object_event 28, 5, SPRITE_ACE_TRAINER_M, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 1, .CooltrainerM1Trainer, -1 ; TEXT_VICTORYROAD3F_COOLTRAINER_M1, OPP_COOLTRAINER_M, 2
	object_event 7, 13, SPRITE_ACE_TRAINER_F, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, .CooltrainerF1Trainer, -1 ; TEXT_VICTORYROAD3F_COOLTRAINER_F1, OPP_COOLTRAINER_F, 2
	object_event 6, 14, SPRITE_ACE_TRAINER_M, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, .CooltrainerM2Trainer, -1 ; TEXT_VICTORYROAD3F_COOLTRAINER_M2, OPP_COOLTRAINER_M, 3
	object_event 13, 3, SPRITE_ACE_TRAINER_F, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, .CooltrainerF2Trainer, -1 ; TEXT_VICTORYROAD3F_COOLTRAINER_F2, OPP_COOLTRAINER_F, 3
	itemball_event 26, 5, MAX_REVIVE, 1, EVENT_HIDE_VICTORY_ROAD_3F_ITEM_1 ; TEXT_VICTORYROAD3F_MAX_REVIVE
	tmhmball_event 7, 7, TM_EXPLOSION, EVENT_HIDE_VICTORY_ROAD_3F_ITEM_2 ; TEXT_VICTORYROAD3F_TM_EXPLOSION
	strengthboulder_event 22, 3, -1 ; TEXT_VICTORYROAD3F_BOULDER1
	strengthboulder_event 13, 12, -1 ; TEXT_VICTORYROAD3F_BOULDER2
	strengthboulder_event 24, 10, -1 ; TEXT_VICTORYROAD3F_BOULDER3
	strengthboulder_event 22, 15, EVENT_HIDE_VICTORY_ROAD_3F_BOULDER ; TEXT_VICTORYROAD3F_BOULDER4

	object_const_def
	const_skip 6
	const VICTORYROAD3F_BOULDER1
	const VICTORYROAD3F_BOULDER2
	const VICTORYROAD3F_BOULDER3
	const VICTORYROAD3F_BOULDER4

.Tiles:
	switch_tiles EVENT_VICTORY_ROAD_3_BOULDER_ON_SWITCH1, 2, 4, VICTORY_ROAD_3F_SWITCH1_PRESSED, 6, 10, $1d
	endcallback

.Stones:
	usestonetable .StoneTable
	endcallback

.StoneTable:
	stonetable 6, VICTORYROAD3F_BOULDER1, .Switch
	stonetable 6, VICTORYROAD3F_BOULDER2, .Switch
	stonetable 6, VICTORYROAD3F_BOULDER3, .Switch
	stonetable 6, VICTORYROAD3F_BOULDER4, .Switch
	stonetable 5, VICTORYROAD3F_BOULDER1, .Hole1
	stonetable 5, VICTORYROAD3F_BOULDER2, .Hole2
	stonetable 5, VICTORYROAD3F_BOULDER3, .Hole3
	stonetable 5, VICTORYROAD3F_BOULDER4, .Hole4
	db -1

.Switch:
	switch_pressed EVENT_VICTORY_ROAD_3_BOULDER_ON_SWITCH1, 2, 4, VICTORY_ROAD_3F_SWITCH1_PRESSED, 6, 10, $1d

.Hole1:
	boulder_hole VICTORYROAD3F_BOULDER1, EVENT_VICTORY_ROAD_3_BOULDER_ON_SWITCH2, EVENT_HIDE_VICTORY_ROAD_2F_BOULDER

.Hole2:
	boulder_hole VICTORYROAD3F_BOULDER2, EVENT_VICTORY_ROAD_3_BOULDER_ON_SWITCH2, EVENT_HIDE_VICTORY_ROAD_2F_BOULDER

.Hole3:
	boulder_hole VICTORYROAD3F_BOULDER3, EVENT_VICTORY_ROAD_3_BOULDER_ON_SWITCH2, EVENT_HIDE_VICTORY_ROAD_2F_BOULDER

.Hole4:
	boulder_hole VICTORYROAD3F_BOULDER4, EVENT_VICTORY_ROAD_3_BOULDER_ON_SWITCH2, EVENT_HIDE_VICTORY_ROAD_2F_BOULDER


.CooltrainerM1SeenText:
	text "I heard rumors of"
	line "a child prodigy!"
	done

.CooltrainerM1BeatenText:
	text "The"
	line "rumors were true!"
	done

.CooltrainerM1Trainer:
	generictrainer COOLTRAINERM, 2, EVENT_BEAT_VICTORY_ROAD_3_TRAINER_0, .CooltrainerM1SeenText, .CooltrainerM1BeatenText
	text "You beat GIOVANNI"
	line "of TEAM ROCKET?"
	done

.CooltrainerF1SeenText:
	text "I'll show you just"
	line "how good you are!"
	done

.CooltrainerF1BeatenText:
	text "I'm"
	line "furious!"
	done

.CooltrainerF1Trainer:
	generictrainer COOLTRAINERF, 2, EVENT_BEAT_VICTORY_ROAD_3_TRAINER_1, .CooltrainerF1SeenText, .CooltrainerF1BeatenText
	text "You showed me just"
	line "how good I was!"
	done

.CooltrainerM2SeenText:
	text "Only the chosen"
	line "can pass here!"
	done

.CooltrainerM2BeatenText:
	text "I"
	line "don't believe it!"
	done

.CooltrainerM2Trainer:
	generictrainer COOLTRAINERM, 3, EVENT_BEAT_VICTORY_ROAD_3_TRAINER_2, .CooltrainerM2SeenText, .CooltrainerM2BeatenText
	text "All trainers here"
	line "are headed to the"
	cont "POKéMON LEAGUE!"
	cont "Be careful!"
	done

.CooltrainerF2SeenText:
	text "Trainers live to"
	line "seek stronger"
	cont "opponents!"
	done

.CooltrainerF2BeatenText:
	text "Oh!"
	line "So strong!"
	done

.CooltrainerF2Trainer:
	generictrainer COOLTRAINERF, 3, EVENT_BEAT_VICTORY_ROAD_3_TRAINER_3, .CooltrainerF2SeenText, .CooltrainerF2BeatenText
	text "By fighting tough"
	line "battles, you get"
	cont "stronger!"
	done

.Todo:
	text "TODO"
	done
