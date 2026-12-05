SeafoamIslandsB4F_MapScriptHeader:
	def_scene_scripts
	scene_script SeafoamIslandsB4FCurrentScene, SCENE_SEAFOAMISLANDSB4F_DEFAULT

	def_callbacks

	def_warp_events
	warp_event 20, 17, SEAFOAM_ISLANDS_B3F, 6
	warp_event 21, 17, SEAFOAM_ISLANDS_B3F, 7
	warp_event 11,  7, SEAFOAM_ISLANDS_B3F, 2
	warp_event 25,  4, SEAFOAM_ISLANDS_B3F, 3
	warp_event  4, 14, SEAFOAM_ISLANDS_B3F, 10 ; landing from the hole above
	warp_event  5, 14, SEAFOAM_ISLANDS_B3F, 11 ; landing from the hole above

	def_coord_events
	coord_event 20, 17, SCENE_ALWAYS, SeafoamIslandsB4FCurrentWarpLeftScript
	coord_event 21, 17, SCENE_ALWAYS, SeafoamIslandsB4FCurrentWarpRightScript

	def_bg_events
	bg_event  9, 15, BGEVENT_JUMPTEXT, SeafoamIslandsB4FBouldersSignText
	bg_event 23,  1, BGEVENT_JUMPTEXT, SeafoamIslandsB4FDangerSignText
	bg_event 25, 17, BGEVENT_ITEM + ULTRA_BALL, EVENT_SEAFOAM_ISLANDS_B4F_HIDDEN_ULTRA_BALL

	def_object_events
	strengthboulder_event  4, 15, EVENT_TOGGLE_SEAFOAM_ISLANDS_B4F_BOULDER_1
	strengthboulder_event  5, 15, EVENT_TOGGLE_SEAFOAM_ISLANDS_B4F_BOULDER_2
	object_event  6,  1, SPRITE_MON_ICON, SPRITEMOVEDATA_POKEMON, 0, ARTICUNO, -1, 0, OBJECTTYPE_SCRIPT, NO_FORM, SeafoamIslandsB4FStatic3Script, EVENT_TOGGLE_ARTICUNO

	object_const_def
	const SEAFOAMISLANDSB4F_BOULDER1
	const SEAFOAMISLANDSB4F_BOULDER2
	const SEAFOAMISLANDSB4F_ARTICUNO

SeafoamIslandsB4FStatic3Script:
; static encounter from Yellow (SeafoamIslandsB4FArticunoText)
	faceplayer
	cry ARTICUNO
	pause 15
	loadwildmon ARTICUNO, 50
	startbattle
	disappear SEAFOAMISLANDSB4F_ARTICUNO
	reloadmapafterbattle
	end

SeafoamIslandsB4FBouldersSignText:
	text "Boulders might"
	line "change the flow"
	cont "of water!"
	done

SeafoamIslandsB4FDangerSignText:
	text "Danger"
	line "Fast current!"
	done

SeafoamIslandsB4FArticunoBattleText:
	text "Gyaoo!@"
	text_end

SeafoamIslandsB4FCurrentScene:
	readmem wYCoord
	ifequalfwd 14, .hole_landing
	ifequalfwd 16, .exit
	ifequalfwd 17, .exit
	end

.exit:
; Yellow's SeafoamIslandsB4FDefaultScript: while the B3F current flows, the
; player arriving from it is pushed up out of the exit
	checkevent EVENT_SEAFOAM3_BOULDER1_DOWN_HOLE
	iffalsefwd .current_on
	checkevent EVENT_SEAFOAM3_BOULDER2_DOWN_HOLE
	iffalsefwd .current_on
	end

.current_on:
	readmem wXCoord
	ifequalfwd 20, .push
	ifequalfwd 21, .push
	end

.push:
	readmem wYCoord
	ifequalfwd 16, .push1
	applyonemovement PLAYER, step_up
.push1:
	applyonemovement PLAYER, step_up
	end

.hole_landing:
; Yellow's SeafoamIslandsB4FMoveObjectScript: landing from B3F's holes
	readmem wXCoord
	ifequalfwd 4, .landed
	ifequalfwd 5, .landed
	end

.landed:
	readmem wPlayerState
	ifequalfwd PLAYER_SURF, .surfing
	ifequalfwd PLAYER_SURF_PIKA, .surfing
	callasm YellowForceSurf
.surfing:
	checkevent EVENT_SEAFOAM4_BOULDER1_DOWN_HOLE
	iffalsefwd .strong_current
	checkevent EVENT_SEAFOAM4_BOULDER2_DOWN_HOLE
	iffalsefwd .strong_current
	end

.strong_current:
	readmem wXCoord
	ifequalfwd 5, .right
	applymovement PLAYER, .NearLeftBoulderMovement
	sjumpfwd .ashore

.right:
	applymovement PLAYER, .NearRightBoulderMovement
.ashore:
	callasm YellowForceWalk
	end

.NearLeftBoulderMovement:
	step_up
	step_up
	step_up
	step_right
	step_right
	step_right
	step_up
	step_end

.NearRightBoulderMovement:
	step_up
	step_up
	step_up
	step_right
	step_right
	step_up
	step_end

SeafoamIslandsB4FCurrentWarpLeftScript:
	warp SEAFOAM_ISLANDS_B3F, 20, 17
	end

SeafoamIslandsB4FCurrentWarpRightScript:
	warp SEAFOAM_ISLANDS_B3F, 21, 17
	end
