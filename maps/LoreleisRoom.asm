LoreleisRoom_MapScriptHeader:
	def_scene_scripts
	scene_script .WalkInScene, SCENE_LORELEISROOM_WALK_IN
	scene_const SCENE_LORELEISROOM_NOOP

	def_callbacks
	callback MAPCALLBACK_TILES, .ExitCallback

INCLUDE "data/maps/yellow_warps/LoreleisRoom.asm"

	def_coord_events
	coord_event 4, 10, SCENE_LORELEISROOM_NOOP, .DontRunAwayScript
	coord_event 5, 10, SCENE_LORELEISROOM_NOOP, .DontRunAwayScript
	coord_event 4, 11, SCENE_LORELEISROOM_NOOP, .DontRunAwayScript
	coord_event 5, 11, SCENE_LORELEISROOM_NOOP, .DontRunAwayScript

	def_bg_events

	def_object_events
	object_event 5, 2, SPRITE_LORELEI, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, .LoreleiScript, -1

.WalkInScene:
	elite4_walk_in up, 6, SCENE_LORELEISROOM_NOOP

.ExitCallback:
	checkevent EVENT_BEAT_LORELEIS_ROOM_TRAINER_0
	iftruefwd .open
	changeblock 4, 0, LORELEIS_ROOM_EXIT_CLOSED
	endcallback
.open
	changeblock 4, 0, LORELEIS_ROOM_EXIT_OPEN
	endcallback

.DontRunAwayScript:
	showtext .DontRunAwayText
	applymovement PLAYER, .StepUp
	end

.StepUp:
	step_up
	step_end

.LoreleiScript:
	faceplayer
	elite4_battle LORELEI, 1, EVENT_BEAT_LORELEIS_ROOM_TRAINER_0, .Lorelei, 4, 0, LORELEIS_ROOM_EXIT_OPEN

.LoreleiSeenText:
	text "Welcome to"
	line "POKéMON LEAGUE!"

	para "I am LORELEI of"
	line "the ELITE FOUR!"

	para "No one can best"
	line "me when it comes"
	cont "to icy POKéMON!"

	para "Freezing moves"
	line "are powerful!"

	para "Your POKéMON will"
	line "be at my mercy"
	cont "when they are"
	cont "frozen solid!"

	para "Hahaha!"
	line "Are you ready?"
	done

.LoreleiBeatenText:
	text "How"
	line "dare you!"
	done

.LoreleiAfterText:
	text "You're better"
	line "than I thought!"
	cont "Go on ahead!"

	para "You only got a"
	line "taste of POKéMON"
	cont "LEAGUE power!"
	done

.DontRunAwayText:
	text "Someone's voice:"
	line "Don't run away!"
	done
