BrunosRoom_MapScriptHeader:
	def_scene_scripts
	scene_script .WalkInScene, SCENE_BRUNOSROOM_WALK_IN
	scene_const SCENE_BRUNOSROOM_NOOP

	def_callbacks
	callback MAPCALLBACK_TILES, .ExitCallback

INCLUDE "data/maps/yellow_warps/BrunosRoom.asm"

	def_coord_events
	coord_event 4, 10, SCENE_BRUNOSROOM_NOOP, .DontRunAwayScript
	coord_event 5, 10, SCENE_BRUNOSROOM_NOOP, .DontRunAwayScript
	coord_event 4, 11, SCENE_BRUNOSROOM_NOOP, .DontRunAwayScript
	coord_event 5, 11, SCENE_BRUNOSROOM_NOOP, .DontRunAwayScript

	def_bg_events

	def_object_events
	object_event 5, 2, SPRITE_BRUNO, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, .BrunoScript, -1

.WalkInScene:
	elite4_walk_in up, 6, SCENE_BRUNOSROOM_NOOP

.ExitCallback:
	checkevent EVENT_BEAT_BRUNOS_ROOM_TRAINER_0
	iftruefwd .open
	changeblock 4, 0, BRUNOS_ROOM_EXIT_CLOSED
	endcallback
.open
	changeblock 4, 0, BRUNOS_ROOM_EXIT_OPEN
	endcallback

.DontRunAwayScript:
	showtext .DontRunAwayText
	applymovement PLAYER, .StepUp
	end

.StepUp:
	step_up
	step_end

.BrunoScript:
	faceplayer
	elite4_battle BRUNO, 1, EVENT_BEAT_BRUNOS_ROOM_TRAINER_0, .Bruno, 4, 0, BRUNOS_ROOM_EXIT_OPEN

.BrunoSeenText:
	text "I am BRUNO of"
	line "the ELITE FOUR!"

	para "Through rigorous"
	line "training, people"
	cont "and POKéMON can"
	cont "become stronger!"

	para "I've weight"
	line "trained with"
	cont "my POKéMON!"

	para "<PLAYER>!"

	para "We will grind you"
	line "down with our"
	cont "superior power!"

	para "Hoo hah!"
	done

.BrunoBeatenText:
	text "Why?"
	line "How could I lose?"
	done

.BrunoAfterText:
	text "My job is done!"
	line "Go face your next"
	cont "challenge!"
	done

.DontRunAwayText:
	text "Someone's voice:"
	line "Don't run away!"
	done
