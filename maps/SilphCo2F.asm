; yellow-import: generated sha1 9b859ee84523b2408080ae0d59328e651c16a049 (edit freely; any edit keeps --apply from overwriting it)
; TODO(yellow): scripted — 2 item(s); see utils/yellow/README.md
SilphCo2F_MapScriptHeader:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_TILES, SilphCo2FCardKeyDoorsCallback

	def_warp_events
	warp_event 24,  0, SILPH_CO_1F, 3
	warp_event 26,  0, SILPH_CO_3F, 1
	warp_event 20,  0, SILPH_CO_ELEVATOR, 1
	warp_event  3,  3, SILPH_CO_3F, 7
	warp_event 13,  3, SILPH_CO_8F, 5
	warp_event 27, 15, SILPH_CO_8F, 6
	warp_event  9, 15, SILPH_CO_6F, 5

	def_coord_events

	def_bg_events
	bg_event  4,  4, BGEVENT_IFNOTSET, SilphCo2FDoor1Script
	bg_event  5,  4, BGEVENT_IFNOTSET, SilphCo2FDoor1Script
	bg_event  4, 10, BGEVENT_IFNOTSET, SilphCo2FDoor2Script
	bg_event  5, 10, BGEVENT_IFNOTSET, SilphCo2FDoor2Script

	def_object_events
	object_event 10,  1, SPRITE_TEACHER, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, SilphCo2FSilphWorkerFPleaseTakeThisText, EVENT_TOGGLE_SILPH_CO_2F_1
	object_event  5, 12, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerSilphCo2FScientist1, EVENT_TOGGLE_SILPH_CO_2F_2
	object_event 24, 13, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, GenericTrainerSilphCo2FScientist2, EVENT_TOGGLE_SILPH_CO_2F_3
	object_event 16, 11, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerSilphCo2FRocket1, EVENT_TOGGLE_SILPH_CO_2F_4
	object_event 24,  7, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerSilphCo2FRocket2, EVENT_TOGGLE_SILPH_CO_2F_5

	object_const_def
	const SILPHCO2F_SILPH_WORKER_F
	const SILPHCO2F_SCIENTIST1
	const SILPHCO2F_SCIENTIST2
	const SILPHCO2F_ROCKET1
	const SILPHCO2F_ROCKET2

SilphCo2FCardKeyDoorsCallback:
	checkevent EVENT_SILPH_CO_2_UNLOCKED_DOOR1
	iftruefwd .door2
	changeblock 4, 4, $54 ; locked door
.door2
	checkevent EVENT_SILPH_CO_2_UNLOCKED_DOOR2
	iftruefwd .done
	changeblock 4, 10, $54 ; locked door
.done
	endcallback

SilphCo2FDoor1Script:
	dw EVENT_SILPH_CO_2_UNLOCKED_DOOR1
	farscall CardKeyDoorScript
	iffalse DoNothingScript
	changeblock 4, 4, $0e
	setevent EVENT_SILPH_CO_2_UNLOCKED_DOOR1
	refreshmap
	end

SilphCo2FDoor2Script:
	dw EVENT_SILPH_CO_2_UNLOCKED_DOOR2
	farscall CardKeyDoorScript
	iffalse DoNothingScript
	changeblock 4, 10, $0e
	setevent EVENT_SILPH_CO_2_UNLOCKED_DOOR2
	refreshmap
	end

; yellow: SilphCo2F_Script also calls: SilphCo2FGateCallbackScript

GenericTrainerSilphCo2FScientist1:
	generictrainer SCIENTIST, SCIENTIST_IKE, EVENT_BEAT_SILPH_CO_2F_TRAINER_0, .SeenText, .BeatenText

	text "I work for both"
	line "Silph and Team"
	cont "Rocket!"
	done

.SeenText:
	text "Help! I'm a Silph"
	line "employee."
	done

.BeatenText:
	text "How"
	line "did you know I"
	cont "was a Rocket?"
	done

GenericTrainerSilphCo2FScientist2:
	generictrainer SCIENTIST, SCIENTIST_JUDE, EVENT_BEAT_SILPH_CO_2F_TRAINER_1, .SeenText, .BeatenText

	text "Can you solve the"
	line "maze in here?"
	done

.SeenText:
	text "It's off limits"
	line "here! Go home!"
	done

.BeatenText:
	text "You're"
	line "good."
	done

GenericTrainerSilphCo2FRocket1:
	generictrainer GRUNTM, JACK, EVENT_BEAT_SILPH_CO_2F_TRAINER_2, .SeenText, .BeatenText

	text "Diamond-shaped"
	line "tiles are"
	cont "teleport blocks!"

	para "They're hi-tech"
	line "transporters!"
	done

.SeenText:
	text "No kids are"
	line "allowed in here!"
	done

.BeatenText:
	text "Tough!"
	done

GenericTrainerSilphCo2FRocket2:
	generictrainer GRUNTM, JEFF, EVENT_BEAT_SILPH_CO_2F_TRAINER_3, .SeenText, .BeatenText

	text "Silph Co. will"
	line "be merged with"
	cont "Team Rocket!"
	done

.SeenText:
	text "Hey kid! What are"
	line "you doing here?"
	done

.BeatenText:
	text "I goofed!"
	done

SilphCo2FSilphWorkerFPleaseTakeThisText:
	text "Eeek!"
	line "No! Stop! Help!"

	para "Oh, you're not"
	line "with Team Rocket."
	cont "I thought..."
	cont "I'm sorry. Here,"
	cont "please take this!"
	prompt

SilphCo2FSilphWorkerFReceivedTM36Text:
	; TODO(yellow): text_ram wStringBuffer -> wStringBuffer1 (verify)
	text "<PLAYER> got"
	line "@"
	text_ram wStringBuffer1
	text "!@"
	text_end

SilphCo2FSilphWorkerFTM36ExplanationText:
	text "TM36 is"
	line "Selfdestruct!"

	para "It's powerful, but"
	line "the #mon that"
	cont "uses it faints!"
	cont "Be careful."
	done

SilphCo2FSilphWorkerFTM36NoRoomText:
	text "You don't have any"
	line "room for this."
	done
