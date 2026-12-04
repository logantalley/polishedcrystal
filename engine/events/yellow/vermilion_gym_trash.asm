; Yellow Vermilion Gym trash-can puzzle (engine/events/hidden_events/vermilion_gym_trash*.asm).
; Can indices are Yellow's: x-major, (1,7)=0 (1,9)=1 (1,11)=2 (3,7)=3 ... (9,11)=14.
; wVermilionGymTrashCan1 = first lock can; once the 1st lock is open,
; wVermilionGymTrashCan1/2 hold the two cans that may hold the 2nd lock.

VermilionGymSampleFirstTrashCan::
; Yellow: Random & $e (only even-numbered cans hold the first switch).
	ldh a, [rWBK]
	push af
	ld a, BANK(wVermilionGymTrashCan1)
	ldh [rWBK], a
	call Random
	and $e
	ld [wVermilionGymTrashCan1], a
	pop af
	ldh [rWBK], a
	ret

; In: hScriptVar = can index.
; Out: hScriptVar = 0 (only trash), 1 (1st lock opened),
;      2 (2nd lock opened), 3 (wrong can: locks reset).
VermilionGymCheckTrashCan::
	ldh a, [rWBK]
	push af
	ld a, BANK(wVermilionGymTrashCan1)
	ldh [rWBK], a
	ldh a, [hScriptVar]
	ld b, a
	eventflagcheck EVENT_2ND_LOCK_OPENED
	ld a, 0 ; no-optimize a = 0
	jr nz, .done
	eventflagcheck EVENT_1ST_LOCK_OPENED
	jr nz, .second
	ld a, [wVermilionGymTrashCan1]
	cp b
	ld a, 0 ; no-optimize a = 0
	jr nz, .done
	eventflagset EVENT_1ST_LOCK_OPENED
	call .SampleSecond
	ld a, 1
	jr .done

.second
	ld a, [wVermilionGymTrashCan1]
	cp b
	jr z, .open_second
	ld a, [wVermilionGymTrashCan2]
	cp b
	jr z, .open_second
	eventflagreset EVENT_1ST_LOCK_OPENED
	call Random
	and $e
	ld [wVermilionGymTrashCan1], a
	ld a, 3
	jr .done

.open_second
	eventflagset EVENT_2ND_LOCK_OPENED
	ld a, 2
.done
	ldh [hScriptVar], a
	pop af
	ldh [rWBK], a
	ret

.SampleSecond:
; b = first can. Picks one of Yellow's GymTrashCans3c pairs (Yellow's
; 3-entry rows sample from out-of-range offsets because of a bug; here
; they pick one of their three pairs).
	ld hl, .Table
	ld a, b
	add a
	add a
	add a
	add b ; *9
	ld c, a
	ld b, 0
	add hl, bc
	ld a, [hli]
	push hl
	call RandomRange
	pop hl
	add a
	ld c, a
	ld b, 0
	add hl, bc
	ld a, [hli]
	ld [wVermilionGymTrashCan1], a
	ld a, [hl]
	ld [wVermilionGymTrashCan2], a
	ret

.Table:
; count, then four pairs of cans that hold the second switch
	db 4,  1,  3,   3,  1,   1, -1,   3, -1 ;  0
	db 3,  0,  2,   2,  4,   4,  0,  -1, -1 ;  1
	db 4,  1,  5,   5,  1,   1, -1,   5, -1 ;  2
	db 3,  0,  4,   4,  6,   6,  0,  -1, -1 ;  3
	db 4,  1,  3,   3,  1,   5,  5,   7,  7 ;  4
	db 3,  2,  4,   4,  8,   8,  2,  -1, -1 ;  5
	db 3,  3,  7,   7,  9,   9,  3,  -1, -1 ;  6
	db 4,  4,  8,   6, 10,   8,  4,  10,  6 ;  7
	db 3,  5,  7,   7, 11,  11,  5,  -1, -1 ;  8
	db 3,  6, 10,  10, 12,  12,  6,  -1, -1 ;  9
	db 4,  7,  9,   9,  7,  11, 13,  13, 11 ; 10
	db 3,  8, 10,  10, 14,  14,  8,  -1, -1 ; 11
	db 4,  9, 13,  13,  9,   9, -1,  13, -1 ; 12
	db 3, 10, 12,  12, 14,  14, 10,  -1, -1 ; 13
	db 4, 11, 13,  13, 11,  11, -1,  13, -1 ; 14
