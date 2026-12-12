; Lt. Surge's trash cans: the 1st lock's can is random, the 2nd's is next to it.
SampleVermilionGymTrashCans:
	ldh a, [rWBK]
	push af
	ld a, BANK(wVermilionGymTrashCan1)
	ldh [rWBK], a
.loop
	call Random
	ld e, a
	swap e
	and $f
	jr z, .loop
	dec a
	ld [wVermilionGymTrashCan1], a
	add a
	add a
	ld c, a
	ld a, e
	and %11
	add c
	ld c, a
	ld b, 0
	ld hl, .Neighbors
	add hl, bc
	ld a, [hl]
	ld [wVermilionGymTrashCan2], a
	pop af
	ldh [rWBK], a
	ret

.Neighbors: ; can = row * 5 + col at (1 + 2 * col, 7 + 2 * row); left, right, up, down
	db  1,  1,  5,  5
	db  0,  2,  6,  6
	db  1,  3,  7,  7
	db  2,  4,  8,  8
	db  3,  3,  9,  9
	db  6,  6,  0, 10
	db  5,  7,  1, 11
	db  6,  8,  2, 12
	db  7,  9,  3, 13
	db  8,  8,  4, 14
	db 11, 11,  5,  5
	db 10, 12,  6,  6
	db 11, 13,  7,  7
	db 12, 14,  8,  8
	db 13, 13,  9,  9

; hScriptVar = whether the faced can hides the next lock's switch
CheckVermilionGymTrashCan:
	ldh a, [rWBK]
	push af
	ld a, BANK(wVermilionGymTrashCan1)
	ldh [rWBK], a
	eventflagcheck EVENT_1ST_LOCK_OPENED
	ld hl, wVermilionGymTrashCan1
	jr z, .got_can
	inc hl
.got_can
	push hl
	call GetFacingTileCoord
	pop hl
	ld a, d
	sub 5
	srl a
	ld d, a
	ld a, e
	sub 11
	srl a
	ld e, a
	add a
	add a
	add e
	add d
	cp [hl]
	ld a, FALSE ; no-optimize a = 0 (keeps z)
	jr nz, .done
	inc a ; TRUE
.done
	ldh [hScriptVar], a
	pop af
	ldh [rWBK], a
	ret
