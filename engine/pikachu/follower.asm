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
RejoinFollowingPikachu:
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
	ret nc
	push de
	ld hl, .Template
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
	jr c, .no_room
	lb bc, PLAYER, FOLLOWER_PIKACHU
	farjp StartFollow

.no_room ; all object structs in use: try again next map
	call GetFollowingPikachu
	ld [hl], 0
	ret

.Template:
	def_object_events (no db)
	object_event 0, 0, SPRITE_MON_ICON, SPRITEMOVEDATA_FOLLOWING, 0, PIKACHU, -1, PAL_MON_YELLOW, OBJECTTYPE_SCRIPT, NO_FORM, FollowingPikachuScript, -1

; carry if the player walks with their own starter Pikachu, not fainted.
ShouldPikachuFollow:
	ld a, [wPlayerState]
	cp PLAYER_RUN + 1 ; walking or running
	ret nc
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

FollowingPikachuScript:
	showcrytext .Text, PIKACHU
	end

.Text:
	text "PIKACHU: Pika!"
	done
