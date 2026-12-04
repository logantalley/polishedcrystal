SSAnne2F_MapScriptHeader:
	def_scene_scripts
	scene_const SCENE_SSANNE2F_RIVAL
	scene_const SCENE_SSANNE2F_NOOP

	def_callbacks

	def_warp_events
	warp_event  9, 11, SS_ANNE_2F_ROOMS, 1
	warp_event 13, 11, SS_ANNE_2F_ROOMS, 3
	warp_event 17, 11, SS_ANNE_2F_ROOMS, 5
	warp_event 21, 11, SS_ANNE_2F_ROOMS, 7
	warp_event 25, 11, SS_ANNE_2F_ROOMS, 9
	warp_event 29, 11, SS_ANNE_2F_ROOMS, 11
	warp_event  2,  4, SS_ANNE_1F, 9
	warp_event  2, 12, SS_ANNE_3F, 2
	warp_event 36,  4, SS_ANNE_CAPTAINS_ROOM, 1

	def_coord_events
	coord_event 36,  8, SCENE_SSANNE2F_RIVAL, SSAnne2FRivalTrigger
	coord_event 37,  8, SCENE_SSANNE2F_RIVAL, SSAnne2FRivalTrigger

	def_bg_events

	def_object_events
	object_event  3,  7, SPRITE_GENTLEMAN, SPRITEMOVEDATA_WALK_UP_DOWN, 1, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, SSAnne2FWaiterText, -1
	object_event 36,  4, SPRITE_BLUE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, SSAnne2FRivalScript, EVENT_TOGGLE_SS_ANNE_2F_RIVAL

	object_const_def
	const SSANNE2F_WAITER
	const SSANNE2F_RIVAL

SSAnne2FRivalTrigger:
	playmusic MUSIC_LOOK_RIVAL_RBY
	appear SSANNE2F_RIVAL
	; hidden again on a loss, as in Yellow
	setevent EVENT_TOGGLE_SS_ANNE_2F_RIVAL
	readvar VAR_XCOORD
	ifequalfwd 37, .right
	applymovement SSANNE2F_RIVAL, SSAnne2FRivalDown3Movement
	turnobject PLAYER, UP
	sjumpfwd .battle

.right
	applymovement SSANNE2F_RIVAL, SSAnne2FRivalDown4Movement
	turnobject SSANNE2F_RIVAL, RIGHT
	turnobject PLAYER, LEFT
.battle
	showtext SSAnne2FRivalText
	winlosstext SSAnne2FRivalDefeatedText, SSAnne2FRivalVictoryText
	loadtrainer BLUE_RIVAL2, RIVAL2_SS_ANNE
	startbattle
	reloadmapafterbattle
	showtext SSAnne2FRivalCutMasterText
	playmusic MUSIC_LOOK_RIVAL_ALT_START_RBY
	readvar VAR_XCOORD
	ifequalfwd 37, .exit_down
	applymovement SSANNE2F_RIVAL, SSAnne2FRivalWalkAroundMovement
	sjumpfwd .exited

.exit_down
	applymovement SSANNE2F_RIVAL, SSAnne2FRivalDown4Movement
.exited
	disappear SSANNE2F_RIVAL
	setscene SCENE_SSANNE2F_NOOP
	special RestartMapMusic
	end

SSAnne2FRivalScript:
	faceplayer
	jumptext SSAnne2FRivalCutMasterText

SSAnne2FRivalWalkAroundMovement:
	step_right
	step_down
SSAnne2FRivalDown4Movement:
	step_down
SSAnne2FRivalDown3Movement:
	step_down
	step_down
	step_down
	step_end

SSAnne2FWaiterText:
	text "This ship, she is"
	line "a luxury liner"
	cont "for trainers!"

	para "At every port, we"
	line "hold parties with"
	cont "invited trainers!"
	done

SSAnne2FRivalText:
	text "<RIVAL>: Bonjour!"
	line "<PLAYER>!"

	para "Imagine seeing"
	line "you here!"

	para "<PLAYER>, were you"
	line "really invited?"

	para "So how's your"
	line "#Dex coming?"

	para "I already caught"
	line "40 kinds, pal!"

	para "Different kinds"
	line "are everywhere!"

	para "Crawl around in"
	line "grassy areas!"
	done

SSAnne2FRivalDefeatedText:
	text "Humph!"

	para "At least you're"
	line "raising your"
	cont "#mon!"
	prompt

SSAnne2FRivalVictoryText:
	text "<PLAYER>! What are"
	line "you, seasick?"

	para "You should shape"
	line "up, pal!"
	done

SSAnne2FRivalCutMasterText:
	text "<RIVAL>: I heard"
	line "there was a Cut"
	cont "master on board."

	para "But, he was just a"
	line "seasick, old man!"

	para "But, Cut itself is"
	line "really useful!"

	para "You should go see"
	line "him! Smell ya!"
	done
