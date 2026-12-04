; yellow-import: generated sha1 2c4460f65791a8f206ea8c6b9b1b0184ef78e2b5 (edit freely; any edit keeps --apply from overwriting it)
; TODO(yellow): scripted — 1 item(s); see utils/yellow/README.md
SSAnne1FRooms_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  0,  0, SS_ANNE_1F, 3
	warp_event 10,  0, SS_ANNE_1F, 4
	warp_event 20,  0, SS_ANNE_1F, 5
	warp_event  0, 10, SS_ANNE_1F, 6
	warp_event 10, 10, SS_ANNE_1F, 7
	warp_event 20, 10, SS_ANNE_1F, 8

	def_coord_events

	def_bg_events

	def_object_events
	object_event  2,  3, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, GenericTrainerSSAnne1FRoomsGentleman1, -1
	object_event 11,  4, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerSSAnne1FRoomsGentleman2, -1
	object_event 11, 14, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, GenericTrainerSSAnne1FRoomsYoungster, -1
	object_event 13, 11, SPRITE_LASS, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, GenericTrainerSSAnne1FRoomsCooltrainerF, -1
	object_event 22,  3, SPRITE_LASS, SPRITEMOVEDATA_WALK_UP_DOWN, 1, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, SSAnne1FRoomsGirl1Text, -1
	object_event  0, 14, SPRITE_POKEFAN_M, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, SSAnne1FRoomsMiddleAgedManText, -1
	object_event  2, 11, SPRITE_TWIN, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, SSAnne1FRoomsLittleGirlText, -1
	pokemon_event  3, 11, WIGGLYTUFF, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_RED, SSAnne1FRoomsWigglytuffText, -1
	object_event 10, 13, SPRITE_LASS, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, SSAnne1FRoomsGirl2Text, -1
	tmhmball_event 12, 15, TM_RETURN, EVENT_SS_ANNE_1F_ROOMS_TM_RETURN
	object_event 21, 13, SPRITE_GENTLEMAN, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 1, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, SSAnne1FRoomsGentleman3Text, -1

	object_const_def
	const SSANNE1FROOMS_GENTLEMAN1
	const SSANNE1FROOMS_GENTLEMAN2
	const SSANNE1FROOMS_YOUNGSTER
	const SSANNE1FROOMS_COOLTRAINER_F
	const SSANNE1FROOMS_GIRL1
	const SSANNE1FROOMS_MIDDLE_AGED_MAN
	const SSANNE1FROOMS_LITTLE_GIRL
	const SSANNE1FROOMS_WIGGLYTUFF
	const SSANNE1FROOMS_GIRL2
	const SSANNE1FROOMS_TM_BODY_SLAM
	const SSANNE1FROOMS_GENTLEMAN3

GenericTrainerSSAnne1FRoomsGentleman1:
	generictrainer GENTLEMAN, GENTLEMAN_DEAN, EVENT_BEAT_SS_ANNE_8_TRAINER_0, .SeenText, .BeatenText

	text "You should be"
	line "nice to friends!"
	done

.SeenText:
	text "I travel alone"
	line "on my journeys!"

	para "My #mon are my"
	line "only friends!"
	done

.BeatenText:
	text "My, my"
	line "friends..."
	done

GenericTrainerSSAnne1FRoomsGentleman2:
	generictrainer GENTLEMAN, ELI, EVENT_BEAT_SS_ANNE_8_TRAINER_1, .SeenText, .BeatenText

	text "I wish to be left"
	line "alone! Get out!"
	done

.SeenText:
	text "You pup! How dare"
	line "you barge in!"
	done

.BeatenText:
	text "Humph!"
	line "You rude child!"
	done

GenericTrainerSSAnne1FRoomsYoungster:
	generictrainer YOUNGSTER, COREY, EVENT_BEAT_SS_ANNE_8_TRAINER_2, .SeenText, .BeatenText

	text "Let me be your"
	line "friend, OK?"

	para "Then we can trade"
	line "#mon!"
	done

.SeenText:
	text "I love #mon!"
	line "Do you?"
	done

.BeatenText:
	text "Wow! "
	line "You're great!"
	done

GenericTrainerSSAnne1FRoomsCooltrainerF:
	generictrainer LASS, KATE, EVENT_BEAT_SS_ANNE_8_TRAINER_3, .SeenText, .BeatenText

	text "You hurt my poor"
	line "worldly #mon!"

	para "I demand that you"
	line "heal them at a"
	cont "#mon Center!"
	done

.SeenText:
	text "I collected these"
	line "#mon from all"
	cont "around the world!"
	done

.BeatenText:
	text "Oh no!"
	line "I went around the"
	cont "world for these!"
	done

SSAnne1FRoomsGirl1Text:
	text "Waiter, I would"
	line "like a cherry pie"
	cont "please!"
	done

SSAnne1FRoomsMiddleAgedManText:
	text "A cruise is so"
	line "elegant yet cozy!"
	done

SSAnne1FRoomsLittleGirlText:
	text "I always travel"
	line "with Wigglytuff!"
	done

SSAnne1FRoomsWigglytuffText:
	text "Wigglytuff: Puup"
	line "pupuu!@"
	text_end

SSAnne1FRoomsGirl2Text:
	text "We are cruising"
	line "around the world."
	done

SSAnne1FRoomsGentleman3Text:
	text "Ssh! I'm a Global"
	line "Police agent!"

	para "I'm on the trail"
	line "of Team Rocket!"
	done
