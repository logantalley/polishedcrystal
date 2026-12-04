; yellow-import: generated sha1 d1e8e53a36de28bddb49f0f68f850e1a81602f6a (edit freely; any edit keeps --apply from overwriting it)
; TODO(yellow): scripted — 2 item(s); see utils/yellow/README.md
SilphCo8F_MapScriptHeader:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_TILES, SilphCo8FCardKeyDoorsCallback

	def_warp_events
	warp_event 16,  0, SILPH_CO_9F, 2
	warp_event 14,  0, SILPH_CO_7F, 1
	warp_event 18,  0, SILPH_CO_ELEVATOR, 1
	warp_event  3, 11, SILPH_CO_8F, 7
	warp_event  3, 15, SILPH_CO_2F, 5
	warp_event 11,  5, SILPH_CO_2F, 6
	warp_event 11,  9, SILPH_CO_8F, 4

	def_coord_events

	def_bg_events
	bg_event  7,  8, BGEVENT_IFNOTSET, SilphCo8FDoor1Script
	bg_event  7,  9, BGEVENT_IFNOTSET, SilphCo8FDoor1Script

	def_object_events
	object_event  4,  2, SPRITE_SILPH_EMPLOYEE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, SilphCo8FSilphWorkerMSilphIsFinishedText, -1
	object_event 19,  2, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, GenericTrainerSilphCo8FRocket1, EVENT_TOGGLE_SILPH_CO_8F_1
	object_event 10,  2, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, GenericTrainerSilphCo8FScientist, EVENT_TOGGLE_SILPH_CO_8F_2
	object_event 12, 15, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, GenericTrainerSilphCo8FRocket2, EVENT_TOGGLE_SILPH_CO_8F_3

	object_const_def
	const SILPHCO8F_SILPH_WORKER_M
	const SILPHCO8F_ROCKET1
	const SILPHCO8F_SCIENTIST
	const SILPHCO8F_ROCKET2

SilphCo8FCardKeyDoorsCallback:
	checkevent EVENT_SILPH_CO_8_UNLOCKED_DOOR
	iftruefwd .done
	changeblock 6, 8, $5f ; locked door
.done
	endcallback

SilphCo8FDoor1Script:
	dw EVENT_SILPH_CO_8_UNLOCKED_DOOR
	farscall CardKeyDoorScript
	iffalse DoNothingScript
	changeblock 6, 8, $0e
	setevent EVENT_SILPH_CO_8_UNLOCKED_DOOR
	refreshmap
	end

; yellow: SilphCo8F_Script also calls: SilphCo8FGateCallbackScript

GenericTrainerSilphCo8FRocket1:
	generictrainer GRUNTM, GRUNTM_RAY, EVENT_BEAT_SILPH_CO_8F_TRAINER_0, .SeenText, .BeatenText

	text "If you don't turn"
	line "back, I'll call"
	cont "for backup!"
	done

.SeenText:
	text "That's as far as"
	line "you'll go!"
	done

.BeatenText:
	text "Not"
	line "enough grit!"
	done

GenericTrainerSilphCo8FScientist:
	generictrainer SCIENTIST, PAT, EVENT_BEAT_SILPH_CO_8F_TRAINER_1, .SeenText, .BeatenText

	text "So, what do you"
	line "think of Silph"
	cont "Building's maze?"
	done

.SeenText:
	text "You're causing us"
	line "problems!"
	done

.BeatenText:
	text "Huh?"
	line "I lost?"
	done

GenericTrainerSilphCo8FRocket2:
	generictrainer GRUNTM, REED, EVENT_BEAT_SILPH_CO_8F_TRAINER_2, .SeenText, .BeatenText

	text "I'll leave you up"
	line "to my brothers!"
	done

.SeenText:
	text "I am one of the 4"
	line "Rocket Brothers!"
	done

.BeatenText:
	text "Whoo!"
	line "Oh brothers!"
	done

SilphCo8FSilphWorkerMSilphIsFinishedText:
	text "I wonder if Silph"
	line "is finished..."
	done

SilphCo8FSilphWorkerMThanksForSavingUsText:
	text "Thanks for saving"
	line "us!"
	done
