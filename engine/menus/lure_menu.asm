	const_def
	const HARSH_LURE_F  ; 0
	const POTENT_LURE_F ; 1
	const MALIGN_LURE_F ; 2

CheckForLures:
	xor a
	ldh [hScriptVar], a
	ld a, HARSH_LURE
	ld [wCurKeyItem], a
	call CheckKeyItem
	jr nc, .no_harsh_lure
	ld a, (1 << HARSH_LURE_F)
	ldh [hScriptVar], a
.no_harsh_lure
	ld a, POTENT_LURE
	ld [wCurKeyItem], a
	call CheckKeyItem
	jr nc, .no_potent_lure
	ld hl, hScriptVar
	set POTENT_LURE_F, [hl]
.no_potent_lure
	ld a, MALIGN_LURE
	ld [wCurKeyItem], a
	call CheckKeyItem
	ret nc
	ld hl, hScriptVar
	set MALIGN_LURE_F, [hl]
	ret
