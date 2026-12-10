VictoryRoad1F_MapScriptHeader:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_TILES, .Tiles
	callback MAPCALLBACK_CMDQUEUE, .Stones

INCLUDE "data/maps/yellow_warps/VictoryRoad1F.asm"

	def_coord_events

	def_bg_events

	def_object_events
	object_event 7, 5, SPRITE_ACE_TRAINER_F, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, .CooltrainerFTrainer, -1 ; TEXT_VICTORYROAD1F_COOLTRAINER_F, OPP_COOLTRAINER_F, 5
	object_event 3, 2, SPRITE_ACE_TRAINER_M, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, .CooltrainerMTrainer, -1 ; TEXT_VICTORYROAD1F_COOLTRAINER_M, OPP_COOLTRAINER_M, 5
	tmhmball_event 11, 0, TM_ACROBATICS, EVENT_HIDE_VICTORY_ROAD_1F_ITEM_1 ; TEXT_VICTORYROAD1F_TM_SKY_ATTACK
	itemball_event 9, 2, RARE_CANDY, 1, EVENT_HIDE_VICTORY_ROAD_1F_ITEM_2 ; TEXT_VICTORYROAD1F_RARE_CANDY
	strengthboulder_event 5, 15, -1 ; TEXT_VICTORYROAD1F_BOULDER1
	strengthboulder_event 14, 2, -1 ; TEXT_VICTORYROAD1F_BOULDER2
	strengthboulder_event 2, 10, -1 ; TEXT_VICTORYROAD1F_BOULDER3

	object_const_def
	const_skip 4
	const VICTORYROAD1F_BOULDER1
	const VICTORYROAD1F_BOULDER2
	const VICTORYROAD1F_BOULDER3

.Tiles:
	switch_tiles EVENT_VICTORY_ROAD_1_BOULDER_ON_SWITCH, 16, 12, VICTORY_ROAD_1F_SWITCH1_PRESSED, 8, 12, $1d
	endcallback

.Stones:
	usestonetable .StoneTable
	endcallback

.StoneTable:
	stonetable 5, VICTORYROAD1F_BOULDER1, .Switch
	stonetable 5, VICTORYROAD1F_BOULDER2, .Switch
	stonetable 5, VICTORYROAD1F_BOULDER3, .Switch
	db -1

.Switch:
	switch_pressed EVENT_VICTORY_ROAD_1_BOULDER_ON_SWITCH, 16, 12, VICTORY_ROAD_1F_SWITCH1_PRESSED, 8, 12, $1d


.CooltrainerFSeenText:
	text "I wonder if you"
	line "are good enough"
	cont "for me!"
	done

.CooltrainerFBeatenText:
	text "I"
	line "lost out!"
	done

.CooltrainerFTrainer:
	generictrainer COOLTRAINERF, 5, EVENT_BEAT_VICTORY_ROAD_1_TRAINER_0, .CooltrainerFSeenText, .CooltrainerFBeatenText
	text "I never wanted to"
	line "lose to anybody!"
	done

.CooltrainerMSeenText:
	text "I can see you're"
	line "good! Let me see"
	cont "exactly how good!"
	done

.CooltrainerMBeatenText:
	text "I"
	line "had a chance..."
	done

.CooltrainerMTrainer:
	generictrainer COOLTRAINERM, 5, EVENT_BEAT_VICTORY_ROAD_1_TRAINER_1, .CooltrainerMSeenText, .CooltrainerMBeatenText
	text "I concede, you're"
	line "better than me!"
	done

.Todo:
	text "TODO"
	done
