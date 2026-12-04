; yellow-import: generated sha1 ca68ae8c6cfe469c6159daaceee14cc3f2a83c67 (edit freely; any edit keeps --apply from overwriting it)
; TODO(yellow): scripted — 2 item(s); see utils/yellow/README.md
SilphCo4F_MapScriptHeader:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_TILES, SilphCo4FCardKeyDoorsCallback

	def_warp_events
	warp_event 24,  0, SILPH_CO_3F, 2
	warp_event 26,  0, SILPH_CO_5F, 2
	warp_event 20,  0, SILPH_CO_ELEVATOR, 1
	warp_event 11,  7, SILPH_CO_10F, 4
	warp_event 17,  3, SILPH_CO_6F, 4
	warp_event  3, 15, SILPH_CO_10F, 5
	warp_event 17, 11, SILPH_CO_10F, 6

	def_coord_events

	def_bg_events
	bg_event  4, 12, BGEVENT_IFNOTSET, SilphCo4FDoor1Script
	bg_event  5, 12, BGEVENT_IFNOTSET, SilphCo4FDoor1Script
	bg_event 12,  8, BGEVENT_IFNOTSET, SilphCo4FDoor2Script
	bg_event 13,  8, BGEVENT_IFNOTSET, SilphCo4FDoor2Script

	def_object_events
	object_event  6,  2, SPRITE_SILPH_EMPLOYEE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, SilphCo4FSilphWorkerMImHidingText, -1
	object_event  9, 14, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, GenericTrainerSilphCo4FRocket1, EVENT_TOGGLE_SILPH_CO_4F_1
	object_event 14,  6, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerSilphCo4FScientist, EVENT_TOGGLE_SILPH_CO_4F_2
	object_event 26, 10, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, GenericTrainerSilphCo4FRocket2, EVENT_TOGGLE_SILPH_CO_4F_3
	itemball_event  3,  9, FULL_HEAL, 1, EVENT_SILPH_CO_4F_FULL_HEAL
	itemball_event  4,  7, MAX_REVIVE, 1, EVENT_SILPH_CO_4F_MAX_REVIVE
	itemball_event  5,  8, ESCAPE_ROPE, 1, EVENT_SILPH_CO_4F_ESCAPE_ROPE

	object_const_def
	const SILPHCO4F_SILPH_WORKER_M
	const SILPHCO4F_ROCKET1
	const SILPHCO4F_SCIENTIST
	const SILPHCO4F_ROCKET2
	const SILPHCO4F_FULL_HEAL
	const SILPHCO4F_MAX_REVIVE
	const SILPHCO4F_ESCAPE_ROPE

SilphCo4FCardKeyDoorsCallback:
	checkevent EVENT_SILPH_CO_4_UNLOCKED_DOOR1
	iftruefwd .door2
	changeblock 4, 12, $54 ; locked door
.door2
	checkevent EVENT_SILPH_CO_4_UNLOCKED_DOOR2
	iftruefwd .done
	changeblock 12, 8, $54 ; locked door
.done
	endcallback

SilphCo4FDoor1Script:
	dw EVENT_SILPH_CO_4_UNLOCKED_DOOR1
	farscall CardKeyDoorScript
	iffalse DoNothingScript
	changeblock 4, 12, $0e
	setevent EVENT_SILPH_CO_4_UNLOCKED_DOOR1
	refreshmap
	end

SilphCo4FDoor2Script:
	dw EVENT_SILPH_CO_4_UNLOCKED_DOOR2
	farscall CardKeyDoorScript
	iffalse DoNothingScript
	changeblock 12, 8, $0e
	setevent EVENT_SILPH_CO_4_UNLOCKED_DOOR2
	refreshmap
	end

; yellow: SilphCo4F_Script also calls: SilphCo4FGateCallbackScript

GenericTrainerSilphCo4FRocket1:
	generictrainer GRUNTM, LANE, EVENT_BEAT_SILPH_CO_4F_TRAINER_0, .SeenText, .BeatenText

	text "Fwahahaha!"
	line "My Boss has been"
	cont "after this place!"
	done

.SeenText:
	text "Team Rocket has"
	line "taken command of"
	cont "Silph Co.!"
	done

.BeatenText:
	text "Arrgh!"
	done

GenericTrainerSilphCo4FScientist:
	generictrainer SCIENTIST, SCIENTIST_LLOYD, EVENT_BEAT_SILPH_CO_4F_TRAINER_1, .SeenText, .BeatenText

	text "The doors are"
	line "electronically"
	cont "locked! A Card"
	cont "Key opens them!"
	done

.SeenText:
	text "My #mon are my"
	line "loyal soldiers!"
	done

.BeatenText:
	text "Darn!"
	line "You weak #mon!"
	done

GenericTrainerSilphCo4FRocket2:
	generictrainer GRUNTM, GRUNTM_LOU, EVENT_BEAT_SILPH_CO_4F_TRAINER_2, .SeenText, .BeatenText

	text "I better tell the"
	line "Boss on 11F!"
	done

.SeenText:
	text "Intruder spotted!"
	done

.BeatenText:
	text "Who"
	line "are you?"
	done

SilphCo4FSilphWorkerMImHidingText:
	text "Sssh! Can't you"
	line "see I'm hiding?"
	done

SilphCo4FSilphWorkerMTeamRocketIsGoneText:
	text "Huh? Team Rocket"
	line "is gone?"
	done
