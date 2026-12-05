Route7Gate_MapScriptHeader:
	def_scene_scripts
	scene_const SCENE_ROUTE7GATE_GUARD
	scene_const SCENE_ROUTE7GATE_NOOP

	def_callbacks
	callback MAPCALLBACK_NEWMAP, Route7GateCallback

	def_warp_events
	warp_event  0,  3, ROUTE_7, 4
	warp_event  0,  4, ROUTE_7, 4
	warp_event  5,  3, ROUTE_7, 2
	warp_event  5,  4, ROUTE_7, 2

	def_coord_events
	coord_event 3,  3, SCENE_ROUTE7GATE_GUARD, Route7GateGuardStopScript
	coord_event 3,  4, SCENE_ROUTE7GATE_GUARD, Route7GateGuardStopScript

	def_bg_events

	def_object_events
	object_event  3,  1, SPRITE_OFFICER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, Route7GateGuardScript, -1

	object_const_def
	const ROUTE7GATE_GUARD

Route7GateCallback:
	checkevent EVENT_GAVE_SAFFRON_GUARDS_DRINK
	iffalsefwd .done
	setscene SCENE_ROUTE7GATE_NOOP
.done
	endcallback

Route7GateGuardScript:
	checkevent EVENT_GAVE_SAFFRON_GUARDS_DRINK
	iftrue_jumptextfaceplayer Route7GateGuardThanksForTheDrinkText
	faceplayer
	sjumpfwd Route7GateGuardCheckDrinkScript

Route7GateGuardStopScript:
	turnobject PLAYER, UP
Route7GateGuardCheckDrinkScript:
	; Yellow's RemoveGuardDrink: the first of Fresh Water, Soda Pop, Lemonade
	checkitem FRESH_WATER
	iftruefwd .fresh_water
	checkitem SODA_POP
	iftruefwd .soda_pop
	checkitem LEMONADE
	iftruefwd .lemonade
	showtext Route7GateGuardGeeImThirstyText
	applyonemovement PLAYER, step_left
	end

.fresh_water
	takeitem FRESH_WATER
	sjumpfwd .gave_drink
.soda_pop
	takeitem SODA_POP
	sjumpfwd .gave_drink
.lemonade
	takeitem LEMONADE
.gave_drink
	setevent EVENT_GAVE_SAFFRON_GUARDS_DRINK
	setscene SCENE_ROUTE7GATE_NOOP
	jumpthistext

	text "Whoa, boy!"
	line "I'm parched!"
	cont "..."
	cont "Huh? I can have"
	cont "this drink?"
	cont "Gee, thanks!"

	para "..."
	line "Glug, glug..."
	cont "..."
	cont "Gulp..."
	cont "If you want to go"
	cont "to Saffron City..."
	cont "..."
	cont "You can go on"
	cont "through. I'll"
	cont "share this with"
	cont "the other guards!"
	done

Route7GateGuardGeeImThirstyText:
	text "I'm on guard duty."
	line "Gee, I'm thirsty,"
	cont "though!"

	para "Oh, wait there,"
	line "the road's closed."
	done

Route7GateGuardThanksForTheDrinkText:
	text "Hi, thanks for"
	line "the cool drinks!"
	done
