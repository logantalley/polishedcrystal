; yellow-import: generated sha1 9df5b56fd231a12df60f7ede2eca719d511624e2 (edit freely; any edit keeps --apply from overwriting it)
; TODO(yellow): scripted — 2 item(s); see utils/yellow/README.md
SilphCo10F_MapScriptHeader:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_TILES, SilphCo10FCardKeyDoorsCallback

	def_warp_events
	warp_event  8,  0, SILPH_CO_9F, 1
	warp_event 10,  0, SILPH_CO_11F, 1
	warp_event 12,  0, SILPH_CO_ELEVATOR, 1
	warp_event  9, 11, SILPH_CO_4F, 4
	warp_event 13, 15, SILPH_CO_4F, 6
	warp_event 13,  7, SILPH_CO_4F, 7

	def_coord_events

	def_bg_events
	bg_event 10,  8, BGEVENT_IFNOTSET, SilphCo10FDoor1Script
	bg_event 11,  8, BGEVENT_IFNOTSET, SilphCo10FDoor1Script

	def_object_events
	object_event  1,  9, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerSilphCo10FRocket, EVENT_TOGGLE_SILPH_CO_10F_1
	object_event 10,  2, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, GenericTrainerSilphCo10FScientist, EVENT_TOGGLE_SILPH_CO_10F_2
	object_event  9, 15, SPRITE_TEACHER, SPRITEMOVEDATA_WANDER, 1, 1, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, SilphCo10FSilphWorkerFImScaredText, EVENT_TOGGLE_SILPH_CO_10F_3
	tmhmball_event  2, 12, TM_EARTHQUAKE, EVENT_SILPH_CO_10F_TM_EARTHQUAKE
	itemball_event  4, 14, RARE_CANDY, 1, EVENT_SILPH_CO_10F_RARE_CANDY
	itemball_event  5, 11, CARBOS, 1, EVENT_SILPH_CO_10F_CARBOS

	object_const_def
	const SILPHCO10F_ROCKET
	const SILPHCO10F_SCIENTIST
	const SILPHCO10F_SILPH_WORKER_F
	const SILPHCO10F_TM_EARTHQUAKE
	const SILPHCO10F_RARE_CANDY
	const SILPHCO10F_CARBOS

SilphCo10FCardKeyDoorsCallback:
	checkevent EVENT_SILPH_CO_10_UNLOCKED_DOOR
	iftruefwd .done
	changeblock 10, 8, $54 ; locked door
.done
	endcallback

SilphCo10FDoor1Script:
	dw EVENT_SILPH_CO_10_UNLOCKED_DOOR
	farscall CardKeyDoorScript
	iffalse DoNothingScript
	changeblock 10, 8, $0e
	setevent EVENT_SILPH_CO_10_UNLOCKED_DOOR
	refreshmap
	end

; yellow: SilphCo10F_Script also calls: SilphCo10FGateCallbackScript

GenericTrainerSilphCo10FRocket:
	generictrainer GRUNTM, RUSS, EVENT_BEAT_SILPH_CO_10F_TRAINER_0, .SeenText, .BeatenText

	text "Nice try, but the"
	line "boardroom is up"
	cont "one more floor!"
	done

.SeenText:
	text "Welcome to the"
	line "10F! So good of"
	cont "you to join me!"
	done

.BeatenText:
	text "I'm"
	line "stunned!"
	done

GenericTrainerSilphCo10FScientist:
	generictrainer SCIENTIST, SAUL, EVENT_BEAT_SILPH_CO_10F_TRAINER_1, .SeenText, .BeatenText

	text "Are you satisfied"
	line "with beating me?"
	cont "Then go on home!"
	done

.SeenText:
	text "Enough of your"
	line "silly games!"
	done

.BeatenText:
	text "No"
	line "continues left!"
	done

SilphCo10FSilphWorkerFImScaredText:
	text "Waaaaa!"
	line "I'm scared!"
	done

SilphCo10FSilphWorkerFQuietAboutMyCryingText:
	text "Please keep quiet"
	line "about my crying!"
	done
