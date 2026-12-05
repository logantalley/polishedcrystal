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
	object_event  4,  1, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, PewterGymBrockScript, -1
	object_event  3,  6, SPRITE_ACE_TRAINER_M, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 5, GenericTrainerPewterGymCooltrainerM, -1
	object_event  7, 10, SPRITE_GYM_GUY, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, PewterGymGuideScript, -1

	object_const_def
	const PEWTERGYM_BROCK
	const PEWTERGYM_COOLTRAINER_M
	const PEWTERGYM_GYM_GUIDE

PewterGymBrockScript:
	faceplayer
	checkevent EVENT_BEAT_BROCK
	iffalsefwd .battle
	checkevent EVENT_GOT_TM34
	iftrue_jumptext PewterGymBrockPostBattleAdviceText
	opentext
	sjumpfwd PewterGymBrockGiveTM34Script

.battle
	showtext PewterGymBrockPreBattleText
	winlosstext PewterGymBrockITookYouForGrantedText, 0
	loadtrainer BROCK, 1
	startbattle
	reloadmapafterbattle
	; Yellow PewterGymBrockPostBattle / gymVictory
	setevent EVENT_BEAT_BROCK
	opentext
	givebadge BOULDERBADGE
	writetext PewterGymBrockBoulderBadgeInfoText
	waitbutton
	; deactivate gym trainers
	setevent EVENT_BEAT_PEWTER_GYM_TRAINER_0
	; the Pewter gym kid goes home, and Blue leaves Route 22 for now
	setevent EVENT_TOGGLE_GYM_GUY
	setevent EVENT_TOGGLE_ROUTE_22_RIVAL_1
	clearevent EVENT_1ST_ROUTE22_RIVAL_BATTLE
	clearevent EVENT_ROUTE22_RIVAL_WANTS_BATTLE
	setmapscene PEWTER_CITY, SCENE_PEWTERCITY_NOOP
PewterGymBrockGiveTM34Script:
	writetext PewterGymBrockWaitTakeThisText
	promptbutton
	; Yellow TM34 Bide -> PC TM Light Screen (item_map.json)
	verbosegivetmhm TM_LIGHT_SCREEN
	setevent EVENT_GOT_TM34
	jumpopenedtext TM34ExplanationText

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

; Yellow GymStatues (only read facing up)
PewterGymHiddenGymStatuesScript:
PewterGymHiddenGymStatues_2Script:
	readvar VAR_FACING
	ifnotequal UP, .done
	checkflag ENGINE_BOULDERBADGE
	iftrue_jumptext PewterGymStatueWonText
	jumptext PewterGymStatueText
.done
	end

PewterGymStatueText:
	text "Pewter City"
	line "#mon Gym"
	cont "Leader: Brock"

	para "Winning Trainers:"
	line "<RIVAL>"
	done

PewterGymStatueWonText:
	text "Pewter City"
	line "#mon Gym"
	cont "Leader: Brock"

	para "Winning Trainers:"
	line "<RIVAL>"
	cont "<PLAYER>"
	done

; Yellow PewterGymGuideText
PewterGymGuideScript:
	faceplayer
	checkevent EVENT_BEAT_BROCK
	iftrue_jumptext PewterGymGuidePostBattleText
	opentext
	writetext PewterGymGuidePreAdviceText
	yesorno
	iffalsefwd .free_service
	; Yellow: different advice while the starter Pikachu follows you
	special CheckPikachuFollowing
	iftrue_jumpopenedtext PewterGymGuyPikachuText
	writetext PewterGymGuideBeginAdviceText
	sjumpfwd .advice
.free_service
	writetext PewterGymGuideFreeServiceText
.advice
	jumpopenedtext PewterGymGuideAdviceText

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

TM34ExplanationText:
	text "A TM contains a"
	line "technique that"
	cont "can be taught to"
	cont "#mon!"

	para "A TM is good only"
	line "once! So when you"
	cont "use one to teach"
	cont "a new technique,"
	cont "pick the #mon"
	cont "carefully!"

	para "That TM contains"
	line "Light Screen!"

	para "It raises the"
	line "Special Defense"
	cont "of your side of"
	cont "the field!"
	done

PewterGymBrockITookYouForGrantedText:
	text "I took"
	line "you for granted."

	para "As proof of your"
	line "victory, here's"
	cont "the Boulderbadge!"
	done

PewterGymBrockBoulderBadgeInfoText:
	text "That's an official"
	line "#mon League"
	cont "Badge!"

	para "Its bearer's"
	line "#mon become"
	cont "more powerful!"

	para "The technique"
	line "Flash can now be"
	cont "used anytime!"
	done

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
