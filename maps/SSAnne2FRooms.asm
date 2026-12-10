SSAnne2FRooms_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/SSAnne2FRooms.asm"

	def_coord_events

	def_bg_events

	def_object_events
	object_event 10, 2, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, .Gentleman1Trainer, -1 ; TEXT_SSANNE2FROOMS_GENTLEMAN1, OPP_GENTLEMAN, 3
	object_event 13, 4, SPRITE_FISHER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, .FisherTrainer, -1 ; TEXT_SSANNE2FROOMS_FISHER, OPP_FISHER, 1
	object_event 0, 14, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, .Gentleman2Trainer, -1 ; TEXT_SSANNE2FROOMS_GENTLEMAN2, OPP_GENTLEMAN, 5
	object_event 2, 11, SPRITE_ACE_TRAINER_F, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, .CooltrainerFTrainer, -1 ; TEXT_SSANNE2FROOMS_COOLTRAINER_F, OPP_LASS, 12
	object_event 1, 2, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, .Gentleman3Script, -1 ; TEXT_SSANNE2FROOMS_GENTLEMAN3
	itemball_event 12, 1, MAX_ETHER, 1, EVENT_HIDE_SS_ANNE_2F_ROOMS_ITEM_1 ; TEXT_SSANNE2FROOMS_MAX_ETHER
	object_event 21, 2, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Gentleman4Text, -1 ; TEXT_SSANNE2FROOMS_GENTLEMAN4
	object_event 22, 1, SPRITE_GRAMPS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .GrampsText, -1 ; TEXT_SSANNE2FROOMS_GRAMPS
	itemball_event 0, 12, RARE_CANDY, 1, EVENT_HIDE_SS_ANNE_2F_ROOMS_ITEM_2 ; TEXT_SSANNE2FROOMS_RARE_CANDY
	object_event 12, 12, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Gentleman5Text, -1 ; TEXT_SSANNE2FROOMS_GENTLEMAN5
	object_event 11, 14, SPRITE_CHILD, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .LittleBoyText, -1 ; TEXT_SSANNE2FROOMS_LITTLE_BOY
	object_event 22, 12, SPRITE_LASS, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .BrunetteGirlText, -1 ; TEXT_SSANNE2FROOMS_BRUNETTE_GIRL
	object_event 20, 12, SPRITE_BEAUTY, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .BeautyText, -1 ; TEXT_SSANNE2FROOMS_BEAUTY

.Gentleman1SeenText:
	text "Competing against"
	line "the young keeps"
	cont "me youthful."
	done

.Gentleman1BeatenText:
	text "Good"
	line "fight! Ah, I feel"
	cont "young again!"
	done

.Gentleman1Trainer:
	generictrainer GENTLEMAN, 3, EVENT_BEAT_SS_ANNE_9_TRAINER_0, .Gentleman1SeenText, .Gentleman1BeatenText
	text "15 years ago, I"
	line "would have won!"
	done

.FisherSeenText:
	text "Check out what I"
	line "fished up!"
	done

.FisherBeatenText:
	text "I'm"
	line "all out!"
	done

.FisherTrainer:
	generictrainer FISHER, 1, EVENT_BEAT_SS_ANNE_9_TRAINER_1, .FisherSeenText, .FisherBeatenText
	text "Party?"
	para "The cruise ship's"
	line "party should be"
	cont "over by now."
	done

.Gentleman2SeenText:
	text "Which do you like,"
	line "a strong or a"
	cont "rare POKéMON?"
	done

.Gentleman2BeatenText:
	text "I must"
	line "salute you!"
	done

.Gentleman2Trainer:
	generictrainer GENTLEMAN, 5, EVENT_BEAT_SS_ANNE_9_TRAINER_2, .Gentleman2SeenText, .Gentleman2BeatenText
	text "I prefer strong"
	line "and rare POKéMON."
	done

.CooltrainerFSeenText:
	text "I never saw you"
	line "at the party."
	done

.CooltrainerFBeatenText:
	text "Take"
	line "it easy!"
	done

.CooltrainerFTrainer:
	generictrainer LASS, 12, EVENT_BEAT_SS_ANNE_9_TRAINER_3, .CooltrainerFSeenText, .CooltrainerFBeatenText
	text "Oh, I adore your"
	line "strong POKéMON!"
	done

.Gentleman3Script:
	faceplayer
	dex_sign SNORLAX, .Gentleman3Text

.Gentleman3Text:
	text "In all my travels,"
	line "I've never seen"
	cont "any POKéMON sleep"
	cont "like this one!"

	para "It was something"
	line "like this!"
	done

.Gentleman4Text:
	text "Ah yes, I have"
	line "seen some POKéMON"
	cont "ferry people"
	cont "across the water!"
	done

.GrampsText:
	text "POKéMON can CUT"
	line "down small bushes."
	done

.Gentleman5Text:
	text "Have you gone to"
	line "the SAFARI ZONE"
	cont "in FUCHSIA CITY?"
	para "It had many rare"
	line "kinds of POKéMON!!"
	done

.LittleBoyText:
	text "Me and my Daddy"
	line "think the SAFARI"
	cont "ZONE is awesome!"
	done

.BrunetteGirlText:
	text "The CAPTAIN looked"
	line "really sick and"
	cont "pale!"
	done

.BeautyText:
	text "I hear many people"
	line "get seasick!"
	done
