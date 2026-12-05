Route6Gate_MapScriptHeader:
	def_scene_scripts
	scene_const SCENE_ROUTE6GATE_GUARD
	scene_const SCENE_ROUTE6GATE_NOOP

	def_callbacks

	def_warp_events
	warp_event  3,  5, ROUTE_6, 3
	warp_event  4,  5, ROUTE_6, 3
	warp_event  3,  0, ROUTE_6, 2
	warp_event  4,  0, ROUTE_6, 2

	def_coord_events
	coord_event  3,  2, SCENE_ROUTE6GATE_GUARD, Route6GateGuardTrigger
	coord_event  4,  2, SCENE_ROUTE6GATE_GUARD, Route6GateGuardTrigger

	def_bg_events

	def_object_events
	object_event  6,  2, SPRITE_OFFICER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, Route6GateGuardScript, -1

	object_const_def
	const ROUTE6GATE_GUARD

Route6GateGuardTrigger:
	checkevent EVENT_GAVE_SAFFRON_GUARDS_DRINK
	iftruefwd .passed
	turnobject PLAYER, RIGHT
	sjumpfwd Route6GateGuard

.passed
	setscene SCENE_ROUTE6GATE_NOOP
	end

Route6GateGuardScript:
	faceplayer
Route6GateGuard:
	farscall SaffronGateGuardScript
	iffalsefwd .thirsty
	setscene SCENE_ROUTE6GATE_NOOP
	end

.thirsty
	readvar VAR_YCOORD
	ifnotequal 2, .done
	applyonemovement PLAYER, step_down
.done
	end
