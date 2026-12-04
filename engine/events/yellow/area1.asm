; Yellow story helpers for area 1 (Pallet, Viridian, Pewter, Routes 1/2/22).

; Yellow's wRivalStarter (ram/wramx.asm, saved with the game):
;   RIVAL_STARTER_JOLTEON (1), RIVAL_STARTER_FLAREON (2), RIVAL_STARTER_VAPOREON (3)
; Oak's Lab: Blue takes Eevee (Jolteon); the lab battle sets Flareon (player
; won) or Vaporeon (player lost); beating Blue on Route 22 (1st battle) turns
; Flareon into Jolteon. Scripts may `readmem wRivalStarter` directly.
;
; special YellowGetRivalStarter: hScriptVar = wRivalStarter, with an unset
; value (0, before the lab) read as RIVAL_STARTER_JOLTEON:
;	special YellowGetRivalStarter
;	ifequal RIVAL_STARTER_FLAREON, .Flareon
;	ifequal RIVAL_STARTER_VAPOREON, .Vaporeon
; (RIVAL_STARTER_* are in constants/yellow_area1_constants.asm)

YellowGetRivalStarter:
	ld a, [wRivalStarter]
	cp RIVAL_STARTER_FLAREON
	jr z, .done
	cp RIVAL_STARTER_VAPOREON
	jr z, .done
	ld a, RIVAL_STARTER_JOLTEON
.done
	ldh [hScriptVar], a
	ret

; special YellowCountDexOwned: hScriptVar = number of species owned (max 255).
YellowCountDexOwned:
	farcall Pokedex_CountSeenOwn
	ld hl, wTempDexOwn ; big endian
	ld a, [hli]
	and a
	ld a, [hl]
	jr z, .ok
	ld a, $ff
.ok
	ldh [hScriptVar], a
	ret
