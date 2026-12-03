GenerateWildForm:
	push hl
	push de
	push bc
	ld a, [wWildMonForm]
	ld b, a
	and FORM_MASK
	ld a, b
	jr nz, .done
	ld a, [wTempEnemyMonSpecies]
	ld c, a
	ld hl, RandomWildSpeciesForms
.loop
	; Check species
	ld a, [hli]
	and a
	jr z, .ok
	cp c
	; Load and increase hl before jumping so we have a consistent hl value after
	ld a, [hli]
	jr nz, .next

	; Check extspecies
	xor b
	and EXTSPECIES_MASK
	jr z, .ok
.next
	inc hl
	inc hl
	jr .loop
.ok
	call IndirectHL
.done
	ld [wCurForm], a
	jmp PopBCDEHL

MACRO random_wild_form
	if _NARG == 3
		dp \1, \2
		dw \3
	else
		dp \1
		dw \2
	endc
ENDM

RandomWildSpeciesForms:
	random_wild_form UNOWN,       .Unown
	random_wild_form MAGIKARP,    .Magikarp
	random_wild_form EKANS,       .EkansArbok
	random_wild_form ARBOK,       .EkansArbok
	random_wild_form DUNSPARCE,   .Dudunsparce
	random_wild_form DUDUNSPARCE, .Dudunsparce
	dbw 0,        .Default

.Unown:
	; Random Unown letter
	ld a, NUM_UNOWN
	jr .RandomForm

.Magikarp:
	; Random Magikarp pattern
	ld a, NUM_MAGIKARP
	jr .RandomForm

.EkansArbok:
	; Random Arbok form (if not already specified)
	assert ARBOK_JOHTO_FORM == 1 && ARBOK_KANTO_FORM == 2
	ld a, 2
	; fallthrough
.RandomForm:
	call BattleRandomRange
	inc a
	ret

.Dudunsparce:
	; Random Dudunsparce form (if not already specified)
	ld a, 25
	call BattleRandomRange
	and a
	ld a, DUDUNSPARCE_THREE_SEGMENT_FORM
	ret z
	assert DUDUNSPARCE_THREE_SEGMENT_FORM - 1 == DUDUNSPARCE_TWO_SEGMENT_FORM
	dec a
	ret

.Default:
	ld a, [wWildMonForm]
	and EXTSPECIES_MASK
	inc a ; or PLAIN_FORM
	ret
