SilphCo6F_MapScriptHeader:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_TILES, SilphCo6FCardKeyDoorsCallback

	def_warp_events
	warp_event 16,  0, SILPH_CO_7F, 2
	warp_event 14,  0, SILPH_CO_5F, 1
	warp_event 18,  0, SILPH_CO_ELEVATOR, 1
	warp_event  3,  3, SILPH_CO_4F, 5
	warp_event 23,  3, SILPH_CO_2F, 7

	def_coord_events

	def_bg_events
	bg_event  5, 12, BGEVENT_IFNOTSET, SilphCo6FDoor1Script
	bg_event  5, 13, BGEVENT_IFNOTSET, SilphCo6FDoor1Script

	def_object_events
	object_event 10,  6, SPRITE_SILPH_EMPLOYEE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, SilphCo6FSilphWorkerM1TookOverTheBuildingScript, -1
	object_event 20,  6, SPRITE_SILPH_EMPLOYEE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, SilphCo6FSilphWorkerMHelpMePleaseScript, -1
	object_event 21,  6, SPRITE_TEACHER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, SilphCo6FSilphWorkerF1SuchACowardScript, -1
	object_event 11, 10, SPRITE_TEACHER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, SilphCo6FSilphWorkerF2TeamRocketConquerWorldScript, -1
	object_event 18, 13, SPRITE_SILPH_EMPLOYEE, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, SilphCo6FSilphWorkerM3TargetedSilphScript, -1
	object_event 17,  3, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, GenericTrainerSilphCo6FRocket1, EVENT_TOGGLE_SILPH_CO_6F_1
	object_event  7,  8, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerSilphCo6FScientist, EVENT_TOGGLE_SILPH_CO_6F_2
	object_event 14, 15, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, GenericTrainerSilphCo6FRocket2, EVENT_TOGGLE_SILPH_CO_6F_3
	itemball_event  3, 12, HP_UP, 1, EVENT_SILPH_CO_6F_HP_UP
	itemball_event  2, 15, X_ACCURACY, 1, EVENT_SILPH_CO_6F_X_ACCURACY

	object_const_def
	const SILPHCO6F_SILPH_WORKER_M1
	const SILPHCO6F_SILPH_WORKER_M2
	const SILPHCO6F_SILPH_WORKER_F1
	const SILPHCO6F_SILPH_WORKER_F2
	const SILPHCO6F_SILPH_WORKER_M3
	const SILPHCO6F_ROCKET1
	const SILPHCO6F_SCIENTIST
	const SILPHCO6F_ROCKET2
	const SILPHCO6F_HP_UP
	const SILPHCO6F_X_ACCURACY

SilphCo6FSilphWorkerM3TargetedSilphScript:
	checkevent EVENT_BEAT_SILPH_CO_GIOVANNI
	iftrue_jumptextfaceplayer SilphCo6FSilphWorkerM3WorkForSilphText
	jumptextfaceplayer SilphCo6FSilphWorkerM3TargetedSilphText

SilphCo6FSilphWorkerF2TeamRocketConquerWorldScript:
	checkevent EVENT_BEAT_SILPH_CO_GIOVANNI
	iftrue_jumptextfaceplayer SilphCo6FSilphWorkerF2TeamRocketRanText
	jumptextfaceplayer SilphCo6FSilphWorkerF2TeamRocketConquerWorldText

SilphCo6FSilphWorkerF1SuchACowardScript:
	checkevent EVENT_BEAT_SILPH_CO_GIOVANNI
	iftrue_jumptextfaceplayer SilphCo6FSilphWorkerF1HaveToMarryHimText
	jumptextfaceplayer SilphCo6FSilphWorkerF1SuchACowardText

SilphCo6FSilphWorkerMHelpMePleaseScript:
	checkevent EVENT_BEAT_SILPH_CO_GIOVANNI
	iftrue_jumptextfaceplayer SilphCo6FSilphWorkerMWeGotEngagedText
	jumptextfaceplayer SilphCo6FSilphWorkerMHelpMePleaseText

