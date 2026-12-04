; yellow-import: generated sha1 5d4000411ab5b094a3f6d2303a6a29c45a59ef17 (edit freely; any edit keeps --apply from overwriting it)
; TODO(yellow): scripted — 6 item(s); see utils/yellow/README.md
PewterGym_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  4, 13, PEWTER_CITY, 3
	warp_event  5, 13, PEWTER_CITY, 3

	def_coord_events

	def_bg_events
	bg_event  3, 10, BGEVENT_READ, PewterGymHiddenGymStatuesScript
	bg_event  6, 10, BGEVENT_READ, PewterGymHiddenGymStatues_2Script

	def_object_events
	object_event  4,  1, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, PewterGymBrockScript, -1 ; trainer BROCK, 1
	object_event  3,  6, SPRITE_ACE_TRAINER_M, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 5, GenericTrainerPewterGymCooltrainerM, -1
	object_event  7, 10, SPRITE_GYM_GUY, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, PewterGymGuideTodoText, -1

	object_const_def
	const PEWTERGYM_BROCK
	const PEWTERGYM_COOLTRAINER_M
	const PEWTERGYM_GYM_GUIDE

; yellow: PewterGym_Script also calls: .LoadNames

PewterGymBrockScript:
; TODO(yellow): scripted in Yellow (PewterGymBrockText): checks EVENT_BEAT_BROCK; checks EVENT_GOT_TM34; call PewterGymScriptReceiveTM34; call DisableWaitingAfterTextDisplay; text .PostBattleAdviceText; text .PreBattleText; text PewterGymBrockReceivedBoulderBadgeText; call Sa…
	jumptext PewterGymBrockPreBattleText

GenericTrainerPewterGymCooltrainerM:
	generictrainer JR_TRAINER_M, JR_TRAINER_M_ROBBY, EVENT_BEAT_PEWTER_GYM_TRAINER_0, .SeenText, .BeatenText

	text "You're pretty hot,"
	line "but not as hot"
	cont "as Brock!"
	done

.SeenText:
	text "Stop right there,"
	line "kid!"

	para "You're still light"
	line "years from facing"
	cont "Brock!"
	done

.BeatenText:
	text "Darn!"

	para "Light years isn't"
	line "time! It measures"
	cont "distance!"
	done

PewterGymHiddenGymStatuesScript:
; TODO(yellow): hidden event GymStatues, SPRITE_FACING_UP
	end

PewterGymHiddenGymStatues_2Script:
; TODO(yellow): hidden event GymStatues, SPRITE_FACING_UP
	end

PewterGymBrockPreBattleText:
	text "I'm Brock!"
	line "I'm Pewter's Gym"
	cont "Leader!"

	para "I believe in rock"
	line "hard defense and"
	cont "determination!"

	para "That's why my"
	line "#mon are all"
	cont "the rock-type!"

	para "Do you still want"
	line "to challenge me?"
	cont "Fine then! Show"
	cont "me your best!"
	done

PewterGymGuideTodoText:
	; TODO(yellow): placeholder; text PewterGymGuidePreAdviceText; yes/no; jp .pikachuIsFollowing; text PewterGymGuideBeginAdviceText; text PewterGymGuideFreeServiceText; text PewterGymGuideAdviceText; text PewterGymGuidePostBattleText; text PewterGymG…
	text "…"
	done

PewterGymBrockPostBattleAdviceText:
	text "There are all"
	line "kinds of trainers"
	cont "in the world!"

	para "Some raise #mon"
	line "for fights. Some"
	cont "see them as pets."

	para "I'm in training to"
	line "become a #mon"
	cont "breeder."

	para "If you take your"
	line "#mon training"
	cont "seriously, go"
	cont "visit the Gym in"
	cont "Cerulean and test"
	cont "your abilities!"
	done

PewterGymBrockWaitTakeThisText:
	text "Wait! Take this"
	line "with you!"
	done

PewterGymReceivedTM34Text:
	text "<PLAYER> received"
	line "TM34!@"
	text_end

TM34ExplanationText:
	text ""

	para "A TM contains a"
	line "technique that"
	cont "can be taught to"
	cont "#mon!"

	para "A TM is good only"
	line "once! So when you"
	cont "use one to teach"
	cont "a new technique,"
	cont "pick the #mon"
	cont "carefully!"

	para "TM34 contains"
	line "Bide!"

	para "Your #mon will"
	line "absorb damage in"
	cont "battle then pay"
	cont "it back double!"
	done

PewterGymTM34NoRoomText:
	text "You don't have"
	line "room for this!"
	done

PewterGymBrockReceivedBoulderBadgeText:
	text "I took"
	line "you for granted."

	para "As proof of your"
	line "victory, here's"
	cont "the Boulderbadge!"

	para "<PLAYER> received"
	line "the Boulderbadge!@"
	text_end

PewterGymBrockBoulderBadgeInfoText:
	text ""

	para "That's an official"
	line "#mon League"
	cont "Badge!"

	para "Its bearer's"
	line "#mon become"
	cont "more powerful!"

	para "The technique"
	line "Flash can now be"
	cont "used anytime!"
	prompt

PewterGymGuidePreAdviceText:
	text "Hiya! I can tell"
	line "you have what it"
	cont "takes to become a"
	cont "#mon champ!"

	para "I'm no trainer,"
	line "but I can tell"
	cont "you how to win!"

	para "Let me take you"
	line "to the top!"
	done

PewterGymGuideBeginAdviceText:
	text "All right! Let's"
	line "get happening!"
	prompt

PewterGymGuideAdviceText:
	text "The 1st #mon"
	line "out in a match is"
	cont "at the top of the"
	cont "#mon List!"

	para "By changing the"
	line "order of #mon,"
	cont "matches could be"
	cont "made easier!"
	done

PewterGymGuideFreeServiceText:
	text "It's a free"
	line "service! Let's"
	cont "get happening!"
	prompt

PewterGymGuidePostBattleText:
	text "Just as I thought!"
	line "You're #mon"
	cont "champ material!"
	done

PewterGymGuyPikachuText:
	text "All right! Let's"
	line "get happening!"

	para "It will be tough"
	line "for your Pikachu"
	cont "at this Gym!"

	para "Electric attacks"
	line "are harmless to"
	cont "Brock's ground-"
	cont "type #mon."
	done
