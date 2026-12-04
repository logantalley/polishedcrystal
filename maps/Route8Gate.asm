Route8Gate_MapScriptHeader:
	def_scene_scripts
	scene_const SCENE_ROUTE8GATE_GUARD
	scene_const SCENE_ROUTE8GATE_NOOP

	def_callbacks
	callback MAPCALLBACK_NEWMAP, Route8GateCallback

	def_warp_events
	warp_event  0,  3, ROUTE_8, 2
	warp_event  0,  4, ROUTE_8, 2
	warp_event  5,  3, ROUTE_8, 4
	warp_event  5,  4, ROUTE_8, 4

	def_coord_events
	coord_event 2,  3, SCENE_ROUTE8GATE_GUARD, Route8GateGuardStopScript
	coord_event 2,  4, SCENE_ROUTE8GATE_GUARD, Route8GateGuardStopScript

	def_bg_events

	def_object_events
	object_event  2,  1, SPRITE_OFFICER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, Route8GateGuardScript, -1

	object_const_def
	const ROUTE8GATE_GUARD

Route8GateCallback:
	checkevent EVENT_GAVE_SAFFRON_GUARDS_DRINK
	iffalsefwd .done
	setscene SCENE_ROUTE8GATE_NOOP
.done
	endcallback

Route8GateGuardScript:
	checkevent EVENT_GAVE_SAFFRON_GUARDS_DRINK
	iftrue_jumptextfaceplayer Route8GateGuardThanksForTheDrinkText
	faceplayer
	sjumpfwd Route8GateGuardCheckDrinkScript

Route8GateGuardStopScript:
	turnobject PLAYER, UP
Route8GateGuardCheckDrinkScript:
	; Yellow's RemoveGuardDrink: the first of Fresh Water, Soda Pop, Lemonade
	checkitem FRESH_WATER
	iftruefwd .fresh_water
	checkitem SODA_POP
	iftruefwd .soda_pop
	checkitem LEMONADE
	iftruefwd .lemonade
	showtext Route8GateGuardGeeImThirstyText
	applyonemovement PLAYER, step_right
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
	setscene SCENE_ROUTE8GATE_NOOP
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

Route8GateGuardGeeImThirstyText:
	text "I'm on guard duty."
	line "Gee, I'm thirsty,"
	cont "though!"

	para "Oh, wait there,"
	line "the road's closed."
	done

Route8GateGuardThanksForTheDrinkText:
	text "Hi, thanks for"
	line "the cool drinks!"
	done
