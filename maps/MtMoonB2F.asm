; Take \1 (yes/no); the Super Nerd then walks (\4) to the other fossil (\5).
; A Pikachu on side \6 of a player below the fossils is in his way: it slips
; under the player into the fossil's place (\7).
MACRO fossil_choice
;\1 fossil, \2 question, \3 got event, \4 Super Nerd movement, \5 other fossil,
;\6 Pikachu's side, \7 its movement
	opentext
	writetext \2
	yesorno
	iffalse_endtext
	verbosegiveitem \1, iffalse_endtext
	closetext
	disappear LAST_TALKED
	setevent \3
	readvar VAR_YCOORD
	ifnotequal 7, .nerd\@
	getpikaside
	ifnotequal \6, .nerd\@
	pikamove \7
	pikarefollow
.nerd\@
	applymovement MTMOONB2F_SUPER_NERD, \4
	showtext .SuperNerdThenThisIsMineText
	disappear \5
	end
ENDM

MtMoonB2F_MapScriptHeader:
	def_scene_scripts
	scene_script DoNothingScript, SCENE_MTMOONB2F_JESSIE_JAMES
	scene_script DoNothingScript, SCENE_MTMOONB2F_NOOP

	def_callbacks
	callback MAPCALLBACK_OBJECTS, .HideJessieJames

INCLUDE "data/maps/yellow_warps/MtMoonB2F.asm"

	def_coord_events
	coord_event 3, 5, SCENE_MTMOONB2F_JESSIE_JAMES, .JessieJamesScript

	def_bg_events
	bg_event 18, 12, BGEVENT_ITEM + MOON_STONE, EVENT_MT_MOON_B2F_HIDDEN_MOON_STONE ; HiddenItems
	bg_event 33,  9, BGEVENT_ITEM + ETHER, EVENT_MT_MOON_B2F_HIDDEN_ETHER ; HiddenItems

	def_object_events
	object_event 12, 8, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_TRAINER, 1, .SuperNerdTrainer, -1 ; TEXT_MTMOONB2F_SUPER_NERD, OPP_SUPER_NERD, 2
	object_event 9, 3, SPRITE_JESSIE, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, DoNothingScript, EVENT_HIDE_MT_MOON_B2F_JESSIE ; TEXT_MTMOONB2F_JESSIE
	object_event 15, 22, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, .Rocket1Trainer, -1 ; TEXT_MTMOONB2F_ROCKET1, OPP_ROCKET, 2
	object_event 29, 11, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, .Rocket2Trainer, -1 ; TEXT_MTMOONB2F_ROCKET2, OPP_ROCKET, 3
	object_event 29, 17, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, .Rocket3Trainer, -1 ; TEXT_MTMOONB2F_ROCKET3, OPP_ROCKET, 1
	object_event 9, 4, SPRITE_JAMES, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, DoNothingScript, EVENT_HIDE_MT_MOON_B2F_JAMES ; TEXT_MTMOONB2F_JAMES
	object_event 12, 6, SPRITE_ICE_BOULDER_FOSSILS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, .DomeFossilScript, EVENT_HIDE_MT_MOON_B2F_FOSSIL_1 ; TEXT_MTMOONB2F_DOME_FOSSIL
	object_event 13, 6, SPRITE_ICE_BOULDER_FOSSILS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, .HelixFossilScript, EVENT_HIDE_MT_MOON_B2F_FOSSIL_2 ; TEXT_MTMOONB2F_HELIX_FOSSIL
	itemball_event 25, 21, HP_UP, 1, EVENT_HIDE_MT_MOON_B2F_ITEM_1 ; TEXT_MTMOONB2F_HP_UP
	tmhmball_event 29, 5, TM_DYNAMICPUNCH, EVENT_HIDE_MT_MOON_B2F_ITEM_2 ; TEXT_MTMOONB2F_TM_MEGA_PUNCH

	object_const_def
	const MTMOONB2F_SUPER_NERD
	const MTMOONB2F_JESSIE
	const MTMOONB2F_ROCKET1
	const MTMOONB2F_ROCKET2
	const MTMOONB2F_ROCKET3
	const MTMOONB2F_JAMES
	const MTMOONB2F_DOME_FOSSIL
	const MTMOONB2F_HELIX_FOSSIL

.HideJessieJames:
	hide_jessie_james MTMOONB2F_JESSIE, MTMOONB2F_JAMES

