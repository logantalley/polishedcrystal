ShuffleRange:
; Generates shuffled array from 0 to c-1 in hl.
	push hl
	ld b, c
	xor a
.index_loop
	ld [hli], a
	inc a
	dec b
	jr nz, .index_loop
	pop hl
.shuffle_loop
	dec c
	ret z
	ld b, 0
	ld a, c
	inc a
	call RandomRange
	push hl
	push bc
	ld c, a
	push hl
	add hl, bc
	ld d, h
	ld e, l
	pop hl
	pop bc
	add hl, bc
	ld a, [de]
	ld b, [hl]
	ld [hl], a
	ld a, b
	ld [de], a
	pop hl
	jr .shuffle_loop
