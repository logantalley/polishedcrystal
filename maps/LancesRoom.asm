LancesRoom_MapScriptHeader:
	def_scene_scripts
	scene_script .WalkInScene, SCENE_LANCESROOM_WALK_IN
	scene_const SCENE_LANCESROOM_NOOP

	def_callbacks
	callback MAPCALLBACK_TILES, .EntranceCallback

INCLUDE "data/maps/yellow_warps/LancesRoom.asm"

	def_coord_events
	coord_event  5,  1, SCENE_ALWAYS, .BesideLanceScript
	coord_event  6,  2, SCENE_ALWAYS, .BesideLanceScript
	coord_event  5, 11, SCENE_ALWAYS, .LockEntranceScript
	coord_event  6, 11, SCENE_ALWAYS, .LockEntranceScript

	def_bg_events

	def_object_events
	object_event 6, 1, SPRITE_LANCE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, .LanceScript, -1

	object_const_def
	const LANCESROOM_LANCE

; From the stairs at (24,16), down the hallway to Lance (Yellow's joypad list, played last-first).
.WalkInScene:
	sdefer .WalkIn
	end

.WalkIn:
	applymovement PLAYER, .WalkToLance
	setscene SCENE_LANCESROOM_NOOP
	end

.WalkToLance:
rept 6
	step_left
endr
rept 7
	step_down
endr
rept 12
	step_left
endr
rept 13
	step_up
endr
	step_end

.EntranceCallback:
	checkevent EVENT_LANCES_ROOM_LOCK_DOOR
	iftruefwd .locked
	changeblock 4, 12, $31
	changeblock 6, 12, $32
	endcallback
.locked
	changeblock 4, 12, $72
	changeblock 6, 12, $73
	endcallback

.LockEntranceScript:
	checkevent EVENT_LANCES_ROOM_LOCK_DOOR
	iftruefwd .done
	setevent EVENT_LANCES_ROOM_LOCK_DOOR
	playsound SFX_ENTER_DOOR
	changeblock 4, 12, $72
	changeblock 6, 12, $73
	refreshmap
.done
	end

.BesideLanceScript: ; a coord event: faceplayer needs a talked-to object
	checkevent EVENT_BEAT_LANCE
	iffalsefwd .BesideLance
	end

.BesideLance:
	faceobject LANCESROOM_LANCE, PLAYER
	sjumpfwd .LanceBattle

.LanceScript:
	faceplayer
.LanceBattle:
	elite4_battle CHAMPION, LANCE, EVENT_BEAT_LANCE, .Lance
.LanceSeenText:
	text "Ah! I heard about"
	line "you, <PLAYER>!"

	para "I lead the ELITE"
	line "FOUR! You can"
	cont "call me LANCE the"
	cont "dragon trainer!"

	para "You know that"
	line "dragons are"
	cont "mythical POKéMON!"

	para "They're hard to"
	line "catch and raise,"
	cont "but their powers"
	cont "are superior!"

	para "They're virtually"
	line "indestructible!"

	para "Well, are you"
	line "ready to lose?"

	para "Your LEAGUE"
	line "challenge ends"
	cont "with me, <PLAYER>!"
	done

.LanceBeatenText:
	text "That's it!"

	para "I hate to admit"
	line "it, but you are a"
	cont "POKéMON master!"
	done

.LanceAfterText:
	text "I still can't"
	line "believe my"
	cont "dragons lost to"
	cont "you, <PLAYER>!"

	para "You are now the"
	line "POKéMON LEAGUE"
	cont "champion!"

	para "...Or, you would"
	line "have been, but"
	cont "you have one more"
	cont "challenge ahead."

	para "You have to face"
	line "another trainer!"
	cont "His name is..."

	para "<RIVAL>!"
	line "He beat the ELITE"
	cont "FOUR before you!"

	para "He is the real"
	line "POKéMON LEAGUE"
	cont "champion!"
	done
