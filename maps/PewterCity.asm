PewterCity_MapScriptHeader:
	def_scene_scripts
	scene_script PewterCityNoopScene ; SCENE_PEWTERCITY_DEFAULT
	scene_script PewterCityNoopScene ; SCENE_PEWTERCITY_NOOP

	def_callbacks
	callback MAPCALLBACK_TILES, PewterCityCutTreeCallback
	callback MAPCALLBACK_NEWMAP, PewterCityFlyPoint

	def_warp_events
	warp_event 14,  7, MUSEUM_1F, 1
	warp_event 19,  5, MUSEUM_1F, 3
	warp_event 16, 17, PEWTER_GYM, 1
	warp_event 29, 13, PEWTER_NIDORAN_HOUSE, 1
	warp_event 23, 17, PEWTER_MART, 1
	warp_event  7, 29, PEWTER_SPEECH_HOUSE, 1
	warp_event 13, 25, PEWTER_POKECENTER, 1

	def_coord_events
	; Yellow PewterCityCheckPlayerLeavingEastScript: until you beat Brock
	coord_event 35, 17, SCENE_PEWTERCITY_DEFAULT, PewterCityGymGuyStopsPlayerScript
	coord_event 36, 17, SCENE_PEWTERCITY_DEFAULT, PewterCityGymGuyStopsPlayerScript
	coord_event 37, 18, SCENE_PEWTERCITY_DEFAULT, PewterCityGymGuyStopsPlayerScript
	coord_event 37, 19, SCENE_PEWTERCITY_DEFAULT, PewterCityGymGuyStopsPlayerScript

	def_bg_events
	bg_event 19, 29, BGEVENT_JUMPTEXT, PewterCityTrainerTipsText
	bg_event 33, 19, BGEVENT_JUMPTEXT, PewterCityPoliceNoticeSignText
	bg_event 24, 17, BGEVENT_JUMPSTD, martsign
	bg_event 14, 25, BGEVENT_JUMPSTD, pokecentersign
	bg_event 15,  9, BGEVENT_JUMPTEXT, PewterCityMuseumSignText
	bg_event 11, 17, BGEVENT_JUMPTEXT, PewterCityGymSignText
	bg_event 25, 23, BGEVENT_JUMPTEXT, PewterCitySignText

	def_object_events
	object_event  8, 15, SPRITE_LASS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, PewterCityCooltrainerFText, -1
	object_event 17, 25, SPRITE_ACE_TRAINER_M, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, PewterCityCooltrainerMText, -1
	object_event 27, 17, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, PewterCitySuperNerd1Script, EVENT_TOGGLE_MUSEUM_GUY
	object_event 26, 25, SPRITE_SUPER_NERD, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 1, -1, 0, OBJECTTYPE_SCRIPT, 0, PewterCitySuperNerd2Script, -1
	object_event 35, 16, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, PewterCityYoungsterScript, EVENT_TOGGLE_GYM_GUY
	cuttree_event 26,  4, -1

	object_const_def
	const PEWTERCITY_COOLTRAINER_F
	const PEWTERCITY_COOLTRAINER_M
	const PEWTERCITY_SUPER_NERD1
	const PEWTERCITY_SUPER_NERD2
	const PEWTERCITY_YOUNGSTER
	const PEWTERCITY_CUT_TREE1

PewterCityNoopScene:
	end

PewterCityFlyPoint:
	setflag ENGINE_FLYPOINT_PEWTER
	; Yellow PewterCityDefaultScript: leaving the museum resets its ticket
	setmapscene MUSEUM_1F, SCENE_MUSEUM1F_TICKET
	clearevent EVENT_BOUGHT_MUSEUM_TICKET
	endcallback

PewterCitySuperNerd1Script:
	faceplayer
	opentext
	writetext PewterCitySuperNerd1DidYouCheckOutMuseumText
	yesorno
	iffalsefwd .show_museum
	jumpopenedtext PewterCitySuperNerd1WerentThoseFossilsAmazingText

.show_museum
	writetext PewterCitySuperNerd1YouHaveToGoText
	waitbutton
	closetext
	; Yellow PewterMovementScript_WalkToMuseum: he leads you up to the museum
	playmusic MUSIC_MUSEUM_GUY_RBY
	readvar VAR_FACING
	ifequalfwd UP, .player_below
	ifequalfwd LEFT, .player_right
	ifequalfwd RIGHT, .player_left
	; player above him: walk round to his right side first
	applymovement PLAYER, PewterCityPlayerAroundMuseumGuyMovement
