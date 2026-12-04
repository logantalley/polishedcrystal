LoreleisRoom_MapScriptHeader:
	def_scene_scripts
	scene_script LoreleisRoomEntranceScene, SCENE_LORELEISROOM_DEFAULT
	scene_const SCENE_LORELEISROOM_NOOP

	def_callbacks
	callback MAPCALLBACK_TILES, LoreleisRoomExitBlockCallback

	def_warp_events
	warp_event  4, 11, INDIGO_PLATEAU_LOBBY, 3
	warp_event  5, 11, INDIGO_PLATEAU_LOBBY, 3
	warp_event  4,  0, BRUNOS_ROOM, 1
	warp_event  5,  0, BRUNOS_ROOM, 2

	def_coord_events
	coord_event  4, 10, SCENE_ALWAYS, LoreleisRoomDontRunAwayScript
	coord_event  5, 10, SCENE_ALWAYS, LoreleisRoomDontRunAwayScript

	def_bg_events

	def_object_events
	object_event  5,  2, SPRITE_LORELEI, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, LoreleisRoomLoreleiScript, -1

	object_const_def
	const LORELEISROOM_LORELEI

LoreleisRoomExitBlockCallback:
; Yellow's LoreleiShowOrHideExitBlock: the exit opens once Lorelei is beaten
	checkevent EVENT_BEAT_LORELEIS_ROOM_TRAINER_0
	iftruefwd .open
	changeblock 4, 0, $24
	endcallback

.open:
	changeblock 4, 0, $74
	endcallback

LoreleisRoomEntranceScene:
	sdefer .Script
	end

.Script:
; walk six steps into the room (once per challenge)
	setscene SCENE_LORELEISROOM_NOOP
	checkevent EVENT_AUTOWALKED_INTO_LORELEIS_ROOM
	iftruefwd .done
	setevent EVENT_AUTOWALKED_INTO_LORELEIS_ROOM
	applymovement PLAYER, EliteFourWalkIntoRoomMovement
.done:
	end

LoreleisRoomDontRunAwayScript:
	showtext LoreleisRoomLoreleiDontRunAwayText
	applyonemovement PLAYER, step_up
	end

LoreleisRoomLoreleiScript:
	checkevent EVENT_BEAT_LORELEIS_ROOM_TRAINER_0
	iftrue_jumptextfaceplayer .AfterText
	showtextfaceplayer .SeenText
	winlosstext .BeatenText, 0
	setlasttalked LORELEISROOM_LORELEI
	loadtrainer LORELEI, 1
	startbattle
	reloadmapafterbattle
	setevent EVENT_BEAT_LORELEIS_ROOM_TRAINER_0
	changeblock 4, 0, $74
	refreshmap
	jumptext .AfterText

.AfterText:
	text "You're better"
	line "than I thought!"
	cont "Go on ahead!"

	para "You only got a"
	line "taste of #mon"
	cont "League power!"
	done


.SeenText:
	text "Welcome to"
	line "#mon League!"

	para "I am Lorelei of"
	line "the Elite Four!"

	para "No one can best"
	line "me when it comes"
	cont "to icy #mon!"

	para "Freezing moves"
	line "are powerful!"

	para "Your #mon will"
	line "be at my mercy"
	cont "when they are"
	cont "frozen solid!"

	para "Hahaha!"
	line "Are you ready?"
	done


.BeatenText:
	text "How"
	line "dare you!"
	done

LoreleisRoomLoreleiDontRunAwayText:
	text "Someone's voice:"
	line "Don't run away!"
	done

EliteFourWalkIntoRoomMovement:
	step_up
	step_up
	step_up
	step_up
	step_up
	step_up
	step_end
