SeafoamIslandsB3F_MapScriptHeader:
	def_scene_scripts
	scene_script SeafoamIslandsB3FCurrentScene, SCENE_SEAFOAMISLANDSB3F_DEFAULT

	def_callbacks
	callback MAPCALLBACK_CMDQUEUE, SeafoamIslandsB3FSetUpStoneTable

	def_warp_events
	warp_event  5, 12, SEAFOAM_ISLANDS_B2F, 2
	warp_event  8,  6, SEAFOAM_ISLANDS_B4F, 3
	warp_event 25,  4, SEAFOAM_ISLANDS_B4F, 4
	warp_event 25,  3, SEAFOAM_ISLANDS_B2F, 5
	warp_event 25, 14, SEAFOAM_ISLANDS_B2F, 7
	warp_event 20, 17, SEAFOAM_ISLANDS_B4F, 1
	warp_event 21, 17, SEAFOAM_ISLANDS_B4F, 2
	warp_event 18,  7, SEAFOAM_ISLANDS_B2F, 10 ; landing from the hole above
	warp_event 19,  7, SEAFOAM_ISLANDS_B2F, 11 ; landing from the hole above
	warp_event  3, 16, SEAFOAM_ISLANDS_B4F, 5 ; hole
	warp_event  6, 16, SEAFOAM_ISLANDS_B4F, 6 ; hole

	def_coord_events
	coord_event 15,  8, SCENE_ALWAYS, SeafoamIslandsB3FStrongCurrentScript
	coord_event 20, 17, SCENE_ALWAYS, SeafoamIslandsB3FCurrentWarpLeftScript
	coord_event 21, 17, SCENE_ALWAYS, SeafoamIslandsB3FCurrentWarpRightScript

	def_bg_events
	bg_event  9, 16, BGEVENT_ITEM + MAX_ELIXIR, EVENT_SEAFOAM_ISLANDS_B3F_HIDDEN_MAX_ELIXIR

	def_object_events
	strengthboulder_event  5, 14
	strengthboulder_event  3, 15, EVENT_TOGGLE_SEAFOAM_ISLANDS_B3F_BOULDER_1
	strengthboulder_event  8, 14, EVENT_TOGGLE_SEAFOAM_ISLANDS_B3F_BOULDER_2
	strengthboulder_event  9, 14
	strengthboulder_event 18,  6, EVENT_TOGGLE_SEAFOAM_ISLANDS_B3F_BOULDER_3
	strengthboulder_event 19,  6, EVENT_TOGGLE_SEAFOAM_ISLANDS_B3F_BOULDER_4

	object_const_def
	const SEAFOAMISLANDSB3F_BOULDER1
	const SEAFOAMISLANDSB3F_BOULDER2
	const SEAFOAMISLANDSB3F_BOULDER3
	const SEAFOAMISLANDSB3F_BOULDER4
	const SEAFOAMISLANDSB3F_BOULDER5
	const SEAFOAMISLANDSB3F_BOULDER6


SeafoamIslandsB3FSetUpStoneTable:
	usestonetable .StoneTable
	endcallback

.StoneTable:
	stonetable 10, SEAFOAMISLANDSB3F_BOULDER2, .Hole1Boulder1
	stonetable 10, SEAFOAMISLANDSB3F_BOULDER3, .Hole1Boulder2
	stonetable 11, SEAFOAMISLANDSB3F_BOULDER2, .Hole2Boulder1
	stonetable 11, SEAFOAMISLANDSB3F_BOULDER3, .Hole2Boulder2
	db -1

.Hole1Boulder1:
	disappear SEAFOAMISLANDSB3F_BOULDER2
	sjumpfwd .Hole1

.Hole1Boulder2:
	disappear SEAFOAMISLANDSB3F_BOULDER3
.Hole1:
	setevent EVENT_SEAFOAM4_BOULDER1_DOWN_HOLE
	clearevent EVENT_TOGGLE_SEAFOAM_ISLANDS_B4F_BOULDER_1
	sjumpfwd .Fell

.Hole2Boulder1:
	disappear SEAFOAMISLANDSB3F_BOULDER2
	sjumpfwd .Hole2

.Hole2Boulder2:
	disappear SEAFOAMISLANDSB3F_BOULDER3
.Hole2:
	setevent EVENT_SEAFOAM4_BOULDER2_DOWN_HOLE
	clearevent EVENT_TOGGLE_SEAFOAM_ISLANDS_B4F_BOULDER_2
	sjumpfwd .Fell

.Fell:
	pause 30
	playsound SFX_STRENGTH
	earthquake 80
	end

SeafoamIslandsB3FCurrentScene:
; Yellow's SeafoamIslandsB3FMoveObjectScript: falling from B2F's holes lands
; in the water at (18, 7)/(19, 7); without both B2F boulders blocking it, the
; current sweeps the player down to B4F.
	readmem wYCoord
	ifnotequal 7, .done
	readmem wXCoord
	ifequalfwd 18, .landed
	ifnotequal 19, .done
.landed:
	readmem wPlayerState
	ifequalfwd PLAYER_SURF, .surfing
	ifequalfwd PLAYER_SURF_PIKA, .surfing
	callasm YellowForceSurf
.surfing:
	checkevent EVENT_SEAFOAM3_BOULDER1_DOWN_HOLE
	iffalsefwd .current
	checkevent EVENT_SEAFOAM3_BOULDER2_DOWN_HOLE
	iffalsefwd .current
.done:
	end

.current:
	readmem wXCoord
	ifequalfwd 19, .right
	applymovement PLAYER, .NearLeftBoulderMovement
	sjumpfwd SeafoamIslandsB3FCurrentWarpLeftScript

.right:
	applymovement PLAYER, .NearRightBoulderMovement
	sjumpfwd SeafoamIslandsB3FCurrentWarpLeftScript

.NearLeftBoulderMovement:
	step_down
	step_down
	step_down
	step_down
	step_down
	step_down
	step_right
	step_right
	step_down
	step_down
	step_down
	step_down
	step_end

.NearRightBoulderMovement:
	step_down
	step_down
	step_down
	step_down
	step_down
	step_down
	step_right
	step_right
	step_down
	step_down
	step_down
	step_down
	step_left
	step_end

SeafoamIslandsB3FStrongCurrentScript:
; Yellow's SeafoamIslandsB3FDefaultScript
	checkevent EVENT_SEAFOAM3_BOULDER1_DOWN_HOLE
	iffalsefwd .current
	checkevent EVENT_SEAFOAM3_BOULDER2_DOWN_HOLE
	iffalsefwd .current
	end

.current:
	applymovement PLAYER, .Movement
	sjumpfwd SeafoamIslandsB3FCurrentWarpLeftScript

.Movement:
	step_down
	step_down
	step_down
	step_down
	step_down
	step_down
	step_right
	step_right
	step_right
	step_right
	step_right
	step_down
	step_down
	step_down
	step_end

; the current warps are on water squares: coord events instead of warp tiles
SeafoamIslandsB3FCurrentWarpLeftScript:
	warp SEAFOAM_ISLANDS_B4F, 20, 17
	end

SeafoamIslandsB3FCurrentWarpRightScript:
	warp SEAFOAM_ISLANDS_B4F, 21, 17
	end
