PalletTown_MapScriptHeader:
	def_scene_scripts
	scene_script DoNothingScript, SCENE_PALLETTOWN_OAK_STOPS_YOU
	scene_script DoNothingScript, SCENE_PALLETTOWN_NOOP

	def_callbacks
	callback MAPCALLBACK_NEWMAP, PalletTownProgressCallback

INCLUDE "data/maps/yellow_warps/PalletTown.asm"

	def_coord_events
	coord_event 10,  0, SCENE_PALLETTOWN_OAK_STOPS_YOU, PalletTownOakStopsYouScript
	coord_event 11,  0, SCENE_PALLETTOWN_OAK_STOPS_YOU, PalletTownOakStopsYouScript

	def_bg_events
	bg_event 13, 13, BGEVENT_JUMPTEXT, PalletTownOakslabSignText
	bg_event  7,  9, BGEVENT_JUMPTEXT, PalletTownSignText
	bg_event  3,  5, BGEVENT_JUMPTEXT, PalletTownPlayershouseSignText
	bg_event 11,  5, BGEVENT_JUMPTEXT, PalletTownRivalshouseSignText

	def_object_events
	object_event 10, 4, SPRITE_OAK, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, PalletTownOakWhewText, EVENT_HIDE_PALLET_TOWN_OAK
	object_event 3, 8, SPRITE_LASS, SPRITEMOVEDATA_WANDER, 2, 2, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, PalletTownGirlText, -1
	object_event 11, 14, SPRITE_FISHER, SPRITEMOVEDATA_WANDER, 2, 2, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, PalletTownFisherText, -1

	object_const_def
	const PALLETTOWN_OAK

PalletTownProgressCallback:
	checkevent EVENT_GOT_POKEBALLS_FROM_OAK
	iffalsefwd .daisy
	setevent EVENT_PALLET_AFTER_GETTING_POKEBALLS
.daisy
	checkevent EVENT_GOT_TOWN_MAP
	iffalsefwd .done
	setevent EVENT_HIDE_DAISY_SITTING
	clearevent EVENT_HIDE_DAISY_WALKING
.done
	endcallback

; Oak catches a wild Pikachu in PC's catch tutorial, as in Gen 1.
PalletTownOakStopsYouScript:
	playmusic MUSIC_PROF_OAK
	showtext PalletTownOakHeyWaitText
	turnobject PLAYER, DOWN
	showemote EMOTE_SHOCK, PLAYER, 15
	appear PALLETTOWN_OAK
	readvar VAR_XCOORD
	ifequalfwd 10, .left
	applymovement PALLETTOWN_OAK, PalletTownOakToRightExitMovement
	turnobject PALLETTOWN_OAK, LEFT
	sjumpfwd .catch
.left
	applymovement PALLETTOWN_OAK, PalletTownOakToLeftExitMovement
	turnobject PALLETTOWN_OAK, RIGHT
.catch
	showtext PalletTownOakThatWasCloseText
	scall PalletTownCatchPikachuScript
	playmusic MUSIC_PROF_OAK ; the tutorial's reload silences the map
	showtext PalletTownOakWhewText
	turnobject PALLETTOWN_OAK, UP
	showtext PalletTownOakComeWithMeText
	readvar VAR_XCOORD
	ifequalfwd 10, .walk
	applyonemovement PALLETTOWN_OAK, step_left
	applyonemovement PLAYER, step_left
.walk
	follow PALLETTOWN_OAK, PLAYER
	applymovement PALLETTOWN_OAK, PalletTownOakWalkToLabMovement
	stopfollow
	disappear PALLETTOWN_OAK
	setevent EVENT_OAK_APPEARED_IN_PALLET
	setscene SCENE_PALLETTOWN_NOOP
	setmapscene OAKS_LAB, SCENE_OAKSLAB_OAK_ENTERS
	warpfacing UP, OAKS_LAB, 5, 11
	end

PalletTownCatchPikachuScript: ; Oak's catch, as a tutorial battle
	loadwildmon PIKACHU, 5
	catchtutorial BATTLETYPE_TUTORIAL
	end

PalletTownOakToLeftExitMovement:
	step_up
	step_up
	step_up
	step_end

PalletTownOakToRightExitMovement:
	step_up
	step_up
	step_right
	step_up
	step_end

PalletTownOakWalkToLabMovement: ; Yellow's RLEList_ProfOakWalkToLab, ending at the lab door
	step_down
	step_down
	step_down
	step_down
	step_down
	step_down
	step_left
	step_down
	step_down
	step_down
	step_down
	step_down
	step_right
	step_right
	step_right
	step_up
	step_end

PalletTownOakHeyWaitText:
	text "OAK: Hey! Wait!"
	line "Don't go out!"
	done

PalletTownOakThatWasCloseText:
	text "OAK: That was"
	line "close!"
	para "Wild POKéMON live"
	line "in tall grass!"
	done

PalletTownOakWhewText:
	text "OAK: Whew..."
	done

PalletTownOakComeWithMeText:
	text "OAK: A POKéMON can"
	line "appear anytime in"
	cont "tall grass."
	para "You need your own"
	line "POKéMON for your"
	cont "protection."
	cont "I know!"
	para "Here, come with"
	line "me!"
	done

PalletTownGirlText:
	text "I'm raising"
	line "POKéMON too!"
	para "When they get"
	line "strong, they can"
	cont "protect me!"
	done

PalletTownFisherText:
	text "Technology is"
	line "incredible!"
	para "You can now store"
	line "and recall items"
	cont "and POKéMON as"
	cont "data via PC!"
	done

PalletTownOakslabSignText:
	text "OAK POKéMON"
	line "RESEARCH LAB"
	done

PalletTownSignText:
	text "PALLET TOWN"
	line "Shades of your"
	cont "journey await!"
	done

PalletTownPlayershouseSignText:
	text "<PLAYER>'s house "
	done

PalletTownRivalshouseSignText:
	text "<RIVAL>'s house "
	done
