RocketHideoutElevator_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  2,  1, ROCKET_HIDEOUT_B1F, -1
	warp_event  3,  1, ROCKET_HIDEOUT_B1F, -1

	def_coord_events

	def_bg_events
	bg_event  1,  1, BGEVENT_READ, RocketHideoutElevatorScript

	def_object_events

RocketHideoutElevatorScript:
	checkkeyitem LIFT_KEY
	iffalse_jumptext RocketHideoutElevatorAppearsToNeedKeyText
	opentext
	elevator .Floors
	closetext
	iffalse DoNothingScript
	pause 5
	playsound SFX_ELEVATOR
	earthquake 60
	waitsfx
	end

.Floors:
	db 3 ; floors
	elevfloor FLOOR_B1F, 5, ROCKET_HIDEOUT_B1F
	elevfloor FLOOR_B2F, 5, ROCKET_HIDEOUT_B2F
	elevfloor FLOOR_B4F, 3, ROCKET_HIDEOUT_B4F
	db -1 ; end

RocketHideoutElevatorAppearsToNeedKeyText:
	text "It appears to"
	line "need a key."
	done
