; yellow-import: generated sha1 fba2948e942cd4363b744e0658b0424c8369a4c3 (edit freely; any edit keeps --apply from overwriting it)
; TODO(yellow): scripted — 2 item(s); see utils/yellow/README.md
VictoryRoad2F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  0,  8, VICTORY_ROAD_1F, 3
	warp_event 29,  7, ROUTE_23, 4
	warp_event 29,  8, ROUTE_23, 4
	warp_event 23,  7, VICTORY_ROAD_3F, 1
	warp_event 25, 14, VICTORY_ROAD_3F, 3
	warp_event 27,  7, VICTORY_ROAD_3F, 2
	warp_event  1,  1, VICTORY_ROAD_3F, 4

	def_coord_events

	def_bg_events
	bg_event  5,  2, BGEVENT_ITEM + ULTRA_BALL, EVENT_VICTORY_ROAD_2F_HIDDEN_ULTRA_BALL
	bg_event 26,  7, BGEVENT_ITEM + FULL_RESTORE, EVENT_VICTORY_ROAD_2F_HIDDEN_FULL_RESTORE

	def_object_events
	object_event 12,  9, SPRITE_HIKER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, GenericTrainerVictoryRoad2FHiker, -1
	object_event 21, 13, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerVictoryRoad2FSuperNerd1, -1
	object_event 19,  8, SPRITE_ACE_TRAINER_M, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerVictoryRoad2FCooltrainerM, -1
	object_event  4,  2, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 1, GenericTrainerVictoryRoad2FSuperNerd2, -1
	object_event 26,  3, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerVictoryRoad2FSuperNerd3, -1
	object_event 11,  5, SPRITE_MON_ICON, SPRITEMOVEDATA_POKEMON, 0, MOLTRES, -1, 0, OBJECTTYPE_SCRIPT, NO_FORM, VictoryRoad2FStatic6Script, EVENT_TOGGLE_MOLTRES
	tmhmball_event 27,  5, TM_ROCK_SMASH, EVENT_VICTORY_ROAD_2F_TM_ROCK_SMASH
	itemball_event 18,  9, FULL_HEAL, 1, EVENT_VICTORY_ROAD_2F_FULL_HEAL
	tmhmball_event  9, 11, TM_FOCUS_BLAST, EVENT_VICTORY_ROAD_2F_TM_FOCUS_BLAST
	itemball_event 11,  0, GUARD_SPEC, 1, EVENT_VICTORY_ROAD_2F_GUARD_SPEC
	strengthboulder_event  4, 14
	strengthboulder_event  5,  5
	strengthboulder_event 23, 16, EVENT_TOGGLE_VICTORY_ROAD_2F_BOULDER

	object_const_def
	const VICTORYROAD2F_HIKER
	const VICTORYROAD2F_SUPER_NERD1
	const VICTORYROAD2F_COOLTRAINER_M
	const VICTORYROAD2F_SUPER_NERD2
	const VICTORYROAD2F_SUPER_NERD3
	const VICTORYROAD2F_MOLTRES
	const VICTORYROAD2F_TM_SUBMISSION
	const VICTORYROAD2F_FULL_HEAL
	const VICTORYROAD2F_TM_MEGA_KICK
	const VICTORYROAD2F_GUARD_SPEC
	const VICTORYROAD2F_BOULDER1
	const VICTORYROAD2F_BOULDER2
	const VICTORYROAD2F_BOULDER3

; yellow: VictoryRoad2F_Script also calls: VictoryRoad2FResetBoulderEventScript, VictoryRoad2FCheckBoulderEventScript

GenericTrainerVictoryRoad2FHiker:
	generictrainer BLACKBELT_T, BLACKBELT_T_EDDIE, EVENT_BEAT_VICTORY_ROAD_2_TRAINER_0, .SeenText, .BeatenText

	text "If you get stuck,"
	line "try moving some"
	cont "boulders around!"
	done

.SeenText:
	text "Victory Road is"
	line "the final test"
	cont "for trainers!"
	done

.BeatenText:
	text "Aiyah!"
	done

GenericTrainerVictoryRoad2FSuperNerd1:
	generictrainer JUGGLER, ERNIE, EVENT_BEAT_VICTORY_ROAD_2_TRAINER_1, .SeenText, .BeatenText

	text "<RIVAL> also came"
	line "through here!"
	done

.SeenText:
	text "Ah, so you wish"
	line "to challenge the"
	cont "Elite Four?"
	done

.BeatenText:
	text "You"
	line "got me!"
	done

GenericTrainerVictoryRoad2FCooltrainerM:
	generictrainer TAMER, TAMER_JEFF, EVENT_BEAT_VICTORY_ROAD_2_TRAINER_2, .SeenText, .BeatenText

	text "You earned the"
	line "right to be on"
	cont "Victory Road!"
	done

.SeenText:
	text "Come on!"
	line "I'll whip you!"
	done

.BeatenText:
	text "I got"
	line "whipped!"
	done

GenericTrainerVictoryRoad2FSuperNerd2:
	generictrainer POKEMANIAC, POKEMANIAC_IRA, EVENT_BEAT_VICTORY_ROAD_2_TRAINER_3, .SeenText, .BeatenText

	text "I can beat you"
	line "when it comes to"
	cont "knowledge about"
	cont "#mon!"
	done

.SeenText:
	text "If you can get"
	line "through here, you"
	cont "can go meet the"
	cont "Elite Four!"
	done

.BeatenText:
	text "No!"
	line "Unbelievable!"
	done

GenericTrainerVictoryRoad2FSuperNerd3:
	generictrainer JUGGLER, HAL, EVENT_BEAT_VICTORY_ROAD_2_TRAINER_4, .SeenText, .BeatenText

	text "Many trainers give"
	line "up the challenge"
	cont "here."
	done

.SeenText:
	text "Is Victory Road"
	line "too tough?"
	done

.BeatenText:
	text "Well"
	line "done!"
	done

VictoryRoad2FStatic6Script:
; static encounter from Yellow (VictoryRoad2FMoltresText)
	faceplayer
	cry MOLTRES
	pause 15
	loadwildmon MOLTRES, 50
	startbattle
	disappear VICTORYROAD2F_MOLTRES
	reloadmapafterbattle
	end

VictoryRoad2FMoltresBattleText:
	text "Gyaoo!@"
	text_end
