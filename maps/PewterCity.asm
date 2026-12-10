PewterCity_MapScriptHeader:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_NEWMAP, .ResetMuseumTicket

INCLUDE "data/maps/yellow_warps/PewterCity.asm"

	def_coord_events
	coord_event 35, 17, SCENE_ALWAYS, .GymGuyStops
	coord_event 36, 17, SCENE_ALWAYS, .GymGuyStops
	coord_event 37, 18, SCENE_ALWAYS, .GymGuyStops
	coord_event 37, 19, SCENE_ALWAYS, .GymGuyStops

	def_bg_events
	bg_event 19, 29, BGEVENT_JUMPTEXT, .TrainerTipsText ; TEXT_PEWTERCITY_TRAINER_TIPS
	bg_event 33, 19, BGEVENT_JUMPTEXT, .PoliceNoticeSignText ; TEXT_PEWTERCITY_POLICE_NOTICE_SIGN
	bg_event 24, 17, BGEVENT_JUMPSTD, martsign ; TEXT_PEWTERCITY_MART_SIGN
	bg_event 14, 25, BGEVENT_JUMPSTD, pokecentersign ; TEXT_PEWTERCITY_POKECENTER_SIGN
	bg_event 15,  9, BGEVENT_JUMPTEXT, .MuseumSignText ; TEXT_PEWTERCITY_MUSEUM_SIGN
	bg_event 11, 17, BGEVENT_JUMPTEXT, .GymSignText ; TEXT_PEWTERCITY_GYM_SIGN
	bg_event 25, 23, BGEVENT_JUMPTEXT, .SignText ; TEXT_PEWTERCITY_SIGN

	def_object_events
	object_event 8, 15, SPRITE_ACE_TRAINER_F, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .CooltrainerFText, -1 ; TEXT_PEWTERCITY_COOLTRAINER_F
	object_event 17, 25, SPRITE_ACE_TRAINER_M, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .CooltrainerMText, -1 ; TEXT_PEWTERCITY_COOLTRAINER_M
	object_event 27, 17, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, .MuseumGuyScript, EVENT_HIDE_MUSEUM_GUY ; TEXT_PEWTERCITY_SUPER_NERD1
	object_event 26, 25, SPRITE_SUPER_NERD, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 2, -1, 0, OBJECTTYPE_SCRIPT, 0, .RepelGuyScript, -1 ; TEXT_PEWTERCITY_SUPER_NERD2
	object_event 35, 16, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, .GymGuyScript, EVENT_HIDE_GYM_GUY ; TEXT_PEWTERCITY_YOUNGSTER
	cuttree_event 26, 4, -1

	object_const_def
	const_skip 2
	const PEWTERCITY_MUSEUM_GUY
	const_skip 1
	const PEWTERCITY_GYM_GUY

.ResetMuseumTicket: ; Yellow charges for every visit
	clearevent EVENT_BOUGHT_MUSEUM_TICKET
	endcallback

; The guide leads along \2; the player first steps from beside him (\3 to \6 =
; from his left, right, above and below) onto the tile behind his first step.
.MuseumGuyScript:
	faceplayer
	opentext
	writetext .MuseumQuestionText
	yesorno
	iftrue_jumpopenedtext .FossilsText
	writetext .YouHaveToGoText
	waitbutton
	closetext
	playmusic MUSIC_SHOW_ME_AROUND
	readvar VAR_XCOORD
	ifequalfwd 26, .MuseumFromLeft
	ifequalfwd 28, .MuseumFromRight
	readvar VAR_YCOORD
	ifnotequal 16, .LeadToMuseum
	applymovement PLAYER, .AroundMuseumGuy
	sjumpfwd .LeadToMuseum
.MuseumFromLeft:
	applymovement PLAYER, .BehindFromLeft
	sjumpfwd .LeadToMuseum
.MuseumFromRight:
	applymovement PLAYER, .BehindFromRight
.LeadToMuseum:
	follow PEWTERCITY_MUSEUM_GUY, PLAYER
	applymovement PEWTERCITY_MUSEUM_GUY, .ToMuseum
	stopfollow
	turnobject PEWTERCITY_MUSEUM_GUY, UP
	special RestartMapMusic
	showtext .RightHereText
	applymovement PEWTERCITY_MUSEUM_GUY, .MuseumGuyLeaves
	disappear PEWTERCITY_MUSEUM_GUY
	moveobject PEWTERCITY_MUSEUM_GUY, 27, 17
	appear PEWTERCITY_MUSEUM_GUY
	end

.GymGuyScript:
	faceplayer
.GymGuyStops:
	checkevent EVENT_BEAT_BROCK
	iftrue DoNothingScript
	showtext .FollowMeText
	playmusic MUSIC_SHOW_ME_AROUND
	readvar VAR_XCOORD
	ifequalfwd 34, .GymFromLeft
	ifequalfwd 35, .GymFromBelow
	ifequalfwd 36, .GymFromBelowRight
	readvar VAR_YCOORD
	ifequalfwd 18, .GymFromFar
	applymovement PLAYER, .GymFromFarthest
	sjumpfwd .LeadToGym
