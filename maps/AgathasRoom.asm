AgathasRoom_MapScriptHeader:
	def_scene_scripts
	scene_script .WalkInScene, SCENE_AGATHASROOM_WALK_IN
	scene_const SCENE_AGATHASROOM_NOOP

	def_callbacks
	callback MAPCALLBACK_TILES, .ExitCallback

INCLUDE "data/maps/yellow_warps/AgathasRoom.asm"

	def_coord_events
	coord_event 4, 10, SCENE_AGATHASROOM_NOOP, .DontRunAwayScript
	coord_event 5, 10, SCENE_AGATHASROOM_NOOP, .DontRunAwayScript
	coord_event 4, 11, SCENE_AGATHASROOM_NOOP, .DontRunAwayScript
	coord_event 5, 11, SCENE_AGATHASROOM_NOOP, .DontRunAwayScript

	def_bg_events

	def_object_events
	object_event 5, 2, SPRITE_AGATHA, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, .AgathaScript, -1

.WalkInScene:
	elite4_walk_in up, 6, SCENE_AGATHASROOM_NOOP

.ExitCallback:
	checkevent EVENT_BEAT_AGATHAS_ROOM_TRAINER_0
	iftruefwd .open
	changeblock 4, 0, AGATHAS_ROOM_EXIT_CLOSED
	endcallback
.open
	changeblock 4, 0, AGATHAS_ROOM_EXIT_OPEN
	endcallback

.DontRunAwayScript:
	showtext .DontRunAwayText
	applymovement PLAYER, .StepUp
	end

.StepUp:
	step_up
	step_end

.AgathaScript:
	faceplayer
	elite4_battle AGATHA, 1, EVENT_BEAT_AGATHAS_ROOM_TRAINER_0, .Agatha, 4, 0, AGATHAS_ROOM_EXIT_OPEN

.AgathaSeenText:
	text "I am AGATHA of"
	line "the ELITE FOUR!"

	para "OAK's taken a lot"
	line "of interest in"
	cont "you, child!"

	para "That old duff was"
	line "once tough and"
	cont "handsome! That"
	cont "was decades ago!"

	para "Now he just wants"
	line "to fiddle with"
	cont "his POKéDEX! He's"
	cont "wrong! POKéMON"
	cont "are for fighting!"

	para "<PLAYER>! I'll show"
	line "you how a real"
	cont "trainer fights!"
	done

.AgathaBeatenText:
	text "Woo-hoo!"
	line "You're something"
	cont "special, child!"
	done

.AgathaAfterText:
	text "You win! I see"
	line "what the old duff"
	cont "sees in you now!"

	para "I have nothing"
	line "else to say! Run"
	cont "along now, child!"
	done

.DontRunAwayText:
	text "Someone's voice:"
	line "Don't run away!"
	done
