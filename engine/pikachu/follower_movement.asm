; Pikachu follower: the parts that must live in the map-objects bank
; (movement functions are called with a near pointer). See docs/yellow/pikachu.md.

; Called from ApplyMovementToFollower with a = the movement byte an object
; just started. Queues the player's steps for Pikachu. Preserves bc.
QueuePikachuStep:
	ld e, a
	ldh a, [hMapObjectIndexBuffer]
	and a ; player struct?
	ret nz
	ld a, [wPikachuFollowFlags]
	bit PIKAFOLLOW_ACTIVE_F, a
	ret z
	bit PIKAFOLLOW_ASLEEP_F, a
	ret nz
	ld a, e
	cp movement_step_sleep_1
	ret z
	cp movement_step_end
	ret z
	cp movement_step_bump
	ret z
	cp movement_turn_step_right + 1
	ret c ; turns are not steps
	; reveal Pikachu once the player steps off its spawn tile
	ld hl, wPikachuFollowFlags
	bit PIKAFOLLOW_HIDDEN_F, [hl]
	jr z, .visible
	res PIKAFOLLOW_HIDDEN_F, [hl]
	push bc
	push de
	call GetPikachuFollowerStruct
	jr c, .no_struct
	ld hl, OBJECT_FLAGS1
	add hl, bc
	res INVISIBLE_F, [hl]
.no_struct
	pop de
	pop bc
.visible
	ld hl, wPikachuQueueLength
	ld a, [hl]
	cp PIKACHU_QUEUE_LENGTH
	jr nc, .overflow
	inc [hl]
	push de
	ld e, a
	ld d, 0
	ld hl, wPikachuQueue
	add hl, de
	pop de
	ld [hl], e
	ret

.overflow
	ld hl, wPikachuFollowFlags
	set PIKAFOLLOW_RESET_F, [hl]
	ret

; Returns bc = Pikachu's object struct, or carry if it has none.
GetPikachuFollowerStruct::
	ld a, PIKACHU_FOLLOWER_MAPOBJ
	call GetMapObject
	ld hl, MAPOBJECT_OBJECT_STRUCT_ID
	add hl, bc
	ld a, [hl]
	cp UNASSOCIATED_MAPOBJECT
	scf
	ret z
	call GetObjectStruct
	and a
	ret

; Movement function for SPRITEMOVEDATA_PIKACHU (via HandleMovementData).
; Pikachu keeps one step pending, so it runs the player's previous step and
; trails one tile behind.
GetPikachuNextMovementByte:
	ld hl, wPikachuQueueLength
	ld a, [hl]
	cp 2
	jr c, .wait
	dec [hl]
	ld hl, wPikachuQueue
	ld a, [hl]
	push af
	ld d, h
	ld e, l
	inc hl
rept PIKACHU_QUEUE_LENGTH - 1
	ld a, [hli]
	ld [de], a
	inc de
endr
	pop af
	ret

.wait
	ld a, movement_step_sleep_1
	ret

; Called from _UnfreezeFollowerObject with c = the map object being moved by
; applymovement: Pikachu keeps following a scripted player.
UnfreezePikachuForPlayer:
	ld a, c
	and a ; PLAYER?
	ret nz
	ld a, [wPikachuFollowFlags]
	bit PIKAFOLLOW_ACTIVE_F, a
	ret z
	push bc
	call GetPikachuFollowerStruct
	jr c, .done
	ld hl, OBJECT_FLAGS2
	add hl, bc
	res FROZEN_F, [hl]
.done
	pop bc
	ret
