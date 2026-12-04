; yellow-import: generated sha1 4f50fc0198f4fb7eb63a49ed14b5394247835a45 (edit freely; any edit keeps --apply from overwriting it)
; TODO(yellow): scripted — 2 item(s); see utils/yellow/README.md
SilphCo3F_MapScriptHeader:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_TILES, SilphCo3FCardKeyDoorsCallback

	def_warp_events
	warp_event 26,  0, SILPH_CO_2F, 2
	warp_event 24,  0, SILPH_CO_4F, 1
	warp_event 20,  0, SILPH_CO_ELEVATOR, 1
	warp_event 23, 11, SILPH_CO_3F, 10
	warp_event  3,  3, SILPH_CO_5F, 6
	warp_event  3, 15, SILPH_CO_5F, 7
	warp_event 27,  3, SILPH_CO_2F, 4
	warp_event  3, 11, SILPH_CO_9F, 4
	warp_event 11, 11, SILPH_CO_7F, 5
	warp_event 27, 15, SILPH_CO_3F, 4

	def_coord_events

	def_bg_events
	bg_event  9,  8, BGEVENT_IFNOTSET, SilphCo3FDoor1Script
	bg_event  9,  9, BGEVENT_IFNOTSET, SilphCo3FDoor1Script
	bg_event 17,  8, BGEVENT_IFNOTSET, SilphCo3FDoor2Script
	bg_event 17,  9, BGEVENT_IFNOTSET, SilphCo3FDoor2Script

	def_object_events
	object_event 24,  8, SPRITE_SILPH_EMPLOYEE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, SilphCo3FSilphWorkerMWhatShouldIDoText, -1
	object_event 20,  7, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, GenericTrainerSilphCo3FRocket, EVENT_TOGGLE_SILPH_CO_3F_1
	object_event  7,  9, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerSilphCo3FScientist, EVENT_TOGGLE_SILPH_CO_3F_2
	itemball_event  8,  5, HYPER_POTION, 1, EVENT_SILPH_CO_3F_HYPER_POTION

	object_const_def
	const SILPHCO3F_SILPH_WORKER_M
	const SILPHCO3F_ROCKET
	const SILPHCO3F_SCIENTIST
	const SILPHCO3F_HYPER_POTION

SilphCo3FCardKeyDoorsCallback:
	checkevent EVENT_SILPH_CO_3_UNLOCKED_DOOR1
	iftruefwd .door2
	changeblock 8, 8, $5f ; locked door
.door2
	checkevent EVENT_SILPH_CO_3_UNLOCKED_DOOR2
	iftruefwd .done
	changeblock 16, 8, $5f ; locked door
.done
	endcallback

SilphCo3FDoor1Script:
	dw EVENT_SILPH_CO_3_UNLOCKED_DOOR1
	farscall CardKeyDoorScript
	iffalse DoNothingScript
	changeblock 8, 8, $0e
	setevent EVENT_SILPH_CO_3_UNLOCKED_DOOR1
	refreshmap
	end

SilphCo3FDoor2Script:
	dw EVENT_SILPH_CO_3_UNLOCKED_DOOR2
	farscall CardKeyDoorScript
	iffalse DoNothingScript
	changeblock 16, 8, $0e
	setevent EVENT_SILPH_CO_3_UNLOCKED_DOOR2
	refreshmap
	end

; yellow: SilphCo3F_Script also calls: SilphCo3FGateCallbackScript

GenericTrainerSilphCo3FRocket:
	generictrainer GRUNTM, KIRK, EVENT_BEAT_SILPH_CO_3F_TRAINER_0, .SeenText, .BeatenText

	text "A hint? You can"
	line "open doors with a"
	cont "Card Key!"
	done

.SeenText:
	text "Quit messing with"
	line "us, kid!"
	done

.BeatenText:
	text "I give"
	line "up!"
	done

GenericTrainerSilphCo3FScientist:
	generictrainer SCIENTIST, SCIENTIST_KYLE, EVENT_BEAT_SILPH_CO_3F_TRAINER_1, .SeenText, .BeatenText

	text "Humph..."

	para "Team Rocket said"
	line "that if I helped"
	cont "them, they'd let"
	cont "me study #mon!"
	done

.SeenText:
	text "I support Team"
	line "Rocket more than"
	cont "I support Silph!"
	done

.BeatenText:
	text "You"
	line "really got me!"
	done

SilphCo3FSilphWorkerMWhatShouldIDoText:
	text "I work for Silph."
	line "What should I do?"
	done

SilphCo3FSilphWorkerMYouSavedUsText:
	text "<PLAYER>! You and"
	line "your #mon"
	cont "saved us!"
	done
