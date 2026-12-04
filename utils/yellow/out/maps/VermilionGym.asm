; yellow-import: generated sha1 0013689b2848286b71fb22a5867888cb98951f4c (edit freely; any edit keeps --apply from overwriting it)
; TODO(yellow): scripted — 20 item(s); see utils/yellow/README.md
VermilionGym_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  4, 17, VERMILION_CITY, 4
	warp_event  5, 17, VERMILION_CITY, 4

	def_coord_events

	def_bg_events
	bg_event  3, 14, BGEVENT_READ, VermilionGymHiddenGymStatuesScript
	bg_event  6, 14, BGEVENT_READ, VermilionGymHiddenGymStatues_2Script
	bg_event  6,  1, BGEVENT_JUMPSTD, trashcan
	bg_event  1,  7, BGEVENT_READ, VermilionGymHiddenGymTrashScriptScript
	bg_event  1,  9, BGEVENT_READ, VermilionGymHiddenGymTrashScript_2Script
	bg_event  1, 11, BGEVENT_READ, VermilionGymHiddenGymTrashScript_3Script
	bg_event  3,  7, BGEVENT_READ, VermilionGymHiddenGymTrashScript_4Script
	bg_event  3,  9, BGEVENT_READ, VermilionGymHiddenGymTrashScript_5Script
	bg_event  3, 11, BGEVENT_READ, VermilionGymHiddenGymTrashScript_6Script
	bg_event  5,  7, BGEVENT_READ, VermilionGymHiddenGymTrashScript_7Script
	bg_event  5,  9, BGEVENT_READ, VermilionGymHiddenGymTrashScript_8Script
	bg_event  5, 11, BGEVENT_READ, VermilionGymHiddenGymTrashScript_9Script
	bg_event  7,  7, BGEVENT_READ, VermilionGymHiddenGymTrashScript_10Script
	bg_event  7,  9, BGEVENT_READ, VermilionGymHiddenGymTrashScript_11Script
	bg_event  7, 11, BGEVENT_READ, VermilionGymHiddenGymTrashScript_12Script
	bg_event  9,  7, BGEVENT_READ, VermilionGymHiddenGymTrashScript_13Script
	bg_event  9,  9, BGEVENT_READ, VermilionGymHiddenGymTrashScript_14Script
	bg_event  9, 11, BGEVENT_READ, VermilionGymHiddenGymTrashScript_15Script

	def_object_events
	object_event  5,  1, SPRITE_ROCKER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, VermilionGymLTSurgeScript, -1 ; trainer LT_SURGE, 1
	object_event  9,  6, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerVermilionGymGentleman, -1
	object_event  3,  8, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, GenericTrainerVermilionGymSuperNerd, -1
	object_event  0, 10, SPRITE_SAILOR, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerVermilionGymSailor, -1
	object_event  4, 14, SPRITE_GYM_GUY, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, VermilionGymGymGuideChampInMakingText, -1

	object_const_def
	const VERMILIONGYM_LT_SURGE
	const VERMILIONGYM_GENTLEMAN
	const VERMILIONGYM_SUPER_NERD
	const VERMILIONGYM_SAILOR
	const VERMILIONGYM_GYM_GUIDE

; yellow: VermilionGym_Script also calls: .LoadNames, VermilionGymSetDoorTile

VermilionGymLTSurgeScript:
; TODO(yellow): scripted in Yellow (VermilionGymLTSurgeText): checks EVENT_BEAT_LT_SURGE; checks EVENT_GOT_TM24; call VermilionGymLTSurgeReceiveTM24Script; call DisableWaitingAfterTextDisplay; text .PostBattleAdviceText; text .PreBattleText; text VermilionGymLTSurgeReceivedThunder…
	jumptext VermilionGymLTSurgePreBattleText

GenericTrainerVermilionGymGentleman:
	generictrainer GENTLEMAN, GREGORY, EVENT_BEAT_VERMILION_GYM_TRAINER_0, .SeenText, .BeatenText

	text "The door won't"
	line "open?"

	para "Lt.Surge always"
	line "was cautious!"
	done

.SeenText:
	text "When I was in the"
	line "Army, Lt.Surge"
	cont "was my strict Co!"
	done

.BeatenText:
	text "Stop!"
	line "You're very good!"
	done

GenericTrainerVermilionGymSuperNerd:
	generictrainer GUITARISTM, VINCENT, EVENT_BEAT_VERMILION_GYM_TRAINER_1, .SeenText, .BeatenText

	text "OK, I'll talk!"

	para "Lt.Surge said he"
	line "hid door switches"
	cont "inside something!"
	done

.SeenText:
	text "I'm a lightweight,"
	line "but I'm good with"
	cont "electricity!"
	done

.BeatenText:
	text "Fried!"
	done

GenericTrainerVermilionGymSailor:
	generictrainer SAILOR, SAILOR_OWEN, EVENT_BEAT_VERMILION_GYM_TRAINER_2, .SeenText, .BeatenText

	text "Lt.Surge set up"
	line "double locks!"
	cont "Here's a hint!"

	para "When you open the"
	line "1st lock, the 2nd"
	cont "lock is right"
	cont "next to it!"
	done

