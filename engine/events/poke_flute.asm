; Poké Flute (Yellow key item), used from the Bag outside of battle.
; The in-battle effect (wake every sleeping Pokémon) is PokeFlute in
; engine/items/item_effects.asm.
;
; Script interface for Snorlax (and any other sleeping object):
; - The object must use SPRITEMOVEDATA_SNORLAX and OBJECTTYPE_SCRIPT (or
;   OBJECTTYPE_SCRIPT_SILENT), like PC's VermilionCity/Route7 Snorlax.
; - If the player plays the flute while facing such an object, the flute
;   script sets wPokeFluteUsed and jumps straight into that object's script,
;   with hLastTalked set as if the player had talked to it.
; - The object's script calls `special SpecialSnorlaxAwake`; it returns TRUE
;   in hScriptVar if the flute was just played at it (it also clears
;   wPokeFluteUsed), or if the Poké Flute radio channel is playing.
; - Otherwise the flute just plays and prints "Now, that's a catchy tune!".

_PokeFluteField:
	ld hl, .PokeFluteScript
	call QueueScript
	ld a, TRUE
	ld [wItemEffectSucceeded], a
	ret

.PokeFluteScript:
	refreshmap
	special UpdateTimePals
	opentext
	writetext .PlayedPokeFluteText
	playsound SFX_POKEFLUTE
	waitsfx
	callasm .CheckFacingSnorlax ; jumps to the object's script if it is a Snorlax
	writetext .CatchyTuneText
	waitbutton
	closetext
	end

.CheckFacingSnorlax:
	farcall GetFacingObject
	ret c
	ld a, d
	cp SPRITEMOVEDATA_SNORLAX
	ret nz
	ld hl, MAPOBJECT_TYPE
	add hl, bc
	ld a, [hl]
	and $f
	cp OBJECTTYPE_SCRIPT
	jr z, .script_object
	cp OBJECTTYPE_SCRIPT_SILENT
	ret nz
.script_object
	ld a, TRUE
	ld [wPokeFluteUsed], a
	ld hl, MAPOBJECT_SCRIPT_POINTER
	add hl, bc
	ld a, [hli]
	ld h, [hl]
	ldh [hScriptPos], a
	ld a, h
	ldh [hScriptPos + 1], a
	ld a, [wMapScriptsBank]
	ldh [hScriptBank], a
	ret

.PlayedPokeFluteText:
	text "<PLAYER> played the"
	line "# Flute."
	done

.CatchyTuneText:
	text "Now, that's a"
	line "catchy tune!"
	done
