; Yellow's following Pikachu: map object FOLLOWER_PIKACHU, led by the player.

; Map setup after a warp: Pikachu starts on the player's tile.
SpawnFollowingPikachu:
	lb de, 0, 0
	jr _SpawnPikachu

; Map setup after a connection: the old follower is gone; respawn it a
; step behind the player, where it was.
SpawnFollowingPikachuBehind:
	ld a, -1
	ld [wObjectFollow_Leader], a
	ld [wObjectFollow_Follower], a
	ld a, [wPlayerDirection]
	rrca
	rrca
	and 3
	ld hl, .Behind
	add a
	add l
	ld l, a
	adc h
	sub l
	ld h, a
	ld a, [hli]
	ld d, a
	ld e, [hl]
	jr _SpawnPikachu

.Behind: ; x, y offsets, by facing
	db  0, -1 ; DOWN
	db  0,  1 ; UP
	db  1,  0 ; LEFT
	db -1,  0 ; RIGHT

; Show or hide Pikachu to suit the party and the player's state.
RefreshFollowingPikachu::
	call ShouldPikachuFollow
	jr nc, DespawnFollowingPikachu
	call GetFollowingPikachu
	ret nz ; already out
	jr SpawnFollowingPikachu

; After a scripted `follow` (an escort) took over the follow slot.
RejoinFollowingPikachu::
	call DespawnFollowingPikachu
	jr SpawnFollowingPikachu

DespawnFollowingPikachu::
	call GetFollowingPikachu
	ret z
	ld [hl], 0 ; no sprite: stays gone
	ld a, FOLLOWER_PIKACHU
	jmp ApplyDeletionToMapObject

; nz and hl = its sprite if Pikachu's map object is in use on this map.
GetFollowingPikachu:
	ld a, FOLLOWER_PIKACHU
	call GetMapObject
	ld hl, MAPOBJECT_SPRITE
	add hl, bc
	ld a, [hl]
	and a
	ret

; d, e: x, y offset from the player.
_SpawnPikachu:
	call ShouldPikachuFollow
	jr nc, ClearPikachuSlot
	push de
	ld hl, PikachuTemplate
	ld a, FOLLOWER_PIKACHU
	call CopyPlayerObjectTemplate
	ld a, FOLLOWER_PIKACHU
	call GetMapObject
	pop de
	ld hl, MAPOBJECT_X_COORD
	add hl, bc
	ld a, [wXCoord]
	add 4
	add d
	ld [hl], a
	ld hl, MAPOBJECT_Y_COORD
	add hl, bc
	ld a, [wYCoord]
	add 4
	add e
	ld [hl], a
	ld a, FOLLOWER_PIKACHU
	call _CopyObjectStruct
	jr c, ClearPikachuSlot
	; fallthrough

PikachuFollowPlayer:
	lb bc, PLAYER, FOLLOWER_PIKACHU
	farjp StartFollow

; Not out on this map (or no object struct free: try again next map); the
; slot mustn't keep the last map's struct ID, now another object's.
ClearPikachuSlot:
	ld a, FOLLOWER_PIKACHU
	call GetMapObject
	ld hl, MAPOBJECT_SPRITE
	add hl, bc
	ld [hl], 0
	ld hl, MAPOBJECT_OBJECT_STRUCT_ID
	add hl, bc
	ld [hl], -1
	ret

PikachuTemplate:
	def_object_events (no db)
	object_event 0, 0, SPRITE_PIKACHU, SPRITEMOVEDATA_FOLLOWING, 0, 0, -1, PAL_NPC_YELLOW, OBJECTTYPE_SCRIPT, 0, FollowingPikachuScript, -1

; carry if the player walks with their own starter Pikachu, not fainted.
ShouldPikachuFollow:
	ld a, [wPlayerState]
	cp PLAYER_RUN + 1 ; walking or running
	ret nc
	; fallthrough

; carry and hl = party mon if the player's own starter Pikachu, not fainted, is in the party.
FindStarterPikachu:
	ld a, [wPartyCount]
	ld b, a
	inc b
	ld hl, wPartyMon1
	ld de, wPartyMon1OT