.SeenText:
	text "This is no place"
	line "for kids!"
	done

.BeatenText:
	text "Wow!"
	line "Surprised me!"
	done

VermilionGymHiddenGymStatuesScript:
; TODO(yellow): hidden event GymStatues, SPRITE_FACING_UP
	end

VermilionGymHiddenGymStatues_2Script:
; TODO(yellow): hidden event GymStatues, SPRITE_FACING_UP
	end

VermilionGymHiddenGymTrashScriptScript:
; TODO(yellow): hidden event GymTrashScript, 0
	end

VermilionGymHiddenGymTrashScript_2Script:
; TODO(yellow): hidden event GymTrashScript, 1
	end

VermilionGymHiddenGymTrashScript_3Script:
; TODO(yellow): hidden event GymTrashScript, 2
	end

VermilionGymHiddenGymTrashScript_4Script:
; TODO(yellow): hidden event GymTrashScript, 3
	end

VermilionGymHiddenGymTrashScript_5Script:
; TODO(yellow): hidden event GymTrashScript, 4
	end

VermilionGymHiddenGymTrashScript_6Script:
; TODO(yellow): hidden event GymTrashScript, 5
	end

VermilionGymHiddenGymTrashScript_7Script:
; TODO(yellow): hidden event GymTrashScript, 6
	end

VermilionGymHiddenGymTrashScript_8Script:
; TODO(yellow): hidden event GymTrashScript, 7
	end

VermilionGymHiddenGymTrashScript_9Script:
; TODO(yellow): hidden event GymTrashScript, 8
	end

VermilionGymHiddenGymTrashScript_10Script:
; TODO(yellow): hidden event GymTrashScript, 9
	end

VermilionGymHiddenGymTrashScript_11Script:
; TODO(yellow): hidden event GymTrashScript, 10
	end

VermilionGymHiddenGymTrashScript_12Script:
; TODO(yellow): hidden event GymTrashScript, 11
	end

VermilionGymHiddenGymTrashScript_13Script:
; TODO(yellow): hidden event GymTrashScript, 12
	end

VermilionGymHiddenGymTrashScript_14Script:
; TODO(yellow): hidden event GymTrashScript, 13
	end

VermilionGymHiddenGymTrashScript_15Script:
; TODO(yellow): hidden event GymTrashScript, 14
	end

VermilionGymLTSurgePreBattleText:
	text "Ten-hut! Welcome"
	line "to Vermilion Gym!"

	para "Will you look at"
	line "that, a pint-size"
	cont "challenger!"

	para "Hahaha! You've got"
	line "big and brassy"
	cont "nerves to take me"
	cont "on with your puny"
	cont "power!"

	para "A #mon battle"
	line "is war! I'll show"
	cont "you, civilian!"

	para "I'll shock you"
	line "into surrender!"
	done

VermilionGymGymGuideChampInMakingText:
	text "Yo! Champ in"
	line "making!"

	para "Lt.Surge has a"
	line "nickname. People"
	cont "refer to him as"
	cont "the Lightning"
	cont "American!"

	para "He's an expert on"
	line "electric #mon!"

	para "Birds and water"
	line "#mon are at"
	cont "risk! Beware of"
	cont "paralysis too!"

	para "Lt.Surge is very"
	line "cautious!"

	para "You'll have to"
	line "break a code to"
	cont "get to him!"
	done

VermilionGymLTSurgePostBattleAdviceText:
	text "A little word of"
	line "advice, kid!"

	para "Electricity is"
	line "sure powerful!"

	para "But, it's useless"
	line "against ground-"
	cont "type #mon!"
	done

VermilionGymLTSurgeThunderBadgeInfoText:
	text "The Thunderbadge"
	line "cranks up your"
	cont "#mon's Speed!"

	para "It also lets your"
	line "#mon Fly any-"
	cont "time, kid!"

	para "You're special,"
	line "kid! Take this!"
	done

VermilionGymLTSurgeReceivedTM24Text:
	; TODO(yellow): text_ram wStringBuffer -> wStringBuffer1 (verify)
	text "<PLAYER> received "
	line "@"
	text_ram wStringBuffer1
	text "!@"
	text_end

TM24ExplanationText:
	text ""

	para "TM24 contains"
	line "Thunderbolt!"

	para "Teach it to an"
	line "electric #mon!"
	done

VermilionGymLTSurgeTM24NoRoomText:
	text "Yo kid, make room"
	line "in your pack!"
	done

VermilionGymLTSurgeReceivedThunderBadgeText:
	text "Whoa!"

	para "You're the real"
	line "deal, kid!"

	para "Fine then, take"
	line "the Thunderbadge!"
	prompt

VermilionGymGymGuideBeatLTSurgeText:
	text "Whew! That match"
	line "was electric!"
	done
