; yellow-import: generated sha1 9f29f299f7b8f7042ffb1ce51637eb8d6d79840c (edit freely; any edit keeps --apply from overwriting it)
; TODO(yellow): scripted — 7 item(s); see utils/yellow/README.md
ViridianGym_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event 16, 17, VIRIDIAN_CITY, 5
	warp_event 17, 17, VIRIDIAN_CITY, 5

	def_coord_events

	def_bg_events
	bg_event 15, 15, BGEVENT_READ, ViridianGymHiddenGymStatuesScript
	bg_event 18, 15, BGEVENT_READ, ViridianGymHiddenGymStatues_2Script

	def_object_events
	object_event  2,  1, SPRITE_GIOVANNI, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, ViridianGymGiovanniScript, EVENT_TOGGLE_VIRIDIAN_GYM_GIOVANNI ; trainer GIOVANNI, GIOVANNI_GYM
	object_event 12,  7, SPRITE_ACE_TRAINER_M, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, GenericTrainerViridianGymCooltrainerM1, -1
	object_event 11, 11, SPRITE_HIKER, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, GenericTrainerViridianGymHiker1, -1
	object_event 10,  7, SPRITE_ROCKER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, GenericTrainerViridianGymRocker1, -1
	object_event  3,  7, SPRITE_HIKER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, GenericTrainerViridianGymHiker2, -1
	object_event 13,  5, SPRITE_ACE_TRAINER_M, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerViridianGymCooltrainerM2, -1
	object_event 10,  1, SPRITE_HIKER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, GenericTrainerViridianGymHiker3, -1
	object_event  2, 16, SPRITE_ROCKER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerViridianGymRocker2, -1
	object_event  6,  5, SPRITE_ACE_TRAINER_M, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, GenericTrainerViridianGymCooltrainerM3, -1
	object_event 16, 15, SPRITE_GYM_GUY, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, ViridianGymGymGuideTodoText, -1
	itemball_event 16,  9, REVIVE, 1, EVENT_VIRIDIAN_GYM_REVIVE

	object_const_def
	const VIRIDIANGYM_GIOVANNI
	const VIRIDIANGYM_COOLTRAINER_M1
	const VIRIDIANGYM_HIKER1
	const VIRIDIANGYM_ROCKER1
	const VIRIDIANGYM_HIKER2
	const VIRIDIANGYM_COOLTRAINER_M2
	const VIRIDIANGYM_HIKER3
	const VIRIDIANGYM_ROCKER2
	const VIRIDIANGYM_COOLTRAINER_M3
	const VIRIDIANGYM_GYM_GUIDE
	const VIRIDIANGYM_REVIVE

; yellow: ViridianGym_Script also calls: LoadGymLeaderAndCityName

ViridianGymGiovanniScript:
; TODO(yellow): scripted in Yellow (ViridianGymGiovanniText): checks EVENT_BEAT_VIRIDIAN_GYM_GIOVANNI; checks EVENT_GOT_TM27; call ViridianGymReceiveTM27; call DisableWaitingAfterTextDisplay; text .PostBattleAdviceText; hideobject TOGGLE_VIRIDIAN_GYM_GIOVANNI; text .PreBattleText;…
	jumptext ViridianGymGiovanniPreBattleText

GenericTrainerViridianGymCooltrainerM1:
	generictrainer COOLTRAINERM, COOLTRAINERM_VAN, EVENT_BEAT_VIRIDIAN_GYM_TRAINER_0, .SeenText, .BeatenText

	text "You need power to"
	line "keep up with our"
	cont "Gym Leader!"
	done

.SeenText:
	text "Heh! You must be"
	line "running out of"
	cont "steam by now!"
	done

.BeatenText:
	text "I"
	line "ran out of gas!"
	done

GenericTrainerViridianGymHiker1:
	generictrainer BLACKBELT_T, BLACKBELT_T_DAN, EVENT_BEAT_VIRIDIAN_GYM_TRAINER_1, .SeenText, .BeatenText

	text "I'm still not"
	line "worthy!"
	done

.SeenText:
	text "Rrrroar! I'm"
	line "working myself"
	cont "into a rage!"
	done

.BeatenText:
	text "Wargh!"
	done

GenericTrainerViridianGymRocker1:
	generictrainer TAMER, TAMER_IRA, EVENT_BEAT_VIRIDIAN_GYM_TRAINER_2, .SeenText, .BeatenText

	text "Do you know the"
	line "identity of our"
	cont "Gym Leader?"
	done

.SeenText:
	text "#mon and I, we"
	line "make wonderful"
	cont "music together!"
	done

.BeatenText:
	text "You are in"
	line "perfect harmony!"
	done

GenericTrainerViridianGymHiker2:
	generictrainer BLACKBELT_T, BLACKBELT_T_JOEY, EVENT_BEAT_VIRIDIAN_GYM_TRAINER_3, .SeenText, .BeatenText

	text "If my #mon"
	line "were as good at"
	cont "Karate as I..."
	done

.SeenText:
	text "Karate is the"
	line "ultimate form of"
	cont "martial arts!"
	done

