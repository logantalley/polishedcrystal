SaffronGym_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  8, 17, SAFFRON_CITY, 3
	warp_event  9, 17, SAFFRON_CITY, 3
	warp_event  1,  3, SAFFRON_GYM, 23
	warp_event  5,  3, SAFFRON_GYM, 16
	warp_event  1,  5, SAFFRON_GYM, 19
	warp_event  5,  5, SAFFRON_GYM, 9
	warp_event  1,  9, SAFFRON_GYM, 28
	warp_event  5,  9, SAFFRON_GYM, 17
	warp_event  1, 11, SAFFRON_GYM, 6
	warp_event  5, 11, SAFFRON_GYM, 14
	warp_event  1, 15, SAFFRON_GYM, 24
	warp_event  5, 15, SAFFRON_GYM, 31
	warp_event  1, 17, SAFFRON_GYM, 18
	warp_event  5, 17, SAFFRON_GYM, 10
	warp_event  9,  3, SAFFRON_GYM, 27
	warp_event 11,  3, SAFFRON_GYM, 4
	warp_event  9,  5, SAFFRON_GYM, 8
	warp_event 11,  5, SAFFRON_GYM, 13
	warp_event 11, 11, SAFFRON_GYM, 5
	warp_event 11, 15, SAFFRON_GYM, 32
	warp_event 15,  3, SAFFRON_GYM, 25
	warp_event 19,  3, SAFFRON_GYM, 29
	warp_event 15,  5, SAFFRON_GYM, 3
	warp_event 19,  5, SAFFRON_GYM, 11
	warp_event 15,  9, SAFFRON_GYM, 21
	warp_event 19,  9, SAFFRON_GYM, 30
	warp_event 15, 11, SAFFRON_GYM, 15
	warp_event 19, 11, SAFFRON_GYM, 7
	warp_event 15, 15, SAFFRON_GYM, 22
	warp_event 19, 15, SAFFRON_GYM, 26
	warp_event 15, 17, SAFFRON_GYM, 12
	warp_event 19, 17, SAFFRON_GYM, 20

	def_coord_events

	def_bg_events
	bg_event  9, 15, BGEVENT_UP, SaffronGymStatueScript

	def_object_events
	object_event  9,  8, SPRITE_LASS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, SaffronGymSabrinaScript, -1 ; trainer SABRINA, 1
	object_event 10,  1, SPRITE_HEX_MANIAC, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerSaffronGymChanneler1, -1
	object_event 17,  1, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerSaffronGymYoungster1, -1
	object_event  3,  7, SPRITE_HEX_MANIAC, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerSaffronGymChanneler2, -1
	object_event 17,  7, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerSaffronGymYoungster2, -1
	object_event  3, 13, SPRITE_HEX_MANIAC, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerSaffronGymChanneler3, -1
	object_event 17, 13, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerSaffronGymYoungster3, -1
	object_event  3,  1, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerSaffronGymYoungster4, -1
	object_event 10, 15, SPRITE_GYM_GUY, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, SaffronGymGymGuideScript, -1

	object_const_def
	const SAFFRONGYM_SABRINA
	const SAFFRONGYM_CHANNELER1
	const SAFFRONGYM_YOUNGSTER1
	const SAFFRONGYM_CHANNELER2
	const SAFFRONGYM_YOUNGSTER2
	const SAFFRONGYM_CHANNELER3
	const SAFFRONGYM_YOUNGSTER3
	const SAFFRONGYM_YOUNGSTER4
	const SAFFRONGYM_GYM_GUIDE

SaffronGymSabrinaScript:
	checkevent EVENT_BEAT_SABRINA
	iftrue_jumptextfaceplayer SaffronGymSabrinaPostBattleAdviceText
	showtextfaceplayer SaffronGymSabrinaText
	winlosstext SaffronGymSabrinaReceivedMarshBadgeText, 0
	loadtrainer SABRINA, 1
	startbattle
	reloadmapafterbattle
	setevent EVENT_BEAT_SABRINA
	setevent EVENT_BEAT_SAFFRON_GYM_TRAINER_0
	setevent EVENT_BEAT_SAFFRON_GYM_TRAINER_1
	setevent EVENT_BEAT_SAFFRON_GYM_TRAINER_2
	setevent EVENT_BEAT_SAFFRON_GYM_TRAINER_3
	setevent EVENT_BEAT_SAFFRON_GYM_TRAINER_4
	setevent EVENT_BEAT_SAFFRON_GYM_TRAINER_5
	setevent EVENT_BEAT_SAFFRON_GYM_TRAINER_6
	opentext
	givebadge MARSHBADGE
	writetext SaffronGymSabrinaMarshBadgeInfoText
	promptbutton
	verbosegivetmhm TM_DAZZLINGLEAM
	setevent EVENT_GOT_TM46
	jumpopenedtext SaffronGymSabrinaTMExplanationText

SaffronGymGymGuideScript:
	checkevent EVENT_BEAT_SABRINA
	iftrue_jumptextfaceplayer SaffronGymGuideBeatSabrinaText
	jumptextfaceplayer SaffronGymGuideChampInMakingText

SaffronGymStatueScript:
	gettrainername SABRINA, 1, STRING_BUFFER_4
	checkevent EVENT_BEAT_SABRINA
	iftruefwd .Beaten
	jumpstd gymstatue1
.Beaten:
	jumpstd gymstatue2