.GymFromLeft:
	applymovement PLAYER, .AroundGymGuy
	sjumpfwd .LeadToGym
.GymFromBelow:
	applymovement PLAYER, .BehindFromBelow
	sjumpfwd .LeadToGym
.GymFromBelowRight:
	readvar VAR_YCOORD
	ifnotequal 17, .LeadToGym
	applyonemovement PLAYER, step_up
	sjumpfwd .LeadToGym
.GymFromFar:
	applymovement PLAYER, .GymFromFarMovement
.LeadToGym:
	follow PEWTERCITY_GYM_GUY, PLAYER
	applymovement PEWTERCITY_GYM_GUY, .ToGym
	stopfollow
	turnobject PEWTERCITY_GYM_GUY, LEFT
	special RestartMapMusic
	showtext .TakeOnBrockText
	applymovement PEWTERCITY_GYM_GUY, .GymGuyLeaves
	disappear PEWTERCITY_GYM_GUY
	moveobject PEWTERCITY_GYM_GUY, 35, 16
	appear PEWTERCITY_GYM_GUY
	end

.RepelGuyScript:
	faceplayer
	opentext
	writetext .WhatImDoingText
	yesorno
	iftrue_jumpopenedtext .HardWorkText
	jumpthisopenedtext

	text "I'm spraying REPEL"
	line "to keep POKéMON"
	cont "out of my garden!"
	done

.ToMuseum: ; from (27, 17); behind is (27, 18)
	steps up, 6
	steps left, 13
	steps up, 3
	step_end

.BehindFromLeft:
	step_down
	step_right
	step_end

.BehindFromRight:
	step_down
	step_left
	step_end

.AroundMuseumGuy:
	step_right
	steps down, 2
	step_left
	step_end

.MuseumGuyLeaves:
	step_left
	steps down, 4
	step_end

; Yellow's first step down would need the player on the ledge above him, so he
; steps left first; behind is (36, 16).
.ToGym: ; from (35, 16)
	step_left
	steps down, 2
	steps left, 14
	steps up, 5
	steps left, 11
	steps down, 5
	steps right, 3
	step_end

.AroundGymGuy:
	step_down
	steps right, 2
	step_up
	step_end

.BehindFromBelow:
	step_right
	step_up
	step_end

.GymFromFarMovement: ; from (37, 18)
	steps up, 2
	step_left
	step_end

.GymFromFarthest: ; from (37, 19)
	steps up, 3
	step_left
	step_end

.GymGuyLeaves:
	steps right, 5
	step_end

.CooltrainerFText:
	text "It's rumored that"
	line "CLEFAIRYs came"
	cont "from the moon!"
	para "They appeared"
	line "after MOON STONE"
	cont "fell on MT.MOON."
	done

.CooltrainerMText:
	text "There aren't many"
	line "serious POKéMON"
	cont "trainers here!"
	para "They're all like"
	line "BUG CATCHERs,"
	cont "but PEWTER GYM's"
	cont "BROCK is totally"
	cont "into it!"
	done

.MuseumQuestionText:
	text "Did you check out"
	line "the MUSEUM?"
	done

.FossilsText:
	text "Weren't those"
	line "fossils from MT."
	cont "MOON amazing?"
	done

.YouHaveToGoText:
	text "Really?"
	line "You absolutely"
	cont "have to go!"
	done

.RightHereText:
	text "It's right here!"
	line "You have to pay"
	cont "to get in, but"
	cont "it's worth it!"
	cont "See you around!"
	done

.WhatImDoingText:
	text "Psssst!"
	line "Do you know what"
	cont "I'm doing?"
	done

.HardWorkText:
	text "That's right!"
	line "It's hard work!"
	done

.FollowMeText:
	text "You're a trainer"
	line "right? BROCK's"
	cont "looking for new"
	cont "challengers!"
	cont "Follow me!"
	done

.TakeOnBrockText:
	text "If you have the"
	line "right stuff, go"
	cont "take on BROCK!"
	done

.TrainerTipsText:
	text "TRAINER TIPS"
	para "Any POKéMON that"
	line "takes part in"
	cont "battle, however"
	cont "short, earns EXP!"
	done

.PoliceNoticeSignText:
	text "NOTICE!"
	para "Thieves have been"
	line "stealing POKéMON"
	cont "fossils at MT."
	cont "MOON! Please call"
	cont "PEWTER POLICE"
	cont "with any info!"
	done

.MuseumSignText:
	text "PEWTER MUSEUM"
	line "OF SCIENCE"
	done

.GymSignText:
	text "PEWTER CITY"
	line "POKéMON GYM"
	cont "LEADER: BROCK"
	para "The Rock Solid"
	line "POKéMON Trainer!"
	done

.SignText:
	text "PEWTER CITY"
	line "A Stone Gray"
	cont "City"
	done
