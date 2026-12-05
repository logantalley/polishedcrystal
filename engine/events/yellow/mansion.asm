; Yellow Pokémon Mansion secret switches (Mansion1-4Script_Switches).
; Each floor's switch: farscall PokemonMansionSwitchScript, then if hScriptVar
; is TRUE (EVENT_MANSION_SWITCH_ON was toggled) re-apply that floor's gate
; blocks and refreshmap. Cinnabar Island's map callback turns the switch off.
PokemonMansionSwitchScript::
	opentext
	writetext .SwitchText
	yesorno
	iffalsefwd .NotPressed
	writetext .PressedText
	playsound SFX_ENTER_DOOR
	waitsfx
	closetext
	checkevent EVENT_MANSION_SWITCH_ON
	iftruefwd .TurnOff
	setevent EVENT_MANSION_SWITCH_ON
	setval TRUE
	end

.TurnOff:
	clearevent EVENT_MANSION_SWITCH_ON
	setval TRUE
	end

.NotPressed:
	writetext .NotPressedText
	waitbutton
	closetext
	setval FALSE
	end

.SwitchText:
	text "A secret switch!"

	para "Press it?"
	done

.PressedText:
	text "Who wouldn't?"
	done

.NotPressedText:
	text "Not quite yet!"
	done
