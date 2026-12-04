; yellow-import: generated sha1 7acd8db4748364177b7db8714ae0035ed641fb7c (edit freely; any edit keeps --apply from overwriting it)
; TODO(yellow): scripted — 6 item(s); see utils/yellow/README.md
FuchsiaGym_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  4, 17, FUCHSIA_CITY, 6
	warp_event  5, 17, FUCHSIA_CITY, 6

	def_coord_events

	def_bg_events
	bg_event  3, 15, BGEVENT_READ, FuchsiaGymHiddenGymStatuesScript
	bg_event  6, 15, BGEVENT_READ, FuchsiaGymHiddenGymStatues_2Script

	def_object_events
	object_event  4, 10, SPRITE_SILPH_EMPLOYEE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, FuchsiaGymKogaScript, -1 ; trainer KOGA, 1
	object_event  8, 13, SPRITE_ROCKER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, GenericTrainerFuchsiaGymRocker1, -1
	object_event  7,  8, SPRITE_ROCKER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, GenericTrainerFuchsiaGymRocker2, -1
	object_event  1, 12, SPRITE_ROCKER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, GenericTrainerFuchsiaGymRocker3, -1
	object_event  3,  5, SPRITE_ROCKER, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, GenericTrainerFuchsiaGymRocker4, -1
	object_event  8,  2, SPRITE_ROCKER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, GenericTrainerFuchsiaGymRocker5, -1
	object_event  2,  7, SPRITE_ROCKER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, GenericTrainerFuchsiaGymRocker6, -1
	object_event  7, 15, SPRITE_GYM_GUY, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, FuchsiaGymGymGuideChampInMakingText, -1

	object_const_def
	const FUCHSIAGYM_KOGA
	const FUCHSIAGYM_ROCKER1
	const FUCHSIAGYM_ROCKER2
	const FUCHSIAGYM_ROCKER3
	const FUCHSIAGYM_ROCKER4
	const FUCHSIAGYM_ROCKER5
	const FUCHSIAGYM_ROCKER6
	const FUCHSIAGYM_GYM_GUIDE

; yellow: FuchsiaGym_Script also calls: .LoadNames

FuchsiaGymKogaScript:
; TODO(yellow): scripted in Yellow (FuchsiaGymKogaText): checks EVENT_BEAT_KOGA; checks EVENT_GOT_TM06; call FuchsiaGymReceiveTM06; call DisableWaitingAfterTextDisplay; text .PostBattleAdviceText; text .BeforeBattleText; text .ReceivedSoulBadgeText; call SaveEndBattleTextPoin…
	jumptext FuchsiaGymKogaBeforeBattleText

GenericTrainerFuchsiaGymRocker1:
	generictrainer JUGGLER, JUGGLER_JAY, EVENT_BEAT_FUCHSIA_GYM_TRAINER_0, .SeenText, .BeatenText

	text "So, you mix brawn"
	line "with brains?"
	cont "Good strategy!"
	done

.SeenText:
	text "Strength isn't"
	line "the key for"
	cont "#mon!"

	para "It's strategy!"

	para "I'll show you how"
	line "strategy can beat"
	cont "brute strength!"
	done

.BeatenText:
	text "What?"
	line "Extraordinary!"
	done

GenericTrainerFuchsiaGymRocker2:
	generictrainer JUGGLER, FRED, EVENT_BEAT_FUCHSIA_GYM_TRAINER_1, .SeenText, .BeatenText

	text "I will keep on"
	line "training under"
	cont "Koga, my ninja"
	cont "master!"
	done

.SeenText:
	text "I wanted to become"
	line "a ninja, so I"
	cont "joined this Gym!"
	done

.BeatenText:
	text "I'm done"
	line "for!"
	done

GenericTrainerFuchsiaGymRocker3:
	generictrainer JUGGLER, KEN, EVENT_BEAT_FUCHSIA_GYM_TRAINER_2, .SeenText, .BeatenText

	text "I like poison and"
	line "sleep techniques,"
	cont "as they linger"
	cont "after battle!"
	done

.SeenText:
	text "Let's see you"
	line "beat my special"
	cont "techniques!"
	done

.BeatenText:
	text "You"
	line "had me fooled!"
	done