SilphCo6FSilphWorkerM1TookOverTheBuildingScript:
	checkevent EVENT_BEAT_SILPH_CO_GIOVANNI
	iftrue_jumptextfaceplayer SilphCo6FSilphWorkerM1BackToWorkText
	jumptextfaceplayer SilphCo6FSilphWorkerM1TookOverTheBuildingText

SilphCo6FCardKeyDoorsCallback:
	checkevent EVENT_SILPH_CO_6_UNLOCKED_DOOR
	iftruefwd .done
	changeblock 4, 12, $5f ; locked door
.done
	endcallback

SilphCo6FDoor1Script:
	dw EVENT_SILPH_CO_6_UNLOCKED_DOOR
	farscall CardKeyDoorScript
	iffalse DoNothingScript
	changeblock 4, 12, $0e
	setevent EVENT_SILPH_CO_6_UNLOCKED_DOOR
	refreshmap
	end

GenericTrainerSilphCo6FRocket1:
	generictrainer GRUNTM, GRUNTM_NED, EVENT_BEAT_SILPH_CO_6F_TRAINER_0, .SeenText, .BeatenText

	text "No matter!"
	line "My brothers will"
	cont "avenge me!"
	done

.SeenText:
	text "I am one of the 4"
	line "Rocket Brothers!"
	done

.BeatenText:
	text "Flame"
	line "out!"
	done

GenericTrainerSilphCo6FScientist:
	generictrainer SCIENTIST, SCIENTIST_NOEL, EVENT_BEAT_SILPH_CO_6F_TRAINER_1, .SeenText, .BeatenText

	text "Tiksi Branch?"
	line "It's in Russian"
	cont "no man's land!"
	done

.SeenText:
	text "That rotten"
	line "President!"

	para "He shouldn't have"
	line "sent me to the"
	cont "Tiksi Branch!"
	done

.BeatenText:
	text "Shoot!"
	done

GenericTrainerSilphCo6FRocket2:
	generictrainer GRUNTM, GRUNTM_NOLAN, EVENT_BEAT_SILPH_CO_6F_TRAINER_2, .SeenText, .BeatenText

	text "If you stand for"
	line "justice, you"
	cont "betray evil!"
	done

.SeenText:
	text "You dare betray"
	line "Team Rocket?"
	done

.BeatenText:
	text "You"
	line "traitor!"
	done

SilphCo6FSilphWorkerM1TookOverTheBuildingText:
	text "The ROCKETs came"
	line "and took over the"
	cont "building!"
	done

SilphCo6FSilphWorkerMHelpMePleaseText:
	text "Oh dear, oh dear."
	line "Help me please!"
	done

SilphCo6FSilphWorkerF1SuchACowardText:
	text "Look at him! He's"
	line "such a coward!"
	done

SilphCo6FSilphWorkerF2TeamRocketConquerWorldText:
	text "Team Rocket is"
	line "trying to conquer"
	cont "the world with"
	cont "#mon!"
	done

SilphCo6FSilphWorkerM3TargetedSilphText:
	text "They must have"
	line "targeted Silph"
	cont "for our #mon"
	cont "products."
	done

SilphCo6FSilphWorkerM1BackToWorkText:
	text "Well, better get"
	line "back to work!"
	done

SilphCo6FSilphWorkerMWeGotEngagedText:
	text "We got engaged!"
	line "Heheh!"
	done

SilphCo6FSilphWorkerF1HaveToMarryHimText:
	text "I feel so sorry"
	line "for him, I have"
	cont "to marry him!"
	done

SilphCo6FSilphWorkerF2TeamRocketRanText:
	text "Team Rocket ran"
	line "because of you!"
	done

SilphCo6FSilphWorkerM3WorkForSilphText:
	text "Come work for"
	line "Silph when you"
	cont "get older!"
	done