.loop
	dec b
	ret z ; nc
	push hl
	push de
	call .IsStarter
	pop de
	pop hl
	ret c
	push bc
	ld bc, PARTYMON_STRUCT_LENGTH
	add hl, bc
	ld bc, wPartyMon2OT - wPartyMon1OT
	push hl
	ld h, d
	ld l, e
	add hl, bc
	ld d, h
	ld e, l
	pop hl
	pop bc
	jr .loop

.IsStarter: ; hl = party mon, de = its OT name
	ld a, [hl]
	cp LOW(PIKACHU)
	jr nz, .no
	push hl
	ld bc, MON_FORM
	add hl, bc
	ld a, [hl]
	pop hl
	and IS_EGG_MASK | EXTSPECIES_MASK
	jr nz, .no
	push hl
	ld bc, MON_ID
	add hl, bc
	ld a, [wPlayerID]
	cp [hl]
	jr nz, .no_pop
	inc hl
	ld a, [wPlayerID + 1]
	cp [hl]
	jr nz, .no_pop
	pop hl
	ld bc, MON_HP
	add hl, bc
	ld a, [hli]
	or [hl]
	jr z, .no
	ld hl, wPlayerName
	ld c, PLAYER_NAME_LENGTH
.name
	ld a, [de]
	cp [hl]
	jr nz, .no
	cp '@'
	jr z, .yes
	inc de
	inc hl
	dec c
	jr nz, .name
.yes
	scf
	ret

.no_pop
	pop hl
.no
	and a
	ret

; Yellow's reactions, by the starter's happiness (Yellow's neutral mood
; column), status and place. Yellow's animated pics: M7.
	const_def
	const PIKAEMOTE_SIDE_BLINK ; happiness <= 50
	const PIKAEMOTE_SAD        ; <= 100
	const PIKAEMOTE_BLINK      ; <= 130
	const PIKAEMOTE_HAPPY      ; <= 160
	const PIKAEMOTE_JUMP       ; <= 200
	const PIKAEMOTE_HEART      ; <= 250
	const PIKAEMOTE_2HEARTS
	const PIKAEMOTE_SLEEP
	const PIKAEMOTE_SICK
	const PIKAEMOTE_SCARED     ; Pokémon Tower

FollowingPikachuScript:
	faceplayer
	callasm GetPikachuEmotion
	ifequalfwd PIKAEMOTE_SLEEP, .quiet
	cry PIKACHU
.quiet
	opentext
	callasm .Print
	waitendtext

.Print:
	ldh a, [hScriptVar]
	ld hl, .Texts
	add a
	add l
	ld l, a
	adc h
	sub l
	ld h, a
	ld a, [hli]
	ld h, [hl]
	ld l, a
	jmp PrintText

.Texts:
	dw .SideBlinkText
	dw .SadText
	dw .BlinkText
	dw .HappyText
	dw .JumpText
	dw .HeartText
	dw .TwoHeartsText
	dw .SleepText
	dw .SickText
	dw .ScaredText

.SideBlinkText:
	text "PIKACHU looked"
	line "away…"
	done

.SadText:
	text "PIKACHU seems a"
	line "little down."
	done

.BlinkText:
	text "PIKACHU blinked"
	line "at you."
	done

.HappyText:
	text "PIKACHU looks"
	line "happy!"
	done

.JumpText:
	text "PIKACHU jumped"
	line "for joy!"
	done

.HeartText:
	text "PIKACHU is very"
	line "fond of you!"
	done

.TwoHeartsText:
	text "PIKACHU loves"
	line "you!"
	done

.SleepText:
	text "PIKACHU is fast"
	line "asleep…"
	done

.SickText:
	text "PIKACHU looks"
	line "unwell…"
	done

.ScaredText:
	text "PIKACHU is"
	line "trembling!"
	done

; hScriptVar = the starter Pikachu's happiness (at least 1), or 0 if it
; isn't in the party.
GetPikachuHappiness::
	call FindStarterPikachu
	ld a, 0 ; no-optimize a = 0 (keeps carry)
	jr nc, .done
	ld de, MON_HAPPINESS
	add hl, de
	ld a, [hl]
	and a
	jr nz, .done
	inc a