.BeatenText:
	text "Atcho!"
	done

GenericTrainerViridianGymCooltrainerM2:
	generictrainer COOLTRAINERM, WADE, EVENT_BEAT_VIRIDIAN_GYM_TRAINER_4, .SeenText, .BeatenText

	text "The Leader will"
	line "scold me!"
	done

.SeenText:
	text "The truly talented"
	line "win with style!"
	done

.BeatenText:
	text "I"
	line "lost my grip!"
	done

GenericTrainerViridianGymHiker3:
	generictrainer BLACKBELT_T, BLACKBELT_T_DILLON, EVENT_BEAT_VIRIDIAN_GYM_TRAINER_5, .SeenText, .BeatenText

	text "#mon League?"
	line "You? Don't get"
	cont "cocky!"
	done

.SeenText:
	text "I'm the Karate"
	line "King! Your fate"
	cont "rests with me!"
	done

.BeatenText:
	text "Ayah!"
	done

GenericTrainerViridianGymRocker2:
	generictrainer TAMER, TAMER_JACK, EVENT_BEAT_VIRIDIAN_GYM_TRAINER_6, .SeenText, .BeatenText

	text "Wait! I was just"
	line "careless!"
	done

.SeenText:
	text "Your #mon will"
	line "cower at the"
	cont "crack of my whip!"
	done

.BeatenText:
	text "Yowch!"
	line "Whiplash!"
	done

GenericTrainerViridianGymCooltrainerM3:
	generictrainer COOLTRAINERM, COOLTRAINERM_MITCH, EVENT_BEAT_VIRIDIAN_GYM_TRAINER_7, .SeenText, .BeatenText

	text "You can go on to"
	line "#mon League"
	cont "only by defeating"
	cont "our Gym Leader!"
	done

.SeenText:
	text "Viridian Gym was"
	line "closed for a long"
	cont "time, but now our"
	cont "Leader is back!"
	done

.BeatenText:
	text "I"
	line "was beaten?"
	done

ViridianGymHiddenGymStatuesScript:
; TODO(yellow): hidden event GymStatues, SPRITE_FACING_UP
	end

ViridianGymHiddenGymStatues_2Script:
; TODO(yellow): hidden event GymStatues, SPRITE_FACING_UP
	end

ViridianGymGiovanniPreBattleText:
	text "Fwahahaha! This is"
	line "my hideout!"

	para "I planned to"
	line "resurrect Team"
	cont "Rocket here!"

	para "But, you have"
	line "caught me again!"
	cont "So be it! This"
	cont "time, I'm not"
	cont "holding back!"

	para "Once more, you"
	line "shall face"
	cont "Giovanni, the"
	cont "greatest trainer!"
	done

ViridianGymGymGuideTodoText:
	; TODO(yellow): placeholder; checks EVENT_BEAT_VIRIDIAN_GYM_GIOVANNI; text ViridianGymGuidePreBattleText; text ViridianGymGuidePostBattleText
	text "…"
	done

ViridianGymGiovanniReceivedEarthBadgeText:
	text "Ha!"
	line "That was a truly"
	cont "intense fight!"
	cont "You have won!"
	cont "As proof, here is"
	cont "the Earthbadge!@"
	text_end

ViridianGymGiovanniPostBattleAdviceText:
	text "Having lost, I"
	line "cannot face my"
	cont "underlings!"
	cont "Team Rocket is"
	cont "finished forever!"

	para "I will dedicate my"
	line "life to the study"
	cont "of #mon!"

	para "Let us meet again"
	line "someday!"
	cont "Farewell!@"
	text_end

ViridianGymGiovanniEarthBadgeInfoText:
	text "The Earthbadge"
	line "makes #mon of"
	cont "any level obey!"

	para "It is evidence of"
	line "your mastery as a"
	cont "#mon trainer!"

	para "With it, you can"
	line "enter the #mon"
	cont "League!"

	para "It is my gift for"
	line "your #mon"
	cont "League challenge!"
	done

ViridianGymGiovanniReceivedTM27Text:
	text "<PLAYER> received"
	line "TM27!@"
	text_end

ViridianGymGiovanniTM27ExplanationText:
	text ""

	para "TM27 is Fissure!"
	line "It will take out"
	cont "#mon with just"
	cont "one hit!"

	para "I made it when I"
	line "ran the Gym here,"
	cont "too long ago..."
	done

ViridianGymGiovanniTM27NoRoomText:
	text "You do not have"
	line "space for this!"
	done

ViridianGymGuidePreBattleText:
	text "Yo! Champ in"
	line "making!"

	para "Even I don't know"
	line "Viridian Leader's"
	cont "identity!"

	para "This will be the"
	line "toughest of all"
	cont "the Gym LEADERs!"

	para "I heard that the"
	line "trainers here"
	cont "like ground-type"
	cont "#mon!"
	done

ViridianGymGuidePostBattleText:
	text "Blow me away!"
	line "Giovanni was the"
	cont "Gym Leader here?"
	done