GenericTrainerFuchsiaGymRocker4:
	generictrainer TAMER, TAMER_GLEN, EVENT_BEAT_FUCHSIA_GYM_TRAINER_3, .SeenText, .BeatenText

	text "You impressed me!"
	line "Here's a hint!"

	para "Look very closely"
	line "for gaps in the"
	cont "invisible walls!"
	done

.SeenText:
	text "Stop right there!"

	para "Our invisible"
	line "walls have you"
	cont "frustrated?"
	done

.BeatenText:
	text "Whoa!"
	line "He's got it!"
	done

GenericTrainerFuchsiaGymRocker5:
	generictrainer TAMER, TAMER_HANK, EVENT_BEAT_FUCHSIA_GYM_TRAINER_4, .SeenText, .BeatenText

	text "I still have much"
	line "to learn!"
	done

.SeenText:
	text "I also study the"
	line "way of the ninja"
	cont "with master Koga!"

	para "Ninja have a long"
	line "history of using"
	cont "animals!"
	done

.BeatenText:
	text "Awoo!"
	done

GenericTrainerFuchsiaGymRocker6:
	generictrainer JUGGLER, GIL, EVENT_BEAT_FUCHSIA_GYM_TRAINER_5, .SeenText, .BeatenText

	text "Where there is"
	line "light, there is"
	cont "shadow!"

	para "Light and shadow!"
	line "Which do you"
	cont "choose?"
	done

.SeenText:
	text "Master Koga comes"
	line "from a long line"
	cont "of ninjas!"

	para "What did you"
	line "descend from?"
	done

.BeatenText:
	text "Dropped"
	line "my balls!"
	done

FuchsiaGymHiddenGymStatuesScript:
; TODO(yellow): hidden event GymStatues, SPRITE_FACING_UP
	end

FuchsiaGymHiddenGymStatues_2Script:
; TODO(yellow): hidden event GymStatues, SPRITE_FACING_UP
	end

FuchsiaGymKogaBeforeBattleText:
	text "Koga: Fwahahaha!"

	para "A mere child like"
	line "you dares to"
	cont "challenge me?"

	para "Very well, I"
	line "shall show you"
	cont "true terror as a"
	cont "ninja master!"

	para "You shall feel"
	line "the despair of"
	cont "poison and sleep"
	cont "techniques!"
	done

FuchsiaGymGymGuideChampInMakingText:
	text "Yo! Champ in"
	line "making!"

	para "Fuchsia Gym is"
	line "riddled with"
	cont "invisible walls!"

	para "Koga might appear"
	line "close, but he's"
	cont "blocked off!"

	para "You have to find"
	line "gaps in the walls"
	cont "to reach him!"
	done

FuchsiaGymKogaReceivedSoulBadgeText:
	text "Humph!"
	line "You have proven"
	cont "your worth!"

	para "Here! Take the"
	line "Soulbadge!"
	prompt

FuchsiaGymKogaPostBattleAdviceText:
	text "When afflicted by"
	line "Toxic, #mon"
	cont "suffer more and"
	cont "more as battle"
	cont "progresses!"

	para "It will surely"
	line "terrorize foes!"
	done

FuchsiaGymKogaSoulBadgeInfoText:
	text "Now that you have"
	line "the Soulbadge,"
	cont "the Defense of"
	cont "your #mon"
	cont "increases!"

	para "It also lets you"
	line "Surf outside of"
	cont "battle!"

	para "Ah! Take this"
	line "too!"
	done

FuchsiaGymKogaReceivedTM06Text:
	; TODO(yellow): text_ram wStringBuffer -> wStringBuffer1 (verify)
	text "<PLAYER> received"
	line "@"
	text_ram wStringBuffer1
	text "!@"
	text_end

FuchsiaGymKogaTM06ExplanationText:
	text ""

	para "TM06 contains"
	line "Toxic!"

	para "It is a secret"
	line "technique over"
	cont "400 years old!"
	done

FuchsiaGymKogaTM06NoRoomText:
	text "Make space for"
	line "this, child!"
	done

FuchsiaGymGymGuideBeatKogaText:
	text "It's amazing how"
	line "ninja can terrify"
	cont "even now!"
	done
