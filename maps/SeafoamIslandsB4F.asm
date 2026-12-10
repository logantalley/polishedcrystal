SeafoamIslandsB4F_MapScriptHeader:
	seafoam_scenes SEAFOAMB4F

INCLUDE "data/maps/yellow_warps/SeafoamIslandsB4F.asm"

	def_coord_events
	coord_event 20, 17, SCENE_ALWAYS, .Exit
	coord_event 21, 17, SCENE_ALWAYS, .Exit
	coord_event 20, 16, SCENE_ALWAYS, .Exit
	coord_event 21, 16, SCENE_ALWAYS, .Exit

	def_bg_events
	bg_event  9, 15, BGEVENT_JUMPTEXT, .BouldersSignText ; TEXT_SEAFOAMISLANDSB4F_BOULDERS_SIGN
	bg_event 23,  1, BGEVENT_JUMPTEXT, .DangerSignText ; TEXT_SEAFOAMISLANDSB4F_DANGER_SIGN
	bg_event 25, 17, BGEVENT_ITEM + ULTRA_BALL, EVENT_SEAFOAM_ISLANDS_B4F_HIDDEN_ULTRA_BALL ; HiddenItems

	def_object_events
	strengthboulder_event 4, 15, EVENT_HIDE_SEAFOAM_ISLANDS_B4F_BOULDER_1 ; TEXT_SEAFOAMISLANDSB4F_BOULDER1
	strengthboulder_event 5, 15, EVENT_HIDE_SEAFOAM_ISLANDS_B4F_BOULDER_2 ; TEXT_SEAFOAMISLANDSB4F_BOULDER2
	object_event 6, 1, SPRITE_MON_ICON, SPRITEMOVEDATA_POKEMON, 0, ARTICUNO, -1, PAL_MON_BLUE, OBJECTTYPE_SCRIPT, NO_FORM, .ArticunoScript, EVENT_HIDE_ARTICUNO ; TEXT_SEAFOAMISLANDSB4F_ARTICUNO, ARTICUNO, 50

; B3F's current (until B2F's boulders dam it) pushes the player up off the
; water exit at (20|21, 16|17); dammed, the exit leads back to B3F. Falling
; through B3F's holes to (4|5, 14), until B3F's boulders dam this current, it
; carries the player ashore at (7, 10).
.ResetArrive:
	setscene SCENE_SEAFOAMB4F_ARRIVE
	endcallback

.ArriveScene:
	sdefer .Arrive
	end

.Arrive:
	setscene SCENE_SEAFOAMB4F_NOOP
	readmem wYCoord
	ifequalfwd 17, .ExitCurrent
	ifnotequal 14, .End
	checkdammed EVENT_SEAFOAM4_BOULDER1_DOWN_HOLE, EVENT_SEAFOAM4_BOULDER2_DOWN_HOLE
	iftruefwd .End
	readmem wXCoord
	ifequalfwd 5, .FromRight
	applymovement PLAYER, .HoleLeft
	sjumpfwd .Ashore

.FromRight:
	applymovement PLAYER, .HoleRight
.Ashore:
	loadvar VAR_MOVEMENT, PLAYER_NORMAL
	special UpdatePlayerSprite
	playmapmusic
	applymovement PLAYER, .WalkUp
.End:
	end

.ExitCurrent:
	checkdammed EVENT_SEAFOAM3_BOULDER1_DOWN_HOLE, EVENT_SEAFOAM3_BOULDER2_DOWN_HOLE
	iffalsefwd .PushUp
	end

.Exit:
	checkdammed EVENT_SEAFOAM3_BOULDER1_DOWN_HOLE, EVENT_SEAFOAM3_BOULDER2_DOWN_HOLE
	iffalsefwd .PushUp
	readmem wYCoord
	ifnotequal 17, .End
	seafoam_exit SEAFOAM_ISLANDS_B3F

.PushUp: ; 2 tiles, but 1 from (21, 16)
	readmem wYCoord
	ifequalfwd 17, .PushUp2
	readmem wXCoord
	ifequalfwd 20, .PushUp2
	applymovement PLAYER, .Up1
	end

.PushUp2:
	applymovement PLAYER, .Up2
	end

; Yellow's left path goes up before right; same landing. Ashore at (7, 11).
.HoleLeft:
	fast_step_right
.HoleRight:
	fast_step_up
	steps right, 2, fast
	steps up, 2, fast
	step_end

.Up2:
	fast_step_up
.Up1:
	fast_step_up
	step_end

.WalkUp:
	step_up
	step_end

.ArticunoScript:
	static_mon ARTICUNO, 50, EVENT_BEAT_ARTICUNO, .ArticunoText, CRY

.ArticunoText:
	text "Gyaoo!"
	done

.BouldersSignText:
	text "Boulders might"
	line "change the flow"
	cont "of water!"
	done

.DangerSignText:
	text "DANGER"
	line "Fast current!"
	done
