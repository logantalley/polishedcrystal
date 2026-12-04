Route22Gate_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  4,  7, ROUTE_22, 1
	warp_event  5,  7, ROUTE_22, 1
	warp_event  4,  0, ROUTE_23, 1
	warp_event  5,  0, ROUTE_23, 1

	def_coord_events
	coord_event  4,  2, SCENE_ROUTE22GATE_DEFAULT, Route22GateGuardStopsPlayerScript
	coord_event  5,  2, SCENE_ROUTE22GATE_DEFAULT, Route22GateGuardStopsPlayerScript

	def_bg_events

	def_object_events
	object_event  6,  2, SPRITE_OFFICER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, Route22GateGuardScript, -1

	object_const_def
	const ROUTE22GATE_GUARD

Route22GateGuardStopsPlayerScript:
	turnobject ROUTE22GATE_GUARD, LEFT
Route22GateGuardScript:
	checkflag ENGINE_BOULDERBADGE
	iftruefwd .has_badge
	opentext
	writetext Route22GateGuardNoBoulderbadgeText
	writetext Route22GateGuardICantLetYouPassText
	waitbutton
	closetext
	readvar VAR_YCOORD
	ifnotequal 2, .done
	applyonemovement PLAYER, step_down
.done
	end

.has_badge
	setscene SCENE_ROUTE22GATE_NOOP
	jumptextfaceplayer Route22GateGuardGoRightAheadText

Route22GateGuardNoBoulderbadgeText:
	text "Only truly skilled"
	line "trainers are"
	cont "allowed through."

	para "You don't have the"
	line "Boulderbadge yet!@"
	text_end

Route22GateGuardICantLetYouPassText:
	text ""

	para "The rules are"
	line "rules. I can't"
	cont "let you pass."
	done

Route22GateGuardGoRightAheadText:
	text "Oh! That is the"
	line "Boulderbadge!"
	cont "Go right ahead!"
	done
