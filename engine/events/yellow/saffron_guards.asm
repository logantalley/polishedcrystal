; Yellow's thirsty Saffron gate guards (Route 5/6/7/8 gates), shared by
; the four gate maps: `farscall SaffronGateGuardScript`.
; The four guards share one drink: EVENT_GAVE_SAFFRON_GUARDS_DRINK
; (Yellow's BIT_GAVE_SAFFRON_GUARDS_DRINK).
; Returns hScriptVar = TRUE if the player may pass, FALSE if the guard is
; still thirsty (the gate map then pushes the player back).

SaffronGateGuardScript::
	checkevent EVENT_GAVE_SAFFRON_GUARDS_DRINK
	iftruefwd .thanks
	opentext
	checkitem FRESH_WATER
	iftruefwd .fresh_water
	checkitem SODA_POP
	iftruefwd .soda_pop
	checkitem LEMONADE
	iftruefwd .lemonade
	writetext SaffronGateGuardGeeImThirstyText
	waitbutton
	closetext
	setval FALSE
	end

.fresh_water
	takeitem FRESH_WATER
	sjumpfwd .give

.soda_pop
	takeitem SODA_POP
	sjumpfwd .give

.lemonade
	takeitem LEMONADE
.give
	writetext SaffronGateGuardImParchedText
	playsound SFX_KEY_ITEM
	waitsfx
	promptbutton
	writetext SaffronGateGuardYouCanGoOnThroughText
	waitbutton
	closetext
	setevent EVENT_GAVE_SAFFRON_GUARDS_DRINK
	setval TRUE
	end

.thanks
	showtext SaffronGateGuardThanksForTheDrinkText
	setval TRUE
	end

SaffronGateGuardGeeImThirstyText:
	text "I'm on guard duty."
	line "Gee, I'm thirsty,"
	cont "though!"

	para "Oh, wait there,"
	line "the road's closed."
	done

SaffronGateGuardImParchedText:
	text "Whoa, boy!"
	line "I'm parched!"
	cont "..."
	cont "Huh? I can have"
	cont "this drink?"
	cont "Gee, thanks!@"
	text_end

SaffronGateGuardYouCanGoOnThroughText:
	text "..."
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

SaffronGateGuardThanksForTheDrinkText:
	text "Hi, thanks for"
	line "the cool drinks!"
	done
