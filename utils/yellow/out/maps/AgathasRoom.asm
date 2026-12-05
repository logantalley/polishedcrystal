; yellow-import: generated sha1 c87d9689d172f4dae4de05f96a00477aa2c961aa (edit freely; any edit keeps --apply from overwriting it)
; TODO(yellow): scripted — 2 item(s); see utils/yellow/README.md
AgathasRoom_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  4, 11, BRUNOS_ROOM, 3
	warp_event  5, 11, BRUNOS_ROOM, 4
	warp_event  4,  0, LANCES_ROOM, 1
	warp_event  5,  0, LANCES_ROOM, 1

	def_coord_events

	def_bg_events

	def_object_events
	object_event  5,  2, SPRITE_AGATHA, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 0, GenericTrainerAgathasRoomAgatha, -1

	object_const_def
	const AGATHASROOM_AGATHA

; yellow: AgathasRoom_Script also calls: AgathaShowOrHideExitBlock

GenericTrainerAgathasRoomAgatha:
	generictrainer AGATHA, 1, EVENT_BEAT_AGATHAS_ROOM_TRAINER_0, .SeenText, .BeatenText

	text "You win! I see"
	line "what the old duff"
	cont "sees in you now!"

	para "I have nothing"
	line "else to say! Run"
	cont "along now, child!"
	done

.SeenText:
	text "I am Agatha of"
	line "the Elite Four!"

	para "Oak's taken a lot"
	line "of interest in"
	cont "you, child!"

	para "That old duff was"
	line "once tough and"
	cont "handsome! That"
	cont "was decades ago!"

	para "Now he just wants"
	line "to fiddle with"
	cont "his #Dex! He's"
	cont "wrong! #mon"
	cont "are for fighting!"

	para "<PLAYER>! I'll show"
	line "you how a real"
	cont "trainer fights!"
	done

.BeatenText:
	text "Woo-hoo!"
	line "You're something"
	cont "special, child!"
	done

AgathasRoomAgathaDontRunAwayText:
	text "Someone's voice:"
	line "Don't run away!"
	done