GenericTrainerSaffronGymChanneler1:
	generictrainer CHANNELER, JUNE, EVENT_BEAT_SAFFRON_GYM_TRAINER_0, .SeenText, .BeatenText

	text "In a battle of"
	line "equals, the one"
	cont "with the stronger"
	cont "will wins!"

	para "If you wish"
	line "to beat Sabrina,"
	cont "focus on winning!"
	done

.SeenText:
	text "Sabrina is younger"
	line "than I, but I"
	cont "respect her!"
	done

.BeatenText:
	text "Not"
	line "good enough!"
	done

GenericTrainerSaffronGymYoungster1:
	generictrainer PSYCHIC_T, LEON, EVENT_BEAT_SAFFRON_GYM_TRAINER_1, .SeenText, .BeatenText

	text "Psychic #mon"
	line "fear only bugs!"
	done

.SeenText:
	text "Does our unseen"
	line "power scare you?"
	done

.BeatenText:
	text "I never"
	line "foresaw this!"
	done

GenericTrainerSaffronGymChanneler2:
	generictrainer CHANNELER, CHANNELER_KARA, EVENT_BEAT_SAFFRON_GYM_TRAINER_2, .SeenText, .BeatenText

	text "I must teach"
	line "better techniques"
	cont "to my #mon!"
	done

.SeenText:
	text "#mon take on"
	line "the appearance of"
	cont "their trainers."

	para "Your #mon must"
	line "be tough, then!"
	done

.BeatenText:
	text "I knew"
	line "it!"
	done

GenericTrainerSaffronGymYoungster2:
	generictrainer PSYCHIC_T, JARED, EVENT_BEAT_SAFFRON_GYM_TRAINER_3, .SeenText, .BeatenText

	text "Sabrina just wiped"
	line "out the Karate"
	cont "Master next door!"
	done

.SeenText:
	text "You know that"
	line "power alone isn't"
	cont "enough!"
	done

.BeatenText:
	text "I don't"
	line "believe this!"
	done

GenericTrainerSaffronGymChanneler3:
	generictrainer CHANNELER, LARA, EVENT_BEAT_SAFFRON_GYM_TRAINER_4, .SeenText, .BeatenText

	text "I knew that this"
	line "was going to take"
	cont "place."
	done

.SeenText:
	text "You and I, our"
	line "#mon shall"
	cont "fight!"
	done

.BeatenText:
	text "I lost"
	line "after all!"
	done

GenericTrainerSaffronGymYoungster3:
	generictrainer PSYCHIC_T, FRANKLIN, EVENT_BEAT_SAFFRON_GYM_TRAINER_5, .SeenText, .BeatenText

	text "There used to be"
	line "2 #mon GYMs in"
	cont "Saffron."

	para "The Fighting Dojo"
	line "next door lost"
	cont "its Gym status"
	cont "when we went and"
	cont "creamed them!"
	done

.SeenText:
	text "Sabrina is young,"
	line "but she's also"
	cont "our Leader!"

	para "You won't reach"
	line "her easily!"
	done

.BeatenText:
	text "I lost"
	line "my concentration!"
	done

GenericTrainerSaffronGymYoungster4:
	generictrainer PSYCHIC_T, PSYCHIC_T_DAN, EVENT_BEAT_SAFFRON_GYM_TRAINER_6, .SeenText, .BeatenText

	text "That's right! I"
	line "used telepathy to"
	cont "read your mind!"
	done

.SeenText:
	text "Saffron #mon"
	line "Gym is famous for"
	cont "its psychics!"

	para "You want to see"
	line "Sabrina!"
	cont "I can tell!"
	done

.BeatenText:
	text "Arrrgh!"
	done

SaffronGymSabrinaText:
	text "I had a vision of"
	line "your arrival!"

	para "I have had psychic"
	line "powers since I"
	cont "was a child."

	para "I first learned"
	line "to bend spoons"
	cont "with my mind."

	para "I dislike fight-"
	line "ing, but if you"
	cont "wish, I will show"
	cont "you my powers!"
	done

SaffronGymGuideChampInMakingText:
	text "Yo! Champ in"
	line "making!"

	para "Sabrina's #mon"
	line "use psychic power"
	cont "instead of force!"

	para "Fighting #mon"
	line "are weak against"
	cont "psychic #mon!"

	para "They get creamed"
	line "before they can"
	cont "even aim a punch!"
	done

SaffronGymSabrinaReceivedMarshBadgeText:
	text "I'm"
	line "shocked!"
	cont "But, a loss is a"
	cont "loss."

	para "I admit I didn't"
	line "work hard enough"
	cont "to win!"

	para "You earned the"
	line "Marshbadge!@"
	text_end

SaffronGymSabrinaPostBattleAdviceText:
	text "Everyone has"
	line "psychic power!"
	cont "People just don't"
	cont "realize it!"
	done

SaffronGymSabrinaMarshBadgeInfoText:
	text "The Marshbadge"
	line "makes #mon up"
	cont "to L70 obey you!"

	para "Stronger #mon"
	line "will become wild,"
	cont "ignoring your"
	cont "orders in battle!"

	para "Just don't raise"
	line "your #mon too"
	cont "much!"

	para "Wait, please take"
	line "this TM with you!"
	done

SaffronGymSabrinaTMExplanationText:
	; Yellow: TM46 Psywave
	text "That TM is"
	line "Dazzling Gleam!"

	para "It uses a power-"
	line "ful flash of light"
	cont "to inflict damage!"
	done

SaffronGymGuideBeatSabrinaText:
	text "Psychic power,"
	line "huh?"

	para "If I had that,"
	line "I'd make a bundle"
	cont "at the slots!"
	done
