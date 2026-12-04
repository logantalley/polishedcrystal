; Yellow story helpers for area 1 (Pallet, Viridian, Pewter, Routes 1/2/22).

; Yellow's wRivalStarter is kept in two event flags (no extra WRAM, no save
; layout change):
;   neither set                   -> RIVAL_STARTER_JOLTEON  (1)
;   EVENT_RIVAL_STARTER_FLAREON   -> RIVAL_STARTER_FLAREON  (2)
;   EVENT_RIVAL_STARTER_VAPOREON  -> RIVAL_STARTER_VAPOREON (3)
; Oak's Lab: Blue takes Eevee (Jolteon); the lab battle sets Flareon (player
; won) or Vaporeon (player lost); beating Blue on Route 22 (1st battle) turns
; Flareon back into Jolteon.
;
; special YellowGetRivalStarter: hScriptVar = 1/2/3 as above, so a script can do
;	special YellowGetRivalStarter
;	ifequal RIVAL_STARTER_FLAREON, .Flareon
;	ifequal RIVAL_STARTER_VAPOREON, .Vaporeon
; (RIVAL_STARTER_* are in constants/yellow_area1_constants.asm)

YellowGetRivalStarter:
	ld de, EVENT_RIVAL_STARTER_VAPOREON
	ld b, CHECK_FLAG
	call EventFlagAction
	ld a, RIVAL_STARTER_VAPOREON
	jr nz, .done
	ld de, EVENT_RIVAL_STARTER_FLAREON
	ld b, CHECK_FLAG
	call EventFlagAction
	ld a, RIVAL_STARTER_FLAREON
	jr nz, .done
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