.player_right
	applyonemovement PEWTERCITY_SUPER_NERD1, step_up
	applyonemovement PLAYER, step_left
	sjumpfwd .lead
.player_left
	applyonemovement PEWTERCITY_SUPER_NERD1, step_up
	applyonemovement PLAYER, step_right
	sjumpfwd .lead
.player_below
	applyonemovement PEWTERCITY_SUPER_NERD1, step_up
	applyonemovement PLAYER, step_up
.lead
	follow PEWTERCITY_SUPER_NERD1, PLAYER
	applymovement PEWTERCITY_SUPER_NERD1, PewterCityMuseumGuyLeadsMovement
	stopfollow
	applyonemovement PEWTERCITY_SUPER_NERD1, step_left
	applyonemovement PLAYER, step_up
	turnobject PLAYER, LEFT
	turnobject PEWTERCITY_SUPER_NERD1, RIGHT
	special RestartMapMusic
	showtext PewterCitySuperNerd1ItsRightHereText
	applymovement PEWTERCITY_SUPER_NERD1, PewterCityMuseumGuyExitMovement
	disappear PEWTERCITY_SUPER_NERD1
	moveobject PEWTERCITY_SUPER_NERD1, 27, 17
	appear PEWTERCITY_SUPER_NERD1
	end

PewterCitySuperNerd2Script:
	faceplayer
	opentext
	writetext PewterCitySuperNerd2DoYouKnowWhatImDoingText
	yesorno
	iffalsefwd .no
	jumpopenedtext PewterCitySuperNerd2ThatsRightText

.no
	jumpopenedtext PewterCitySuperNerd2ImSprayingRepelText

PewterCityGymGuyStopsPlayerScript:
	checkevent EVENT_BEAT_BROCK
	iftruefwd .done
	turnobject PEWTERCITY_YOUNGSTER, DOWN
	; Yellow PewterGymGuyCoords: get in place below him
	readvar VAR_XCOORD
	ifequalfwd 35, PewterCityYoungsterLeadsScript
	ifequalfwd 36, .from_36_17
	readvar VAR_YCOORD
	ifequalfwd 18, .from_37_18
	applymovement PLAYER, PewterCityPlayerFrom37_19Movement
	sjumpfwd PewterCityYoungsterLeadsScript
.from_37_18
	applymovement PLAYER, PewterCityPlayerFrom37_18Movement
	sjumpfwd PewterCityYoungsterLeadsScript
.from_36_17
	applyonemovement PLAYER, step_left
	sjumpfwd PewterCityYoungsterLeadsScript
.done
	end

PewterCityYoungsterScript:
	faceplayer
	readvar VAR_FACING
	ifequalfwd UP, PewterCityYoungsterLeadsScript
	ifequalfwd LEFT, .player_right
	; player on his left
	applymovement PLAYER, PewterCityPlayerFromLeftOfGymGuyMovement
	sjumpfwd PewterCityYoungsterLeadsScript
.player_right
	applymovement PLAYER, PewterCityPlayerFromRightOfGymGuyMovement
	; fallthrough

PewterCityYoungsterLeadsScript:
	turnobject PLAYER, UP
	turnobject PEWTERCITY_YOUNGSTER, DOWN
	showtext PewterCityYoungsterYoureATrainerFollowMeText
	; Yellow PewterMovementScript_WalkToGym: he takes you round to the gym
	playmusic MUSIC_MUSEUM_GUY_RBY
	applyonemovement PEWTERCITY_YOUNGSTER, step_left
	applyonemovement PLAYER, step_up
	follow PEWTERCITY_YOUNGSTER, PLAYER
	applymovement PEWTERCITY_YOUNGSTER, PewterCityGymGuyLeadsMovement
	stopfollow
	turnobject PLAYER, RIGHT
	turnobject PEWTERCITY_YOUNGSTER, LEFT
	special RestartMapMusic
	showtext PewterCityYoungsterGoTakeOnBrockText
	applymovement PEWTERCITY_YOUNGSTER, PewterCityGymGuyExitMovement
	disappear PEWTERCITY_YOUNGSTER
	moveobject PEWTERCITY_YOUNGSTER, 35, 16
	appear PEWTERCITY_YOUNGSTER
	end

