LancesRoom_MapScriptHeader:
	def_scene_scripts
	scene_script LancesRoomWalkToLanceScene, SCENE_LANCESROOM_DEFAULT
	scene_const SCENE_LANCESROOM_NOOP

	def_callbacks
	callback MAPCALLBACK_TILES, LancesRoomEntranceBlocksCallback

	def_warp_events
	warp_event 24, 16, AGATHAS_ROOM, 3
	warp_event  5,  0, CHAMPIONS_ROOM, 1
	warp_event  6,  0, CHAMPIONS_ROOM, 1

	def_coord_events
	coord_event  5,  1, SCENE_ALWAYS, LancesRoomApproachLanceScript
	coord_event  6,  2, SCENE_ALWAYS, LancesRoomApproachLanceScript
	coord_event  5, 11, SCENE_ALWAYS, LancesRoomLockDoorScript
	coord_event  6, 11, SCENE_ALWAYS, LancesRoomLockDoorScript

	def_bg_events

	def_object_events
	object_event  6,  1, SPRITE_LANCE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, LancesRoomLanceScript, -1

	object_const_def
	const LANCESROOM_LANCE

LancesRoomEntranceBlocksCallback:
; Yellow's LanceShowOrHideEntranceBlocks
	checkevent EVENT_LANCES_ROOM_LOCK_DOOR
	iftruefwd .closed
	changeblock 4, 12, $31
	changeblock 6, 12, $32
	endcallback

.closed:
	changeblock 4, 12, $72
	changeblock 6, 12, $73
	endcallback

LancesRoomWalkToLanceScene:
	sdefer .Script
	end

.Script:
; Yellow's WalkToLance: from the stairs down the hallway to Lance's room
	setscene SCENE_LANCESROOM_NOOP
	checkevent EVENT_BEAT_LANCE
	iftruefwd .done
	applymovement PLAYER, .WalkToLanceMovement
.done:
	end

.WalkToLanceMovement:
rept 13
	step_up
endr
rept 12
	step_left
endr
rept 7
	step_down
endr
rept 6
	step_left
endr
	step_end

LancesRoomLockDoorScript:
	checkevent EVENT_LANCES_ROOM_LOCK_DOOR
	iftruefwd .done
	setevent EVENT_LANCES_ROOM_LOCK_DOOR
	playsound SFX_ENTER_DOOR
	changeblock 4, 12, $72
	changeblock 6, 12, $73
	refreshmap
.done:
	end

LancesRoomApproachLanceScript:
	checkevent EVENT_BEAT_LANCE
	iftrue LancesRoomLockDoorScript.done
LancesRoomLanceScript:
	checkevent EVENT_BEAT_LANCES_ROOM_TRAINER_0
	iftrue_jumptextfaceplayer .AfterText
	showtextfaceplayer .SeenText
	winlosstext .BeatenText, 0
	setlasttalked LANCESROOM_LANCE
	loadtrainer CHAMPION, 1
	startbattle
	reloadmapafterbattle
	setevent EVENT_BEAT_LANCES_ROOM_TRAINER_0
	setevent EVENT_BEAT_LANCE
	jumptext .AfterText

.AfterText:
	text "I still can't"
	line "believe my"
	cont "dragons lost to"
	cont "you, <PLAYER>!"

	para "You are now the"
	line "#mon League"
	cont "champion!"

	para "...Or, you would"
	line "have been, but"
	cont "you have one more"
	cont "challenge ahead."

	para "You have to face"
	line "another trainer!"
	cont "His name is..."

	para "<RIVAL>!"
	line "He beat the Elite"
	cont "Four before you!"

	para "He is the real"
	line "#mon League"
	cont "champion!"
	done

.SeenText:
	text "Ah! I heard about"
	line "you, <PLAYER>!"

	para "I lead the Elite"
	line "Four! You can"
	cont "call me Lance the"
	cont "dragon trainer!"

	para "You know that"
	line "dragons are"
	cont "mythical #mon!"

	para "They're hard to"
	line "catch and raise,"
	cont "but their powers"
	cont "are superior!"

	para "They're virtually"
	line "indestructible!"

	para "Well, are you"
	line "ready to lose?"

	para "Your League"
	line "challenge ends"
	cont "with me, <PLAYER>!"
	done

.BeatenText:
	text "That's it!"

	para "I hate to admit"
	line "it, but you are a"
	cont "#mon master!"
	done
