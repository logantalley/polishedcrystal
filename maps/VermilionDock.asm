VermilionDock_MapScriptHeader:
	def_scene_scripts
	scene_script VermilionDockNoopScene, SCENE_VERMILIONDOCK_NOOP
	scene_script VermilionDockSSAnneLeavesScene, SCENE_VERMILIONDOCK_SS_ANNE_LEAVES

	def_callbacks
	callback MAPCALLBACK_NEWMAP, VermilionDockCheckSSAnneCallback

	def_warp_events
	warp_event 14,  0, VERMILION_CITY, 6
	warp_event 14,  2, SS_ANNE_1F, 2

	def_coord_events

	def_bg_events

	def_object_events

; The S.S. Anne leaves once the player steps off it with HM01. The player can
; never come back (the Vermilion sailor turns everyone away afterwards).
; Yellow scrolls the ship away with smoke puffs (VermilionDock_*Smoke*);
; here the ship's blocks just turn into water. Won't fix: it needs a
; background-scroll engine routine for one cutscene.

VermilionDockCheckSSAnneCallback:
	setscene SCENE_VERMILIONDOCK_NOOP
	checkevent EVENT_GOT_HM01
	iffalsefwd .done
	checkevent EVENT_WALKED_OUT_OF_DOCK
	iftruefwd .done
	readvar VAR_YCOORD
	ifnotequal 2, .done ; arrived from the ship
	setscene SCENE_VERMILIONDOCK_SS_ANNE_LEAVES
.done
	endcallback

VermilionDockNoopScene:
	end

VermilionDockSSAnneLeavesScene:
	sdefer .Script
	end

.Script:
	checkevent EVENT_SS_ANNE_LEFT
	iftruefwd .walk_out
	setevent EVENT_SS_ANNE_LEFT
	playmusic MUSIC_SURF_KANTO
	pause 60
	playsound SFX_BOAT
	waitsfx
	pause 30
	changeblock 10, 4, $0d
	changeblock 12, 4, $0d
	changeblock 14, 4, $0d
	changeblock 16, 4, $0d
	refreshmap
	playsound SFX_BOAT
	waitsfx
	pause 120
.walk_out
	setevent EVENT_STARTED_WALKING_OUT_OF_DOCK
	setscene SCENE_VERMILIONDOCK_NOOP
	applymovement PLAYER, VermilionDockWalkOutMovement
	setevent EVENT_WALKED_OUT_OF_DOCK
	warpcheck
	end

VermilionDockWalkOutMovement:
	step_up
	step_up
	step_end
