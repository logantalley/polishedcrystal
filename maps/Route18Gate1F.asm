Route18Gate1F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  0,  4, ROUTE_18, 1
	warp_event  0,  5, ROUTE_18, 2
	warp_event  7,  4, ROUTE_18, 3
	warp_event  7,  5, ROUTE_18, 4
	warp_event  6,  8, ROUTE_18_GATE_2F, 1

	def_coord_events
	coord_event  4,  3, SCENE_ALWAYS, Route18Gate1FStopPlayer1Script
	coord_event  4,  4, SCENE_ALWAYS, Route18Gate1FStopPlayer2Script
	coord_event  4,  5, SCENE_ALWAYS, Route18Gate1FStopPlayer3Script
	coord_event  4,  6, SCENE_ALWAYS, Route18Gate1FStopPlayer4Script

	def_bg_events

	def_object_events
	object_event  4,  1, SPRITE_OFFICER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, Route18Gate1FGuardScript, -1

	object_const_def
	const ROUTE18GATE1F_GUARD

Route18Gate1FGuardScript:
	checkkeyitem BICYCLE
	iftrue_jumptextfaceplayer Route18Gate1FGuardCyclingRoadUphillText
	jumptextfaceplayer Route18Gate1FGuardYouNeedABicycleText

Route18Gate1FStopPlayer1Script:
	checkkeyitem BICYCLE
	iftrue DoNothingScript
	showtext Route18Gate1FGuardExcuseMeText
	sjumpfwd Route18Gate1FGuardStopsPlayerScript

Route18Gate1FStopPlayer2Script:
	checkkeyitem BICYCLE
	iftrue DoNothingScript
	showtext Route18Gate1FGuardExcuseMeText
	applyonemovement PLAYER, step_up
	sjumpfwd Route18Gate1FGuardStopsPlayerScript

Route18Gate1FStopPlayer3Script:
	checkkeyitem BICYCLE
	iftrue DoNothingScript
	showtext Route18Gate1FGuardExcuseMeText
	applymovement PLAYER, Route18Gate1FUp2Movement
	sjumpfwd Route18Gate1FGuardStopsPlayerScript

Route18Gate1FStopPlayer4Script:
	checkkeyitem BICYCLE
	iftrue DoNothingScript
	showtext Route18Gate1FGuardExcuseMeText
	applymovement PLAYER, Route18Gate1FUp3Movement
Route18Gate1FGuardStopsPlayerScript:
	showtext Route18Gate1FGuardYouNeedABicycleText
	applyonemovement PLAYER, step_right
	end

Route18Gate1FUp3Movement:
	step_up
Route18Gate1FUp2Movement:
	step_up
	step_up
	step_end

Route18Gate1FGuardYouNeedABicycleText:
	text "You need a Bicycle"
	line "for Cycling Road!"
	done

Route18Gate1FGuardCyclingRoadUphillText:
	text "Cycling Road is"
	line "all uphill from"
	cont "here."
	done

Route18Gate1FGuardExcuseMeText:
	text "Excuse me!"
	done
