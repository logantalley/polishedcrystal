; yellow-import: generated sha1 043248715bdfbd4328ff347042dc55a64695f3ea (edit freely; any edit keeps --apply from overwriting it)
; TODO(yellow): scripted — 5 item(s); see utils/yellow/README.md
CeladonGym_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  4, 17, CELADON_CITY, 7
	warp_event  5, 17, CELADON_CITY, 7

	def_coord_events

	def_bg_events
	bg_event  3, 15, BGEVENT_READ, CeladonGymHiddenGymStatuesScript
	bg_event  6, 15, BGEVENT_READ, CeladonGymHiddenGymStatues_2Script

	def_object_events
	object_event  4,  3, SPRITE_TEACHER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, CeladonGymErikaScript, -1 ; trainer ERIKA, 1
	object_event  2, 11, SPRITE_LASS, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, GenericTrainerCeladonGymCooltrainerF1, -1
	object_event  7, 10, SPRITE_BEAUTY, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, GenericTrainerCeladonGymBeauty1, -1
	object_event  9,  5, SPRITE_LASS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, GenericTrainerCeladonGymCooltrainerF2, -1
	object_event  1,  5, SPRITE_BEAUTY, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, GenericTrainerCeladonGymBeauty2, -1
	object_event  6,  3, SPRITE_LASS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, GenericTrainerCeladonGymCooltrainerF3, -1
	object_event  3,  3, SPRITE_BEAUTY, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, GenericTrainerCeladonGymBeauty3, -1
	object_event  5,  3, SPRITE_LASS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerCeladonGymCooltrainerF4, -1

	object_const_def
	const CELADONGYM_ERIKA
	const CELADONGYM_COOLTRAINER_F1
	const CELADONGYM_BEAUTY1
	const CELADONGYM_COOLTRAINER_F2
	const CELADONGYM_BEAUTY2
	const CELADONGYM_COOLTRAINER_F3
	const CELADONGYM_BEAUTY3
	const CELADONGYM_COOLTRAINER_F4

; yellow: CeladonGym_Script also calls: .LoadNames

CeladonGymErikaScript:
; TODO(yellow): scripted in Yellow (CeladonGymErikaText): checks EVENT_BEAT_ERIKA; checks EVENT_GOT_TM21; call CeladonGymReceiveTM21; call DisableWaitingAfterTextDisplay; text .PostBattleAdviceText; text .PreBattleText; text .ReceivedRainbowBadgeText; call SaveEndBattleTextPoi…
	jumptext CeladonGymErikaPreBattleText

GenericTrainerCeladonGymCooltrainerF1:
	generictrainer LASS, MICHELLE, EVENT_BEAT_CELADON_GYM_TRAINER_0, .SeenText, .BeatenText

	text "Bleaah!"
	line "I hope Erika"
	cont "wipes you out!"
	done

.SeenText:
	text "Hey!"

	para "You are not"
	line "allowed in here!"
	done

.BeatenText:
	text "You're"
	line "too rough!"
	done

GenericTrainerCeladonGymBeauty1:
	generictrainer BEAUTY, JULIA, EVENT_BEAT_CELADON_GYM_TRAINER_1, .SeenText, .BeatenText

	text "Grass-type #mon"
	line "are tough against"
	cont "the water-type!"

	para "They also have an"
	line "edge on rock and"
	cont "ground #mon!"
	done

.SeenText:
	text "I was getting"
	line "bored."
	done

.BeatenText:
	text "My"
	line "makeup!"
	done

GenericTrainerCeladonGymCooltrainerF2:
	generictrainer JR_TRAINER_F, MIA, EVENT_BEAT_CELADON_GYM_TRAINER_2, .SeenText, .BeatenText

	text "Oh, you weren't"
	line "peeping? We get a"
	cont "lot of gawkers!"
	done

.SeenText:
	text "Aren't you the"
	line "peeping Tom?"
	done

.BeatenText:
	text "I'm"
	line "in shock!"
	done

