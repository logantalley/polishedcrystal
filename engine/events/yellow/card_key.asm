; Silph Co. card-key doors (Yellow engine/events/card_key.asm).
;
; A locked door is a map block. Each door gets a bg_event on its door squares:
;	bg_event x, y, BGEVENT_IFNOTSET, SilphCoXFDoorNScript
; SilphCoXFDoorNScript:
;	dw EVENT_SILPH_CO_X_UNLOCKED_DOORN ; once set, the bg_event is inert
;	farscall CardKeyDoorScript
;	iffalse DoNothingScript
;	changeblock bx, by, <open block>
;	setevent EVENT_SILPH_CO_X_UNLOCKED_DOORN
;	refreshmap
;	end
; and the map's MAPCALLBACK_TILES places the locked block (changeblock) for
; every door whose flag is not set, like Yellow's SilphCo*GateCallbackScript.
;
; CardKeyDoorScript prints Yellow's texts and returns hScriptVar TRUE if the
; player has the Card Key (the caller then opens the door).
CardKeyDoorScript::
	checkkeyitem CARD_KEY
	iffalsefwd .no_card_key
	opentext
	writetext .SuccessText
	playsound SFX_ITEM
	waitsfx
	writetext .OpenedText
	waitbutton
	closetext
	playsound SFX_ENTER_DOOR
	setval TRUE
	end

.no_card_key
	opentext
	writetext .FailText
	waitbutton
	closetext
	setval FALSE
	end

.SuccessText:
	text "Bingo!"
	done

.OpenedText:
	text "The Card Key"
	line "opened the door!"
	done

.FailText:
	text "Darn! It needs a"
	line "Card Key!"
	done
