Route16Gate1F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  0,  8, ROUTE_16, 1
	warp_event  0,  9, ROUTE_16, 2
	warp_event  7,  8, ROUTE_16, 3
	warp_event  7,  9, ROUTE_16, 3
	warp_event  0,  2, ROUTE_16, 5
	warp_event  0,  3, ROUTE_16, 6
	warp_event  7,  2, ROUTE_16, 7
	warp_event  7,  3, ROUTE_16, 8
	warp_event  6, 12, ROUTE_16_GATE_2F, 1

	def_coord_events
	coord_event  4,  7, SCENE_ALWAYS, Route16Gate1FStopPlayer1Script
	coord_event  4,  8, SCENE_ALWAYS, Route16Gate1FStopPlayer2Script
	coord_event  4,  9, SCENE_ALWAYS, Route16Gate1FStopPlayer3Script
	coord_event  4, 10, SCENE_ALWAYS, Route16Gate1FStopPlayer4Script

	def_bg_events

	def_object_events
	object_event  4,  5, SPRITE_OFFICER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, Route16Gate1FGuardScript, -1
	object_event  4,  3, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, Route16Gate1FGamblerText, -1

	object_const_def
	const ROUTE16GATE1F_GUARD

Route16Gate1FGuardScript:
	checkkeyitem BICYCLE
	iftrue_jumptextfaceplayer Route16Gate1FGuardCyclingRoadExplanationText
	jumptextfaceplayer Route16Gate1FGuardNoPedestriansAllowedText

Route16Gate1FStopPlayer1Script:
	checkkeyitem BICYCLE
	iftrue DoNothingScript
	showtext Route16Gate1FGuardWaitUpText
	sjumpfwd Route16Gate1FGuardStopsPlayerScript

Route16Gate1FStopPlayer2Script:
	checkkeyitem BICYCLE
	iftrue DoNothingScript
	showtext Route16Gate1FGuardWaitUpText
	applyonemovement PLAYER, step_up
	sjumpfwd Route16Gate1FGuardStopsPlayerScript

Route16Gate1FStopPlayer3Script:
	checkkeyitem BICYCLE
	iftrue DoNothingScript
	showtext Route16Gate1FGuardWaitUpText
	applymovement PLAYER, Route16Gate1FUp2Movement
	sjumpfwd Route16Gate1FGuardStopsPlayerScript

Route16Gate1FStopPlayer4Script:
	checkkeyitem BICYCLE
	iftrue DoNothingScript
	showtext Route16Gate1FGuardWaitUpText
	applymovement PLAYER, Route16Gate1FUp3Movement
Route16Gate1FGuardStopsPlayerScript:
	showtext Route16Gate1FGuardNoPedestriansAllowedText
	applyonemovement PLAYER, step_right
	end

Route16Gate1FUp3Movement:
	step_up
Route16Gate1FUp2Movement:
	step_up
	step_up
	step_end
	const ROUTE16GATE1F_GAMBLER

Route16Gate1FGuardNoPedestriansAllowedText:
	text "No pedestrians"
	line "are allowed on"
	cont "Cycling Road!"
	done

Route16Gate1FGamblerText:
	text "How'd you get in?"
	line "Good effort!"
	done

Route16Gate1FGuardCyclingRoadExplanationText:
	text "Cycling Road is a"
	line "downhill course"
	cont "by the sea. It's"
	cont "a great ride."
	done

Route16Gate1FGuardWaitUpText:
	text "Excuse me! Wait"
	line "up please!"
	done
