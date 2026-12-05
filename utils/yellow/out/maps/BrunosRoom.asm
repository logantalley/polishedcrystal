; yellow-import: generated sha1 60afe422867e75bd461566c9cb0f7a537aa235cf (edit freely; any edit keeps --apply from overwriting it)
; TODO(yellow): scripted — 3 item(s); see utils/yellow/README.md
BrunosRoom_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  4, 11, LORELEIS_ROOM, 3
	warp_event  5, 11, LORELEIS_ROOM, 4
	warp_event  4,  0, AGATHAS_ROOM, 1
	warp_event  5,  0, AGATHAS_ROOM, 2

	def_coord_events

	def_bg_events

	def_object_events
	object_event  5,  2, SPRITE_BRUNO, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 0, GenericTrainerBrunosRoomBruno, -1

	object_const_def
	const BRUNOSROOM_BRUNO

; yellow: BrunosRoom_Script also calls: BrunoShowOrHideExitBlock

GenericTrainerBrunosRoomBruno:
	generictrainer BRUNO, 1, EVENT_BEAT_BRUNOS_ROOM_TRAINER_0, .SeenText, .BeatenText

	text "My job is done!"
	line "Go face your next"
	cont "challenge!"
	done

.SeenText:
	text "I am Bruno of"
	line "the Elite Four!"

	para "Through rigorous"
	line "training, people"
	cont "and #mon can"
	cont "become stronger!"

	para "I've weight"
	line "trained with"
	cont "my #mon!"

	para "<PLAYER>!"

	para "We will grind you"
	line "down with our"
	cont "superior power!"

	para "Hoo hah!"
	done

.BeatenText:
	text "Why?"
	line "How could I lose?"
	done

BrunosRoomBrunoDontRunAwayText:
	text "Someone's voice:"
	line "Don't run away!"
	done
