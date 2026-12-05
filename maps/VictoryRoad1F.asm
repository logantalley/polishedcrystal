VictoryRoad1F_MapScriptHeader:
	def_scene_scripts
	scene_script VictoryRoad1FBoulderSwitchScene, SCENE_VICTORYROAD1F_DEFAULT

	def_callbacks
	callback MAPCALLBACK_TILES, VictoryRoad1FSwitchBlocksCallback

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

VictoryRoad1FBoulderSwitchScene:
; Yellow: CheckBoulderCoords on the floor switch(es)
	checkevent EVENT_VICTORY_ROAD_1_BOULDER_ON_SWITCH
	iftruefwd .not0
	callasm YellowCheckBoulderAt
	db 17, 13
	iffalsefwd .not0
	setevent EVENT_VICTORY_ROAD_1_BOULDER_ON_SWITCH
	playsound SFX_STRENGTH
	changeblock 8, 12, $1d
	refreshmap
.not0:
	end

VictoryRoad1FSwitchBlocksCallback:
	checkevent EVENT_VICTORY_ROAD_1_BOULDER_ON_SWITCH
	iffalsefwd .off0
	changeblock 8, 12, $1d
.off0:
	endcallback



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