.done
	ldh [hScriptVar], a
	ret

GetPikachuEmotion:
	call FindStarterPikachu
	ld c, PIKAEMOTE_HAPPY
	jr nc, .done
	push hl
	ld de, MON_STATUS
	add hl, de
	ld b, [hl]
	pop hl
	ld de, MON_HAPPINESS
	add hl, de
	ld e, [hl]
	ld c, PIKAEMOTE_SLEEP
	ld a, b
	and SLP_MASK
	jr nz, .done
	inc c ; PIKAEMOTE_SICK
	ld a, b
	and a
	jr nz, .done
	inc c ; PIKAEMOTE_SCARED
	ld a, [wMapGroup]
	cp GROUP_POKEMON_TOWER_1F
	jr z, .done
	ld hl, .Thresholds
	ld c, -1
.band
	inc c
	ld a, [hli]
	cp e
	jr c, .band
.done
	ld a, c
	ldh [hScriptVar], a
	ret

.Thresholds:
	db 50, 100, 130, 160, 200, 250, 255

; hScriptVar = the side of the player a following Pikachu stands on
; (DOWN/UP/LEFT/RIGHT), or -1 if it's elsewhere, staying or not out.
GetPikachuSide::
	ld a, -1
	ldh [hScriptVar], a
	ld a, [wObjectFollow_Leader]
	inc a
	ret z ; nobody follows: it stays, or it isn't out
	ld a, FOLLOWER_PIKACHU
	call CheckObjectVisibility
	ret c
	ld hl, OBJECT_MAP_X
	add hl, bc
	ld a, [wPlayerMapX]
	sub [hl]
	ld d, a
	ld hl, OBJECT_MAP_Y
	add hl, bc
	ld a, [wPlayerMapY]
	sub [hl]
	ld e, a
	ld hl, .Sides
.loop
	ld a, [hli]
	cp d
	ld a, [hli]
	jr nz, .next
	cp e
	jr nz, .next
	ld a, [hl]
	ldh [hScriptVar], a
	ret
.next
	inc hl
	cp $80
	jr nz, .loop
	ret

.Sides: ; player - Pikachu: x, y, side
	db  0, -1, DOWN
	db  0,  1, UP
	db  1,  0, LEFT
	db -1,  0, RIGHT
	db $80, $80 ; end

; hScriptVar = TRUE if Pikachu is out and has no status.
CheckPikachuWell::
	xor a ; FALSE
	ldh [hScriptVar], a
	call GetFollowingPikachu
	ret z
	call FindStarterPikachu
	ret nc
	ld de, MON_STATUS
	add hl, de
	ld a, [hl]
	and a
	ret nz
	ld a, TRUE
	ldh [hScriptVar], a
	ret

; hScriptVar = TRUE if Pikachu is out but stays put (PikachuStay).
CheckPikachuStaying::
	xor a ; FALSE
	ldh [hScriptVar], a
	call GetFollowingPikachu
	ret z
	ld a, [wObjectFollow_Leader]
	inc a
	ret nz ; following
	ld a, TRUE
	ldh [hScriptVar], a
	ret

; After pikamove or PikachuStay: Pikachu follows again from where it stands,
; which must be the player's tile or next to it.
PikachuRefollow::
	call GetFollowingPikachu
	ret z
	ld hl, MAPOBJECT_MOVEMENT
	add hl, bc
	ld [hl], SPRITEMOVEDATA_FOLLOWING
	jmp PikachuFollowPlayer

; Pikachu stops following and stands where it is, facing as it does, until
; the next map or RejoinFollowingPikachu.
PikachuStay::
	ld a, FOLLOWER_PIKACHU
	call CheckObjectVisibility
	ret c
	call GetSpriteDirection
	rrca
	rrca
	add SPRITEMOVEDATA_STANDING_DOWN
	push af
	call GetFollowingPikachu
	pop af
	ld hl, MAPOBJECT_MOVEMENT
	add hl, bc
	ld [hl], a
	farjp StopFollow
