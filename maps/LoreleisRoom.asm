; yellow-import: generated sha1 9da33ccfbd4ab348d5041ded85c66ee9b1748237 (edit freely; any edit keeps --apply from overwriting it)
; TODO(yellow): scripted — 2 item(s); see utils/yellow/README.md
LoreleisRoom_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  4, 11, INDIGO_PLATEAU_LOBBY, 3
	warp_event  5, 11, INDIGO_PLATEAU_LOBBY, 3
	warp_event  4,  0, BRUNOS_ROOM, 1
	warp_event  5,  0, BRUNOS_ROOM, 2

	def_coord_events

	def_bg_events

	def_object_events
	object_event  5,  2, SPRITE_LORELEI, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 0, GenericTrainerLoreleisRoomLorelei, -1

	object_const_def
	const LORELEISROOM_LORELEI

; yellow: LoreleisRoom_Script also calls: LoreleiShowOrHideExitBlock

GenericTrainerLoreleisRoomLorelei:
	generictrainer LORELEI, 1, EVENT_BEAT_LORELEIS_ROOM_TRAINER_0, .SeenText, .BeatenText

	text "You're better"
	line "than I thought!"
	cont "Go on ahead!"

	para "You only got a"
	line "taste of #mon"
	cont "League power!"
	done

.SeenText:
	text "Welcome to"
	line "#mon League!"

	para "I am Lorelei of"
	line "the Elite Four!"

	para "No one can best"
	line "me when it comes"
	cont "to icy #mon!"

	para "Freezing moves"
	line "are powerful!"

	para "Your #mon will"
	line "be at my mercy"
	cont "when they are"
	cont "frozen solid!"

	para "Hahaha!"
	line "Are you ready?"
	done

.BeatenText:
	text "How"
	line "dare you!"
	done

LoreleisRoomLoreleiDontRunAwayText:
	text "Someone's voice:"
	line "Don't run away!"
	done
