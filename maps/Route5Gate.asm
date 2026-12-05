Route5Gate_MapScriptHeader:
	def_scene_scripts
	scene_const SCENE_ROUTE5GATE_GUARD
	scene_const SCENE_ROUTE5GATE_NOOP

	def_callbacks

	def_warp_events
	warp_event  3,  5, ROUTE_5, 3
	warp_event  4,  5, ROUTE_5, 3
	warp_event  3,  0, ROUTE_5, 2
	warp_event  4,  0, ROUTE_5, 1

	def_coord_events
	coord_event  3,  3, SCENE_ROUTE5GATE_GUARD, Route5GateGuardTrigger
	coord_event  4,  3, SCENE_ROUTE5GATE_GUARD, Route5GateGuardTrigger

	def_bg_events

	def_object_events
	object_event  1,  3, SPRITE_OFFICER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, Route5GateGuardScript, -1

	object_const_def
	const ROUTE5GATE_GUARD

Route5GateGuardTrigger:
	checkevent EVENT_GAVE_SAFFRON_GUARDS_DRINK
	iftruefwd .passed
	turnobject PLAYER, LEFT
	sjumpfwd Route5GateGuard

.passed
	setscene SCENE_ROUTE5GATE_NOOP
	end

Route5GateGuardScript:
	faceplayer
Route5GateGuard:
	farscall SaffronGateGuardScript
	iffalsefwd .thirsty
	setscene SCENE_ROUTE5GATE_NOOP
	end

.thirsty
	readvar VAR_YCOORD
	ifnotequal 3, .done
	applyonemovement PLAYER, step_up
.done
	end