GenericTrainerCeladonGymBeauty2:
	generictrainer BEAUTY, DEE, EVENT_BEAT_CELADON_GYM_TRAINER_3, .SeenText, .BeatenText

	text "We only use grass-"
	line "type #mon at"
	cont "our Gym!"

	para "We also use them"
	line "for making flower"
	cont "arrangements!"
	done

.SeenText:
	text "Look at my grass"
	line "#mon!"

	para "They're so easy"
	line "to raise!"
	done

.BeatenText:
	text "No!"
	done

GenericTrainerCeladonGymCooltrainerF3:
	generictrainer LASS, PIA, EVENT_BEAT_CELADON_GYM_TRAINER_4, .SeenText, .BeatenText

	text "Our Leader, Erika,"
	line "might be quiet,"
	cont "but she's also"
	cont "very skilled!"
	done

.SeenText:
	text "Don't bring any"
	line "bugs or fire"
	cont "#mon in here!"
	done

.BeatenText:
	text "Oh!"
	line "You!"
	done

GenericTrainerCeladonGymBeauty3:
	generictrainer BEAUTY, BEAUTY_EVE, EVENT_BEAT_CELADON_GYM_TRAINER_5, .SeenText, .BeatenText

	text "I have a blind"
	line "date coming up."
	cont "I have to learn"
	cont "to be polite."
	done

.SeenText:
	text "Pleased to meet"
	line "you. My hobby is"
	cont "#mon training."
	done

.BeatenText:
	text "Oh!"
	line "Splendid!"
	done

GenericTrainerCeladonGymCooltrainerF4:
	generictrainer COOLTRAINERF, VAL, EVENT_BEAT_CELADON_GYM_TRAINER_6, .SeenText, .BeatenText

	text "I didn't bring my"
	line "best #mon!"

	para "Wait 'til next"
	line "time!"
	done

.SeenText:
	text "Welcome to"
	line "Celadon Gym!"

	para "You better not"
	line "underestimate"
	cont "girl power!"
	done

.BeatenText:
	text "Oh!"
	line "Beaten!"
	done

CeladonGymHiddenGymStatuesScript:
; TODO(yellow): hidden event GymStatues, SPRITE_FACING_UP
	end

CeladonGymHiddenGymStatues_2Script:
; TODO(yellow): hidden event GymStatues, SPRITE_FACING_UP
	end

CeladonGymErikaPreBattleText:
	text "Hello. Lovely"
	line "weather isn't it?"
	cont "It's so pleasant."

	para "...Oh dear..."
	line "I must have dozed"
	cont "off. Welcome."

	para "My name is Erika."
	line "I am the Leader"
	cont "of Celadon Gym."

	para "I teach the art of"
	line "flower arranging."
	cont "My #mon are of"
	cont "the grass-type."

	para "Oh, I'm sorry, I"
	line "had no idea that"
	cont "you wished to"
	cont "challenge me."

	para "Very well, but I"
	line "shall not lose."
	done

CeladonGymErikaReceivedRainbowBadgeText:
	text "Oh!"
	line "I concede defeat."

	para "You are remarkably"
	line "strong."

	para "I must confer you"
	line "the Rainbowbadge."
	prompt

CeladonGymErikaPostBattleAdviceText:
	text "You are cataloging"
	line "#mon? I must"
	cont "say I'm impressed."

	para "I would never"
	line "collect #mon"
	cont "if they were"
	cont "unattractive."
	done

CeladonGymRainbowBadgeInfoText:
	text "The Rainbowbadge"
	line "will make #mon"
	cont "up to L50 obey."

	para "It also allows"
	line "#mon to use"
	cont "Strength in and"
	cont "out of battle."

	para "Please also take"
	line "this with you."
	done

CeladonGymReceivedTM21Text:
	; TODO(yellow): text_ram wStringBuffer -> wStringBuffer1 (verify)
	text "<PLAYER> received"
	line "@"
	text_ram wStringBuffer1
	text "!@"
	text_end

TM21ExplanationText:
	text ""

	para "TM21 contains"
	line "Mega Drain."

	para "Half the damage"
	line "it inflicts is"
	cont "drained to heal"
	cont "your #mon!"
	done

CeladonGymTM21NoRoomText:
	text "You should make"
	line "room for this."
	done
