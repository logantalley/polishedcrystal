; yellow-import: generated sha1 0fdb7daa77225189fc0321b031eb2f0a534670a0 (edit freely; any edit keeps --apply from overwriting it)
; TODO(yellow): scripted — 1 item(s); see utils/yellow/README.md
SSAnne2FRooms_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  2,  5, SS_ANNE_2F, 1
	warp_event  3,  5, SS_ANNE_2F, 1
	warp_event 12,  5, SS_ANNE_2F, 2
	warp_event 13,  5, SS_ANNE_2F, 2
	warp_event 22,  5, SS_ANNE_2F, 3
	warp_event 23,  5, SS_ANNE_2F, 3
	warp_event  2, 15, SS_ANNE_2F, 4
	warp_event  3, 15, SS_ANNE_2F, 4
	warp_event 12, 15, SS_ANNE_2F, 5
	warp_event 13, 15, SS_ANNE_2F, 5
	warp_event 22, 15, SS_ANNE_2F, 6
	warp_event 23, 15, SS_ANNE_2F, 6

	def_coord_events

	def_bg_events

	def_object_events
	object_event 10,  2, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, GenericTrainerSSAnne2FRoomsGentleman1, -1
	object_event 13,  4, SPRITE_FISHER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerSSAnne2FRoomsFisher, -1
	object_event  0, 14, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerSSAnne2FRoomsGentleman2, -1
	object_event  2, 11, SPRITE_LASS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, GenericTrainerSSAnne2FRoomsCooltrainerF, -1
	object_event  1,  2, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, SSAnne2FRoomsGentleman3Text, -1
	itemball_event 12,  1, MAX_ETHER, 1, EVENT_SS_ANNE_2F_ROOMS_MAX_ETHER
	object_event 21,  2, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, SSAnne2FRoomsGentleman4Text, -1
	object_event 22,  1, SPRITE_GRAMPS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, SSAnne2FRoomsGrampsText, -1
	itemball_event  0, 12, RARE_CANDY, 1, EVENT_SS_ANNE_2F_ROOMS_RARE_CANDY
	object_event 12, 12, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, SSAnne2FRoomsGentleman5Text, -1
	object_event 11, 14, SPRITE_CHILD, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, SSAnne2FRoomsLittleBoyText, -1
	object_event 22, 12, SPRITE_PICNICKER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, SSAnne2FRoomsBrunetteGirlText, -1
	object_event 20, 12, SPRITE_BEAUTY, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, SSAnne2FRoomsBeautyText, -1

	object_const_def
	const SSANNE2FROOMS_GENTLEMAN1
	const SSANNE2FROOMS_FISHER
	const SSANNE2FROOMS_GENTLEMAN2
	const SSANNE2FROOMS_COOLTRAINER_F
	const SSANNE2FROOMS_GENTLEMAN3
	const SSANNE2FROOMS_MAX_ETHER
	const SSANNE2FROOMS_GENTLEMAN4
	const SSANNE2FROOMS_GRAMPS
	const SSANNE2FROOMS_RARE_CANDY
	const SSANNE2FROOMS_GENTLEMAN5
	const SSANNE2FROOMS_LITTLE_BOY
	const SSANNE2FROOMS_BRUNETTE_GIRL
	const SSANNE2FROOMS_BEAUTY

; yellow: SSAnne2FRooms_Script also calls: DisableAutoTextBoxDrawing

GenericTrainerSSAnne2FRoomsGentleman1:
	generictrainer GENTLEMAN, GREGORY, EVENT_BEAT_SS_ANNE_9_TRAINER_0, .SeenText, .BeatenText

	text "15 years ago, I"
	line "would have won!"
	done

.SeenText:
	text "Competing against"
	line "the young keeps"
	cont "me youthful."
	done

.BeatenText:
	text "Good"
	line "fight! Ah, I feel"
	cont "young again!"
	done

GenericTrainerSSAnne2FRoomsFisher:
	generictrainer FISHER, YURI, EVENT_BEAT_SS_ANNE_9_TRAINER_1, .SeenText, .BeatenText

	text "Party?"

	para "The cruise ship's"
	line "party should be"
	cont "over by now."
	done

.SeenText:
	text "Check out what I"
	line "fished up!"
	done

.BeatenText:
	text "I'm"
	line "all out!"
	done

GenericTrainerSSAnne2FRoomsGentleman2:
	generictrainer GENTLEMAN, GUS, EVENT_BEAT_SS_ANNE_9_TRAINER_2, .SeenText, .BeatenText

	text "I prefer strong"
	line "and rare #mon."
	done

.SeenText:
	text "Which do you like,"
	line "a strong or a"
	cont "rare #mon?"
	done

.BeatenText:
	text "I must"
	line "salute you!"
	done

GenericTrainerSSAnne2FRoomsCooltrainerF:
	generictrainer LASS, LASS_LILY, EVENT_BEAT_SS_ANNE_9_TRAINER_3, .SeenText, .BeatenText

	text "Oh, I adore your"
	line "strong #mon!"
	done

.SeenText:
	text "I never saw you"
	line "at the party."
	done

.BeatenText:
	text "Take"
	line "it easy!"
	done

SSAnne2FRoomsGentleman3Text:
	text "In all my travels,"
	line "I've never seen"
	cont "any #mon sleep"
	cont "like this one!"

	para "It was something"
	line "like this!"
	prompt

SSAnne2FRoomsGentleman4Text:
	text "Ah yes, I have"
	line "seen some #mon"
	cont "ferry people"
	cont "across the water!"
	done

SSAnne2FRoomsGrampsText:
	text "#mon can Cut"
	line "down small bushes."
	done

SSAnne2FRoomsGentleman5Text:
	text "Have you gone to"
	line "the Safari Zone"
	cont "in Fuchsia City?"

	para "It had many rare"
	line "kinds of #mon!!"
	done

SSAnne2FRoomsLittleBoyText:
	text "Me and my Daddy"
	line "think the Safari"
	cont "Zone is awesome!"
	done

SSAnne2FRoomsBrunetteGirlText:
	text "The Captain looked"
	line "really sick and"
	cont "pale!"
	done

SSAnne2FRoomsBeautyText:
	text "I hear many people"
	line "get seasick!"
	done