.JessieJamesScript: ; the player steps up; Jessie stops above, James to the right
	applyonemovement PLAYER, step_up
	jessie_james MTMOONB2F_JESSIE, MTMOONB2F_JAMES, EVENT_BEAT_MT_MOON_3_JESSIE_JAMES, 42, left, 6, 5, DOWN, LEFT, .JessieJames, SCENE_MTMOONB2F_NOOP

.SuperNerdTrainer: ; sight 1 stands in for Yellow's coord stop at (13,8)
	trainer SUPER_NERD, 2, EVENT_BEAT_MT_MOON_EXIT_SUPER_NERD, .SuperNerdBothMineText, .SuperNerdShareText, 0, .SuperNerdAfterScript

.SuperNerdAfterScript:
	endifjustbattled
	faceplayer
	checkevent EVENT_GOT_DOME_FOSSIL
	iftrue_jumptext .SuperNerdLabText
	checkevent EVENT_GOT_HELIX_FOSSIL
	iftrue_jumptext .SuperNerdLabText
	jumptext .SuperNerdEachTakeOneText

.DomeFossilScript:
	fossil_choice DOME_FOSSIL, .DomeFossilText, EVENT_GOT_DOME_FOSSIL, .NerdTakesHelix, MTMOONB2F_HELIX_FOSSIL, RIGHT, .PikachuUnderLeft

.HelixFossilScript:
	fossil_choice HELIX_FOSSIL, .HelixFossilText, EVENT_GOT_HELIX_FOSSIL, .NerdTakesDome, MTMOONB2F_DOME_FOSSIL, LEFT, .PikachuUnderRight

.NerdTakesHelix:
	step_right
.NerdTakesDome:
	step_up
	step_end

.PikachuUnderLeft:
	step_left
	step_up
	turn_head_down
	step_end

.PikachuUnderRight:
	step_right
	step_up
	turn_head_down
	step_end

.JessieJamesText1:
	text "Stop right there!"
	done

.JessieJamesText2:
	text "That fossil is"
	line "TEAM ROCKET's!"

	para "Surrender now, or"
	line "prepare to fight!"
	done

.JessieJamesText3:
	text "A"
	line "brat beat us?"
	done

.JessieJamesText4:
	text "TEAM ROCKET, blast"
	line "off at the speed"
	cont "of light!"
	done

.DomeFossilText:
	text "You want the"
	line "DOME FOSSIL?"
	done

.HelixFossilText:
	text "You want the"
	line "HELIX FOSSIL?"
	done

.SuperNerdBothMineText:
	text "Hey, stop!"

	para "I found these"
	line "fossils! They're"
	cont "both mine!"
	done

.SuperNerdShareText:
	text "OK!"
	line "I'll share!"
	done

.SuperNerdEachTakeOneText:
	text "We'll each take"
	line "one!"
	cont "No being greedy!"
	done

.SuperNerdLabText:
	text "Far away, on"
	line "CINNABAR ISLAND,"
	cont "there's a POKéMON"
	cont "LAB."

	para "They do research"
	line "on regenerating"
	cont "fossils."
	done

.SuperNerdThenThisIsMineText:
	text "All right. Then"
	line "this is mine!"
	done

.Rocket1SeenText:
	text "We, TEAM ROCKET,"
	line "are POKéMON"
	cont "gangsters!"
	done

.Rocket1BeatenText:
	text "I blew"
	line "it!"
	done

.Rocket1Trainer:
	generictrainer GRUNTM, 2, EVENT_BEAT_MT_MOON_3_TRAINER_0, .Rocket1SeenText, .Rocket1BeatenText
	text "Darn it all! My"
	line "associates won't"
	cont "stand for this!"
	done

.Rocket2SeenText:
	text "We're pulling a"
	line "big job here!"
	cont "Get lost, kid!"
	done

.Rocket2BeatenText:
	text "So, you"
	line "are good."
	done

.Rocket2Trainer:
	generictrainer GRUNTM, 3, EVENT_BEAT_MT_MOON_3_TRAINER_1, .Rocket2SeenText, .Rocket2BeatenText
	text "If you find a"
	line "fossil, give it"
	cont "to me and scram!"
	done

.Rocket3SeenText:
	text "Little kids"
	line "should leave"
	cont "grown-ups alone!"
	done

.Rocket3BeatenText:
	text "I'm"
	line "steamed!"
	done

.Rocket3Trainer:
	generictrainer GRUNTM, 1, EVENT_BEAT_MT_MOON_3_TRAINER_2, .Rocket3SeenText, .Rocket3BeatenText
	text "POKéMON lived"
	line "here long before"
	cont "people came."
	done
