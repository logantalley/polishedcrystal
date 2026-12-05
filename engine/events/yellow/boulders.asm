YellowCheckBoulderAt::
; Yellow's CheckBoulderCoords for boulder switches (Victory Road).
; Usage in a script:
;	callasm YellowCheckBoulderAt
;	db x, y
;	iftrue .on_switch
; hScriptVar = TRUE if a resting Strength boulder is on map square (x, y).
	call GetScriptByte
	add 4
	ld b, a
	call GetScriptByte
	add 4
	ld c, a
	xor a
	ldh [hScriptVar], a
	ld de, wPlayerStruct
	ld a, NUM_OBJECT_STRUCTS
.loop
	push af
	ld hl, OBJECT_SPRITE
	add hl, de
	ld a, [hl]
	and a
	jr z, .next
	ld hl, OBJECT_MOVEMENT_TYPE
	add hl, de
	ld a, [hl]
	cp SPRITEMOVEDATA_STRENGTH_BOULDER
	jr nz, .next
	ld hl, OBJECT_WALKING
	add hl, de
	ld a, [hl]
	cp STANDING
	jr nz, .next
	ld hl, OBJECT_MAP_X
	add hl, de
	ld a, [hli]
	cp b
	jr nz, .next
	ld a, [hl] ; OBJECT_MAP_Y
	cp c
	jr nz, .next
	pop af
	ld a, TRUE
	ldh [hScriptVar], a
	ret

.next
	ld hl, OBJECT_LENGTH
	add hl, de
	ld d, h
	ld e, l
	pop af
	dec a
	jr nz, .loop
	ret
