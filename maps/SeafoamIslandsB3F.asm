SeafoamIslandsB3F_MapScriptHeader:
	seafoam_scenes SEAFOAMB3F
	callback MAPCALLBACK_CMDQUEUE, .Stones

INCLUDE "data/maps/yellow_warps/SeafoamIslandsB3F.asm"

	def_coord_events
	coord_event 15,  8, SCENE_ALWAYS, .StepsCurrent
	coord_event 20, 17, SCENE_ALWAYS, .Exit
	coord_event 21, 17, SCENE_ALWAYS, .Exit

	def_bg_events
	bg_event  9, 16, BGEVENT_ITEM + MAX_ELIXIR, EVENT_SEAFOAM_ISLANDS_B3F_HIDDEN_MAX_ELIXIR ; HiddenItems

	def_object_events
	strengthboulder_event 5, 14, -1 ; TEXT_SEAFOAMISLANDSB3F_BOULDER1
	strengthboulder_event 3, 15, EVENT_HIDE_SEAFOAM_ISLANDS_B3F_BOULDER_1 ; TEXT_SEAFOAMISLANDSB3F_BOULDER2
	strengthboulder_event 8, 14, EVENT_HIDE_SEAFOAM_ISLANDS_B3F_BOULDER_2 ; TEXT_SEAFOAMISLANDSB3F_BOULDER3
	strengthboulder_event 9, 14, -1 ; TEXT_SEAFOAMISLANDSB3F_BOULDER4
	strengthboulder_event 18, 6, EVENT_HIDE_SEAFOAM_ISLANDS_B3F_BOULDER_3 ; TEXT_SEAFOAMISLANDSB3F_BOULDER5
	strengthboulder_event 19, 6, EVENT_HIDE_SEAFOAM_ISLANDS_B3F_BOULDER_4 ; TEXT_SEAFOAMISLANDSB3F_BOULDER6

	object_const_def
	const SEAFOAMISLANDSB3F_BOULDER1
	const SEAFOAMISLANDSB3F_BOULDER2
	const SEAFOAMISLANDSB3F_BOULDER3
	const SEAFOAMISLANDSB3F_BOULDER4

; Until B2F's boulders dam it, the current sweeps the player down to B4F:
; from the steps, or on landing from B2F's holes at (18|19, 7).
.ResetArrive:
	setscene SCENE_SEAFOAMB3F_ARRIVE
	endcallback

.ArriveScene:
	sdefer .Arrive
	end

.Arrive:
	setscene SCENE_SEAFOAMB3F_NOOP
	readmem wYCoord
	ifnotequal 7, .End
	checkdammed EVENT_SEAFOAM3_BOULDER1_DOWN_HOLE, EVENT_SEAFOAM3_BOULDER2_DOWN_HOLE
	iftruefwd .End
	readmem wXCoord
	ifequalfwd 18, .FromLeft
	applymovement PLAYER, .HoleRight
	sjumpfwd .ToB4F

.FromLeft:
	applymovement PLAYER, .HoleLeft
.ToB4F:
	warp SEAFOAM_ISLANDS_B4F, 20, 17
.End:
	end

.StepsCurrent:
	checkdammed EVENT_SEAFOAM3_BOULDER1_DOWN_HOLE, EVENT_SEAFOAM3_BOULDER2_DOWN_HOLE
	iftrue .End
	applymovement PLAYER, .Steps
	sjump .ToB4F

; Dammed, the water exit is open both ways.
.Exit:
	seafoam_exit SEAFOAM_ISLANDS_B4F

; Yellow's joypad lists, played last-first.
.HoleRight:
	fast_step_left
.HoleLeft:
	steps down, 4, fast
	steps right, 2, fast
	steps down, 6, fast
	step_end

.Steps:
	steps down, 3, fast
	steps right, 5, fast
	steps down, 6, fast
	step_end

.Stones:
	usestonetable .StoneTable
	endcallback

.StoneTable:
	stonetable 8, SEAFOAMISLANDSB3F_BOULDER1, .Hole1Boulder1
	stonetable 8, SEAFOAMISLANDSB3F_BOULDER2, .Hole1Boulder2
	stonetable 8, SEAFOAMISLANDSB3F_BOULDER3, .Hole1Boulder3
	stonetable 8, SEAFOAMISLANDSB3F_BOULDER4, .Hole1Boulder4
	stonetable 9, SEAFOAMISLANDSB3F_BOULDER1, .Hole2Boulder1
	stonetable 9, SEAFOAMISLANDSB3F_BOULDER2, .Hole2Boulder2
	stonetable 9, SEAFOAMISLANDSB3F_BOULDER3, .Hole2Boulder3
	stonetable 9, SEAFOAMISLANDSB3F_BOULDER4, .Hole2Boulder4
	db -1

.Hole1Boulder1:
	boulder_hole SEAFOAMISLANDSB3F_BOULDER1, EVENT_SEAFOAM4_BOULDER1_DOWN_HOLE, EVENT_HIDE_SEAFOAM_ISLANDS_B4F_BOULDER_1

.Hole1Boulder2:
	boulder_hole SEAFOAMISLANDSB3F_BOULDER2, EVENT_SEAFOAM4_BOULDER1_DOWN_HOLE, EVENT_HIDE_SEAFOAM_ISLANDS_B4F_BOULDER_1

.Hole1Boulder3:
	boulder_hole SEAFOAMISLANDSB3F_BOULDER3, EVENT_SEAFOAM4_BOULDER1_DOWN_HOLE, EVENT_HIDE_SEAFOAM_ISLANDS_B4F_BOULDER_1

.Hole1Boulder4:
	boulder_hole SEAFOAMISLANDSB3F_BOULDER4, EVENT_SEAFOAM4_BOULDER1_DOWN_HOLE, EVENT_HIDE_SEAFOAM_ISLANDS_B4F_BOULDER_1

.Hole2Boulder1:
	boulder_hole SEAFOAMISLANDSB3F_BOULDER1, EVENT_SEAFOAM4_BOULDER2_DOWN_HOLE, EVENT_HIDE_SEAFOAM_ISLANDS_B4F_BOULDER_2

.Hole2Boulder2:
	boulder_hole SEAFOAMISLANDSB3F_BOULDER2, EVENT_SEAFOAM4_BOULDER2_DOWN_HOLE, EVENT_HIDE_SEAFOAM_ISLANDS_B4F_BOULDER_2

.Hole2Boulder3:
	boulder_hole SEAFOAMISLANDSB3F_BOULDER3, EVENT_SEAFOAM4_BOULDER2_DOWN_HOLE, EVENT_HIDE_SEAFOAM_ISLANDS_B4F_BOULDER_2

.Hole2Boulder4:
	boulder_hole SEAFOAMISLANDSB3F_BOULDER4, EVENT_SEAFOAM4_BOULDER2_DOWN_HOLE, EVENT_HIDE_SEAFOAM_ISLANDS_B4F_BOULDER_2
