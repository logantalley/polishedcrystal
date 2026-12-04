; yellow-import: generated sha1 b2ae19fe2af15886e968980239b7b5ba064f8b43 (edit freely; any edit keeps --apply from overwriting it)
; TODO(yellow): scripted — 2 item(s); see utils/yellow/README.md
LancesRoom_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event 24, 16, AGATHAS_ROOM, 3
	warp_event  5,  0, CHAMPIONS_ROOM, 1
	warp_event  6,  0, CHAMPIONS_ROOM, 1

	def_coord_events

	def_bg_events

	def_object_events
	object_event  6,  1, SPRITE_LANCE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 0, GenericTrainerLancesRoomLance, -1

	object_const_def
	const LANCESROOM_LANCE

; yellow: LancesRoom_Script also calls: LanceShowOrHideEntranceBlocks

GenericTrainerLancesRoomLance:
	generictrainer CHAMPION, 1, EVENT_BEAT_LANCES_ROOM_TRAINER_0, .SeenText, .BeatenText

	; TODO(yellow): LancesRoomLanceAfterBattleText is not plain text (text_asm)
	text "…"
	done

.SeenText:
	text "Ah! I heard about"
	line "you, <PLAYER>!"

	para "I lead the Elite"
	line "Four! You can"
	cont "call me Lance the"
	cont "dragon trainer!"

	para "You know that"
	line "dragons are"
	cont "mythical #mon!"

	para "They're hard to"
	line "catch and raise,"
	cont "but their powers"
	cont "are superior!"

	para "They're virtually"
	line "indestructible!"

	para "Well, are you"
	line "ready to lose?"

	para "Your League"
	line "challenge ends"
	cont "with me, <PLAYER>!"
	done

.BeatenText:
	text "That's it!"

	para "I hate to admit"
	line "it, but you are a"
	cont "#mon master!"
	done

LancesRoomLanceAfterBattleText:
	text "I still can't"
	line "believe my"
	cont "dragons lost to"
	cont "you, <PLAYER>!"

	para "You are now the"
	line "#mon League"
	cont "champion!"

	para "...Or, you would"
	line "have been, but"
	cont "you have one more"
	cont "challenge ahead."

	para "You have to face"
	line "another trainer!"
	cont "His name is..."

	para "<RIVAL>!"
	line "He beat the Elite"
	cont "Four before you!"

	para "He is the real"
	line "#mon League"
	cont "champion!@"
	text_end
