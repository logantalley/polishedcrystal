RocketHideoutB1F_MapScriptHeader:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_TILES, RocketHideoutB1FDoorCallback

	def_warp_events
	warp_event 23,  2, ROCKET_HIDEOUT_B2F, 1
	warp_event 21,  2, GAME_CORNER, 3
	warp_event 24, 19, ROCKET_HIDEOUT_ELEVATOR, 1
	warp_event 21, 24, ROCKET_HIDEOUT_B2F, 4
	warp_event 25, 19, ROCKET_HIDEOUT_ELEVATOR, 2

	def_coord_events

	def_bg_events
	bg_event 21, 15, BGEVENT_ITEM + PP_UP, EVENT_ROCKET_HIDEOUT_B1F_HIDDEN_PP_UP

	def_object_events
	object_event 26,  8, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerRocketHideoutB1FRocket1, -1
	object_event 12,  6, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, GenericTrainerRocketHideoutB1FRocket2, -1
	object_event 18, 17, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, GenericTrainerRocketHideoutB1FRocket3, -1
	object_event 15, 25, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerRocketHideoutB1FRocket4, -1
	object_event 28, 18, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerRocketHideoutB1FRocket5, -1
	itemball_event 11, 14, ESCAPE_ROPE, 1, EVENT_ROCKET_HIDEOUT_B1F_ESCAPE_ROPE
	itemball_event  9, 17, HYPER_POTION, 1, EVENT_ROCKET_HIDEOUT_B1F_HYPER_POTION

	object_const_def
	const ROCKETHIDEOUTB1F_ROCKET1
	const ROCKETHIDEOUTB1F_ROCKET2
	const ROCKETHIDEOUTB1F_ROCKET3
	const ROCKETHIDEOUTB1F_ROCKET4
	const ROCKETHIDEOUTB1F_ROCKET5
	const ROCKETHIDEOUTB1F_ESCAPE_ROPE
	const ROCKETHIDEOUTB1F_HYPER_POTION

; yellow: RocketHideoutB1F_Script also calls: RocketHideoutB1FDoorCallbackScript

RocketHideoutB1FDoorCallback:
	; the door opens once the Rocket guarding it is beaten
	checkevent EVENT_BEAT_ROCKET_HIDEOUT_1_TRAINER_4
	iftruefwd .open
	changeblock 24, 16, $54 ; door
	endcallback

.open
	setevent EVENT_ENTERED_ROCKET_HIDEOUT
	endcallback

GenericTrainerRocketHideoutB1FRocket1:
	generictrainer GRUNTM, GRUNTM_SAMMY, EVENT_BEAT_ROCKET_HIDEOUT_1_TRAINER_0, .SeenText, .BeatenText

	text "Are you dissing"
	line "Team Rocket?"
	done

.SeenText:
	text "Who are you? How"
	line "did you get here?"
	done

.BeatenText:
	text "Oww!"
	line "Beaten!"
	done

GenericTrainerRocketHideoutB1FRocket2:
	generictrainer GRUNTM, GRUNTM_ROBBY, EVENT_BEAT_ROCKET_HIDEOUT_1_TRAINER_1, .SeenText, .BeatenText

	text "You're not going"
	line "to get away with"
	cont "this, brat!"
	done

.SeenText:
	text "You broke into"
	line "our operation?"
	done

.BeatenText:
	text "Burnt!"
	done

GenericTrainerRocketHideoutB1FRocket3:
	generictrainer GRUNTM, GRUNTM_GENE, EVENT_BEAT_ROCKET_HIDEOUT_1_TRAINER_2, .SeenText, .BeatenText

	text "Silph Scope?"
	line "I don't know"
	cont "where it is!"
	done

.SeenText:
	text "Intruder alert!"
	done

.BeatenText:
	text "I"
	line "can't do it!"
	done

GenericTrainerRocketHideoutB1FRocket4:
	generictrainer GRUNTM, GRUNTM_ANDY, EVENT_BEAT_ROCKET_HIDEOUT_1_TRAINER_3, .SeenText, .BeatenText

	text "OK, I'll talk!"
	line "Take the elevator"
	cont "to see my Boss!"
	done

.SeenText:
	text "Why did you come"
	line "here?"
	done

.BeatenText:
	text "This"
	line "won't do!"
	done

GenericTrainerRocketHideoutB1FRocket5:
	generictrainer GRUNTM, GRUNTM_BRENT, EVENT_BEAT_ROCKET_HIDEOUT_1_TRAINER_4, .SeenText, .BeatenText

	text "Uh-oh, that fight"
	line "opened the door!"
	done

.SeenText:
	text "Are you lost, you"
	line "little rat?"
	done

.BeatenText:
	text "Why...?"
	done

