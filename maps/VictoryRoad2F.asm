VictoryRoad2F_MapScriptHeader:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_NEWMAP, .ResetFloor1
	callback MAPCALLBACK_TILES, .Tiles
	callback MAPCALLBACK_CMDQUEUE, .Stones

INCLUDE "data/maps/yellow_warps/VictoryRoad2F.asm"

	def_coord_events

	def_bg_events
	bg_event  5,  2, BGEVENT_ITEM + ULTRA_BALL, EVENT_VICTORY_ROAD_2F_HIDDEN_ULTRA_BALL ; HiddenItems
	bg_event 26,  7, BGEVENT_ITEM + FULL_RESTORE, EVENT_VICTORY_ROAD_2F_HIDDEN_FULL_RESTORE ; HiddenItems

	def_object_events
	object_event 12, 9, SPRITE_HIKER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, .HikerTrainer, -1 ; TEXT_VICTORYROAD2F_HIKER, OPP_BLACKBELT, 9
	object_event 21, 13, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, .SuperNerd1Trainer, -1 ; TEXT_VICTORYROAD2F_SUPER_NERD1, OPP_JUGGLER, 2
	object_event 19, 8, SPRITE_ACE_TRAINER_M, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, .CooltrainerMTrainer, -1 ; TEXT_VICTORYROAD2F_COOLTRAINER_M, OPP_TAMER, 5
	object_event 4, 2, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 1, .SuperNerd2Trainer, -1 ; TEXT_VICTORYROAD2F_SUPER_NERD2, OPP_POKEMANIAC, 6
	object_event 26, 3, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, .SuperNerd3Trainer, -1 ; TEXT_VICTORYROAD2F_SUPER_NERD3, OPP_JUGGLER, 5
	object_event 11, 5, SPRITE_MON_ICON, SPRITEMOVEDATA_POKEMON, 0, MOLTRES, -1, PAL_MON_RED, OBJECTTYPE_SCRIPT, NO_FORM, .MoltresScript, EVENT_HIDE_MOLTRES ; TEXT_VICTORYROAD2F_MOLTRES, MOLTRES, 50
	tmhmball_event 27, 5, TM_DRAIN_PUNCH, EVENT_HIDE_VICTORY_ROAD_2F_ITEM_1 ; TEXT_VICTORYROAD2F_TM_SUBMISSION
	itemball_event 18, 9, FULL_HEAL, 1, EVENT_HIDE_VICTORY_ROAD_2F_ITEM_2 ; TEXT_VICTORYROAD2F_FULL_HEAL
	tmhmball_event 9, 11, TM_GIGA_IMPACT, EVENT_HIDE_VICTORY_ROAD_2F_ITEM_3 ; TEXT_VICTORYROAD2F_TM_MEGA_KICK
	itemball_event 11, 0, GUARD_SPEC, 1, EVENT_HIDE_VICTORY_ROAD_2F_ITEM_4 ; TEXT_VICTORYROAD2F_GUARD_SPEC
	strengthboulder_event 4, 14, -1 ; TEXT_VICTORYROAD2F_BOULDER1
	strengthboulder_event 5, 5, -1 ; TEXT_VICTORYROAD2F_BOULDER2
	strengthboulder_event 23, 16, EVENT_HIDE_VICTORY_ROAD_2F_BOULDER ; TEXT_VICTORYROAD2F_BOULDER3

	object_const_def
	const_skip 10
	const VICTORYROAD2F_BOULDER1
	const VICTORYROAD2F_BOULDER2
	const VICTORYROAD2F_BOULDER3

.ResetFloor1:
	clearevent EVENT_VICTORY_ROAD_1_BOULDER_ON_SWITCH
	endcallback

.Tiles:
	switch_tiles EVENT_VICTORY_ROAD_2_BOULDER_ON_SWITCH1, 0, 16, VICTORY_ROAD_2F_SWITCH1_PRESSED, 6, 8, $15
	switch_tiles EVENT_VICTORY_ROAD_2_BOULDER_ON_SWITCH2, 8, 16, VICTORY_ROAD_2F_SWITCH2_PRESSED, 22, 14, $1d
	endcallback