PewterCityPlayerAroundMuseumGuyMovement:
	step_right
	step_down
	turn_head_left
	step_end

PewterCityMuseumGuyLeadsMovement:
	step_up
	step_up
	step_up
	step_up
	step_up
	step_left
	step_left
	step_left
	step_left
	step_left
	step_left
	step_left
	step_left
	step_left
	step_left
	step_left
	step_left
	step_left
	step_up
	step_up
	step_up
	step_end

PewterCityMuseumGuyExitMovement:
	step_down
	step_down
	step_down
	step_down
	step_end

PewterCityPlayerFrom37_18Movement:
	step_left
	step_up
	step_left
	step_end

PewterCityPlayerFrom37_19Movement:
	step_left
	step_up
	step_up
	step_left
	step_end

PewterCityPlayerFromLeftOfGymGuyMovement:
	step_down
	step_right
	step_end

PewterCityPlayerFromRightOfGymGuyMovement:
	step_down
	step_left
	step_end

; from (34,16): Yellow's RLEList_PewterGymGuy after his first step left
PewterCityGymGuyLeadsMovement:
	step_down
	step_down
rept 14
	step_left
endr
	step_up
	step_up
	step_up
	step_up
	step_up
rept 11
	step_left
endr
	step_down
	step_down
	step_down
	step_down
	step_down
	step_right
	step_right
	step_right
	step_end

PewterCityGymGuyExitMovement:
rept 5
	step_right
endr
	step_end

PewterCityCooltrainerFText:
	text "It's rumored that"
	line "CLEFAIRYs came"
	cont "from the moon!"

	para "They appeared "
	line "after Moon Stone"
	cont "fell on Mt.Moon."
	done

PewterCityCooltrainerMText:
	text "There aren't many"
	line "serious #mon"
	cont "trainers here!"

	para "They're all like"
	line "Bug CATCHERs,"
	cont "but Pewter Gym's"
	cont "Brock is totally"
	cont "into it!"
	done

PewterCitySuperNerd1DidYouCheckOutMuseumText:
	text "Did you check out"
	line "the Museum?"
	done

PewterCitySuperNerd2DoYouKnowWhatImDoingText:
	text "Psssst!"
	line "Do you know what"
	cont "I'm doing?"
	done

PewterCityYoungsterYoureATrainerFollowMeText:
	text "You're a trainer"
	line "right? Brock's"
	cont "looking for new"
	cont "challengers!"
	cont "Follow me!"
	done

PewterCityTrainerTipsText:
	text "Trainer Tips"

	para "Any #mon that"
	line "takes part in"
	cont "battle, however"
	cont "short, earns EXP!"
	done

PewterCityPoliceNoticeSignText:
	text "Notice!"

	para "Thieves have been"
	line "stealing #mon"
	cont "fossils at Mt."
	cont "Moon! Please call"
	cont "Pewter Police"
	cont "with any info!"
	done

PewterCityMuseumSignText:
	text "Pewter Museum"
	line "Of Science"
	done

PewterCityGymSignText:
	text "Pewter City"
	line "#mon Gym"
	cont "Leader: Brock"

	para "The Rock Solid"
	line "#mon Trainer!"
	done

PewterCitySignText:
	text "Pewter City"
	line "A Stone Gray"
	cont "City"
	done

PewterCitySuperNerd1WerentThoseFossilsAmazingText:
	text "Weren't those"
	line "fossils from Mt."
	cont "Moon amazing?"
	done

PewterCitySuperNerd1YouHaveToGoText:
	text "Really?"
	line "You absolutely"
	cont "have to go!"
	done

PewterCitySuperNerd1ItsRightHereText:
	text "It's right here!"
	line "You have to pay"
	cont "to get in, but"
	cont "it's worth it!"
	cont "See you around!"
	done

PewterCitySuperNerd2ThatsRightText:
	text "That's right!"
	line "It's hard work!"
	done

PewterCitySuperNerd2ImSprayingRepelText:
	text "I'm spraying Repel"
	line "to keep #mon"
	cont "out of my garden!"
	done

PewterCityYoungsterGoTakeOnBrockText:
	text "If you have the"
	line "right stuff, go"
	cont "take on Brock!"
	done

PewterCityCutTreeCallback:
	; Yellow swaps the cut tree's block; PC puts a cut tree object on the cut block
	changeblock 26,  4, $6f
	endcallback