.Stones:
	usestonetable .StoneTable
	endcallback

.StoneTable:
	stonetable 8, VICTORYROAD2F_BOULDER1, .Switch1
	stonetable 8, VICTORYROAD2F_BOULDER2, .Switch1
	stonetable 8, VICTORYROAD2F_BOULDER3, .Switch1
	stonetable 9, VICTORYROAD2F_BOULDER1, .Switch2
	stonetable 9, VICTORYROAD2F_BOULDER2, .Switch2
	stonetable 9, VICTORYROAD2F_BOULDER3, .Switch2
	db -1

.Switch1:
	switch_pressed EVENT_VICTORY_ROAD_2_BOULDER_ON_SWITCH1, 0, 16, VICTORY_ROAD_2F_SWITCH1_PRESSED, 6, 8, $15

.Switch2:
	switch_pressed EVENT_VICTORY_ROAD_2_BOULDER_ON_SWITCH2, 8, 16, VICTORY_ROAD_2F_SWITCH2_PRESSED, 22, 14, $1d


.HikerSeenText:
	text "VICTORY ROAD is"
	line "the final test"
	cont "for trainers!"
	done

.HikerBeatenText:
	text "Aiyah!"
	done

.HikerTrainer:
	generictrainer BLACKBELT_T, 9, EVENT_BEAT_VICTORY_ROAD_2_TRAINER_0, .HikerSeenText, .HikerBeatenText
	text "If you get stuck,"
	line "try moving some"
	cont "boulders around!"
	done

.SuperNerd1SeenText:
	text "Ah, so you wish"
	line "to challenge the"
	cont "ELITE FOUR?"
	done

.SuperNerd1BeatenText:
	text "You"
	line "got me!"
	done

.SuperNerd1Trainer:
	generictrainer JUGGLER, 2, EVENT_BEAT_VICTORY_ROAD_2_TRAINER_1, .SuperNerd1SeenText, .SuperNerd1BeatenText
	text "<RIVAL> also came"
	line "through here!"
	done

.CooltrainerMSeenText:
	text "Come on!"
	line "I'll whip you!"
	done

.CooltrainerMBeatenText:
	text "I got"
	line "whipped!"
	done

.CooltrainerMTrainer:
	generictrainer TAMER, 5, EVENT_BEAT_VICTORY_ROAD_2_TRAINER_2, .CooltrainerMSeenText, .CooltrainerMBeatenText
	text "You earned the"
	line "right to be on"
	cont "VICTORY ROAD!"
	done

.SuperNerd2SeenText:
	text "If you can get"
	line "through here, you"
	cont "can go meet the"
	cont "ELITE FOUR!"
	done

.SuperNerd2BeatenText:
	text "No!"
	line "Unbelievable!"
	done

.SuperNerd2Trainer:
	generictrainer POKEMANIAC, 6, EVENT_BEAT_VICTORY_ROAD_2_TRAINER_3, .SuperNerd2SeenText, .SuperNerd2BeatenText
	text "I can beat you"
	line "when it comes to"
	cont "knowledge about"
	cont "POKéMON!"
	done

.SuperNerd3SeenText:
	text "Is VICTORY ROAD"
	line "too tough?"
	done

.SuperNerd3BeatenText:
	text "Well"
	line "done!"
	done

.SuperNerd3Trainer:
	generictrainer JUGGLER, 5, EVENT_BEAT_VICTORY_ROAD_2_TRAINER_4, .SuperNerd3SeenText, .SuperNerd3BeatenText
	text "Many trainers give"
	line "up the challenge"
	cont "here."
	done

.MoltresScript:
	static_mon MOLTRES, 50, EVENT_BEAT_MOLTRES, .MoltresText, CRY

.MoltresText:
	text "Gyaoo!"
	done

.Todo:
	text "TODO"
	done
