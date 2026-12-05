; Yellow's Pikachu follower: spawning, despawning, talking, mood.
; See docs/yellow/pikachu.md. The movement queue is in follower_movement.asm.

PikachuFollower_Sync::
; Called from PlayerEvents (no script running, player between steps).
	call PikachuFollower_Validate
	ld hl, wPikachuFollowFlags
	bit PIKAFOLLOW_RESET_F, [hl]
	jr z, .no_reset
	call PikachuFollower_Despawn
.no_reset
	call ShouldPikachuFollow
	ld a, [wPikachuFollowFlags]
	jr nc, .should_not
	bit PIKAFOLLOW_ACTIVE_F, a
	ret nz
	jmp PikachuFollower_Spawn

.should_not
	bit PIKAFOLLOW_ACTIVE_F, a
	ret z
	; fallthrough

PikachuFollower_Despawn:
	ld a, [wPikachuFollowFlags]
	bit PIKAFOLLOW_ACTIVE_F, a
	jr z, .clear
	ld a, PIKACHU_FOLLOWER_MAPOBJ
	call DeleteObjectStruct
.clear
	call PikachuFollower_ClearMapObject
	ld a, [wPikachuFollowFlags]
	and 1 << PIKAFOLLOW_SPAWN_BEHIND_F
	ld [wPikachuFollowFlags], a
	xor a
	ld [wPikachuQueueLength], a
	ret

PikachuFollower_ClearMapObject:
	ld a, PIKACHU_FOLLOWER_MAPOBJ
	call GetMapObject
	ld hl, MAPOBJECT_SPRITE
	add hl, bc
	ld a, [hl]
	cp SPRITE_PIKACHU
	ret nz
	ld [hl], 0
	ld hl, MAPOBJECT_OBJECT_STRUCT_ID
	add hl, bc
	ld [hl], UNASSOCIATED_MAPOBJECT
	ret

PikachuFollower_Validate:
; Clear PIKAFOLLOW_ACTIVE_F if a warp or connection removed the follower.
	ld a, [wPikachuFollowFlags]
	bit PIKAFOLLOW_ACTIVE_F, a
	ret z
	ld a, PIKACHU_FOLLOWER_MAPOBJ
	call GetMapObject
	ld hl, MAPOBJECT_SPRITE
	add hl, bc
	ld a, [hl]
	cp SPRITE_PIKACHU
	jr nz, .gone
	ld hl, MAPOBJECT_OBJECT_STRUCT_ID
	add hl, bc
	ld a, [hl]
	cp UNASSOCIATED_MAPOBJECT
	jr z, .gone
	call GetObjectStruct
	ld hl, OBJECT_MAP_OBJECT_INDEX
	add hl, bc
	ld a, [hl]
	cp PIKACHU_FOLLOWER_MAPOBJ
	jr nz, .gone
	ld hl, OBJECT_SPRITE
	add hl, bc
	ld a, [hl]
	cp SPRITE_PIKACHU
	ret z
.gone
	ld hl, wPikachuFollowFlags
	res PIKAFOLLOW_ACTIVE_F, [hl]
	res PIKAFOLLOW_HIDDEN_F, [hl]
	res PIKAFOLLOW_ASLEEP_F, [hl]
	jr PikachuFollower_ClearMapObject

PikachuFollower_Spawn:
	ld a, PIKACHU_FOLLOWER_MAPOBJ
	call GetMapObject
	ld d, b
	ld e, c
	ld hl, PikachuFollowerTemplate
	ld bc, MAPOBJECT_LENGTH
	rst CopyBytes

	xor a
	ld [wPikachuQueueLength], a
	ld a, [wPlayerMapX]
	ld d, a
	ld a, [wPlayerMapY]
	ld e, a
	ld hl, wPikachuFollowFlags
	bit PIKAFOLLOW_SPAWN_BEHIND_F, [hl]
	jr z, .got_coords
	; one tile behind the player, with the step toward the player pending
	ld a, [wPlayerDirection]
	rrca
	rrca
	and %11
	ld c, a
	add movement_step_down
	ld [wPikachuQueue], a
	ld a, 1
	ld [wPikachuQueueLength], a
	ld a, c
	and a ; DOWN
	jr nz, .not_down
	dec e
	jr .got_coords
.not_down
	dec a ; UP
	jr nz, .not_up
	inc e
	jr .got_coords
.not_up
	dec a ; LEFT
	jr nz, .right
	inc d
	jr .got_coords
.right
	dec d
.got_coords
	push de
	ld a, PIKACHU_FOLLOWER_MAPOBJ
	call GetMapObject
	pop de
	ld hl, MAPOBJECT_X_COORD
	add hl, bc
	ld [hl], d
	ld hl, MAPOBJECT_Y_COORD
	add hl, bc
	ld [hl], e

	ld a, PIKACHU_FOLLOWER_MAPOBJ
	call _CopyObjectStruct
	ld a, PIKACHU_FOLLOWER_MAPOBJ
	call GetMapObject
	ld hl, MAPOBJECT_OBJECT_STRUCT_ID
	add hl, bc
	ld a, [hl]
	cp UNASSOCIATED_MAPOBJECT
	jr z, .no_struct

	call GetObjectStruct
	ld a, [wPlayerDirection]
	ld hl, OBJECT_DIRECTION
	add hl, bc
	ld [hl], a
	ld hl, OBJECT_FACING
	add hl, bc
	ld [hl], a
	ld hl, wPikachuFollowFlags
	ld a, [hl]
	bit PIKAFOLLOW_SPAWN_BEHIND_F, a
	res PIKAFOLLOW_SPAWN_BEHIND_F, [hl]
	set PIKAFOLLOW_ACTIVE_F, [hl]
	ret nz
	; on the player's tile: invisible until the player steps away
	set PIKAFOLLOW_HIDDEN_F, [hl]
	ld hl, OBJECT_FLAGS1
	add hl, bc
	set INVISIBLE_F, [hl]
	ret

.no_struct
	; every object struct is in use; try again next frame
	jmp PikachuFollower_ClearMapObject

PikachuFollowerTemplate:
	db UNASSOCIATED_MAPOBJECT ; object struct id
	db SPRITE_PIKACHU
	db 0, 0 ; y, x (filled in)
	db SPRITEMOVEDATA_PIKACHU
	db 0 ; radius
	db 0 ; palette (sprite default)
	dn -1 & $f, OBJECTTYPE_SCRIPT ; time of day, type
	db 0 ; sight range
	dw 0 ; script (TryObjectEvent routes talking to PikachuTalkScript)
	dw -1 ; event flag
	assert @ - PikachuFollowerTemplate == MAPOBJECT_LENGTH

PikachuFollowerConnection::
; Map setup command for map connections.
	ld hl, wPikachuFollowFlags
	bit PIKAFOLLOW_ACTIVE_F, [hl]
	ret z
	set PIKAFOLLOW_SPAWN_BEHIND_F, [hl]
	ret

ShouldPikachuFollow:
; Return carry if the starter Pikachu should walk behind the player.
	ld de, EVENT_PIKACHU_OUT_OF_BALL
	ld b, CHECK_FLAG
	call EventFlagAction
	ret z ; nc
	ld de, EVENT_PIKACHU_HIDDEN
	ld b, CHECK_FLAG
	call EventFlagAction
	jr nz, .no
	ld a, [wPlayerState]
	cp PLAYER_RUN + 1
	ret nc ; biking, surfing, ...
	call FindStarterPikachu
	ret nc
	; alive?
	ld hl, wPartyMon1HP
	call GetPartyLocation
	ld a, [hli]
	or [hl]
	ret z ; nc
	scf
	ret

.no
	and a
	ret

FindStarterPikachu::
; Return carry and a = party index of the starter Pikachu
; (species PIKACHU with the player's OT ID and name), like Yellow.
	ld a, [wPartyCount]
	and a
	ret z
	ld c, 0
.loop
	push bc
	ld a, c
	call IsPartyMonStarterPikachu
	pop bc
	ld a, c
	ret c
	inc c
	ld a, [wPartyCount]
	cp c
	jr nz, .loop
	and a
	ret

IsPartyMonStarterPikachu::
; Return carry if party mon a is the starter Pikachu.
	ld c, a
	ld hl, wPartyMon1Species
	call GetPartyLocation
	ld a, [hl]
	cp LOW(PIKACHU)
	jr nz, .no
	push hl
	ld de, MON_EXTSPECIES - MON_SPECIES
	add hl, de
	ld a, [hl]
	pop hl
	and EXTSPECIES_MASK
	assert HIGH(PIKACHU) == 0
	jr nz, .no
	ld de, MON_ID - MON_SPECIES
	add hl, de
	ld a, [wPlayerID]
	cp [hl]
	jr nz, .no
	inc hl
	ld a, [wPlayerID + 1]
	cp [hl]
	jr nz, .no
	ld a, c
	ld hl, wPartyMonOTs
	ld bc, wPartyMon2OT - wPartyMon1OT
	rst AddNTimes
	ld de, wPlayerName
	ld b, PLAYER_NAME_LENGTH
.name_loop
	ld a, [de]
	cp [hl]
	jr nz, .no
	cp '@'
	jr z, .yes
	inc de
	inc hl
	dec b
	jr nz, .name_loop
.yes
	scf
	ret

.no
	and a
	ret

; Specials

PikachuFollowerAppear:
; special: Pikachu comes out of its ball and stands behind the player now
; (Oak's lab). Sets EVENT_PIKACHU_OUT_OF_BALL.
	ld de, EVENT_PIKACHU_OUT_OF_BALL
	ld b, SET_FLAG
	call EventFlagAction
	call PikachuFollower_Validate
	call PikachuFollower_Despawn
	call ShouldPikachuFollow
	ret nc
	ld hl, wPikachuFollowFlags
	set PIKAFOLLOW_SPAWN_BEHIND_F, [hl]
	call PikachuFollower_Spawn
	ld a, PIKACHU_FOLLOWER_MAPOBJ
	ldh [hLastTalked], a
	ret

PikachuFollowerHide:
; special: remove the follower for the rest of the current script (it comes
; back on the player's tile once the script ends). For scenes where Yellow
; moves Pikachu out of an NPC's way.
	call PikachuFollower_Validate
	jmp PikachuFollower_Despawn

CheckPikachuFollowing:
; special: hScriptVar = TRUE if Pikachu is walking behind the player
; (the follower is out, or would be at the next idle frame).
	call ShouldPikachuFollow
	ld a, FALSE
	jr nc, .done
	inc a ; TRUE
.done
	ldh [hScriptVar], a
	ret

PikachuFallAsleep:
; special: Jigglypuff's song (Pewter Pokécenter). A visible follower falls
; asleep where it stands until you talk to it or leave the map.
; hScriptVar = TRUE if it did.
	call PikachuFollower_Validate
	ld hl, wPikachuFollowFlags
	xor a
	bit PIKAFOLLOW_ACTIVE_F, [hl]
	jr z, .done
	bit PIKAFOLLOW_HIDDEN_F, [hl]
	jr nz, .done
	set PIKAFOLLOW_ASLEEP_F, [hl]
	ld a, PIKACHU_FOLLOWER_MAPOBJ
	ldh [hLastTalked], a
	ld a, TRUE
.done
	ldh [hScriptVar], a
	ret

CheckPikachuShown:
; special: hScriptVar = TRUE if the follower is out and visible now
	call PikachuFollower_Validate
	ld a, [wPikachuFollowFlags]
	and (1 << PIKAFOLLOW_ACTIVE_F) | (1 << PIKAFOLLOW_HIDDEN_F)
	cp 1 << PIKAFOLLOW_ACTIVE_F
	ld a, FALSE
	jr nz, .done
	inc a ; TRUE
.done
	ldh [hScriptVar], a
	ret

CheckPikachuSurfer:
; special: hScriptVar = TRUE if the starter Pikachu follows you and knows Surf
; (Yellow's BIT_PIKACHU_SPAWN_SURFING, Summer Beach House)
	call ShouldPikachuFollow
	jr nc, .no
	call FindStarterPikachu
	ld hl, wPartyMon1Moves
	call GetPartyLocation
	ld b, NUM_MOVES
.loop
	ld a, [hli]
	cp SURF
	jr z, .yes
	dec b
	jr nz, .loop
.no
	xor a ; FALSE
	jr .done
.yes
	ld a, TRUE
.done
	ldh [hScriptVar], a
	ret

CheckPikachuAsleep:
; special: hScriptVar = TRUE while the follower sleeps (Yellow's
; CheckPikachuFollowingPlayer in the Pewter Pokécenter)
	ld a, [wPikachuFollowFlags]
	bit PIKAFOLLOW_ASLEEP_F, a
	ld a, FALSE
	jr z, .done
	inc a ; TRUE
.done
	ldh [hScriptVar], a
	ret

CheckPikachuHappiness:
; special: hScriptVar = the starter Pikachu's happiness (0 if it is not in
; the party). Yellow's wPikachuHappiness thresholds work unchanged.
	call FindStarterPikachu
	jr c, .found
	xor a
	jr .done
.found
	ld hl, wPartyMon1Happiness
	call GetPartyLocation
	ld a, [hl]
.done
	ldh [hScriptVar], a
	ret

; Mood (Yellow's wPikachuMood, $80 = neutral)

GetPikachuMood::
	ld a, [wPikachuMood]
	and a
	ret nz
	ld a, PIKACHU_MOOD_NEUTRAL
	ret

PikachuMoodFromHappinessEvent::
; Called from ChangeHappiness with c = HAPPINESS_* and wCurPartyMon set.
; Applies Yellow's PikachuMoods targets when the mon is the starter Pikachu.
	ld a, c
	push bc
	ld hl, .MoodTargets
.find
	ld a, [hli]
	cp -1
	jr z, .done
	cp c
	ld a, [hli]
	jr nz, .find
	ld b, a ; target mood
	ld a, [wCurPartyMon]
	push bc
	call IsPartyMonStarterPikachu
	pop bc
	jr nc, .done
	call GetPikachuMood
	ld c, a
	ld a, b
	cp PIKACHU_MOOD_NEUTRAL
	jr z, .decay
	jr c, .lower
	; raise to the target
	ld a, c
	cp b
	jr nc, .done
	jr .set

.lower
	ld a, c
	cp b
	jr c, .done
.set
	ld a, b
	ld [wPikachuMood], a
.done
	pop bc
	ret

.decay
	; steps (and neutral events) drift the mood back toward neutral
	ld a, c
	cp PIKACHU_MOOD_NEUTRAL
	jr z, .done
	jr c, .below
	sub 4
	cp PIKACHU_MOOD_NEUTRAL
	jr nc, .store
	ld a, PIKACHU_MOOD_NEUTRAL
	jr .store
.below
	add 4
	cp PIKACHU_MOOD_NEUTRAL
	jr c, .store
	ld a, PIKACHU_MOOD_NEUTRAL
.store
	ld [wPikachuMood], a
	jr .done

.MoodTargets:
; PC happiness event, Yellow mood target (engine/events/pikachu_happiness.asm)
	db HAPPINESS_GAINLEVEL,         $8a
	db HAPPINESS_GAINLEVELATHOME,   $8a
	db HAPPINESS_USEDVITAMIN,       $83
	db HAPPINESS_REVIVALHERB,       $83
	db HAPPINESS_LEARNMOVE,         $94
	db HAPPINESS_FAINTED,           $6c
	db HAPPINESS_BEATENBYSTRONGFOE, $6c
	db HAPPINESS_POISONFAINT,       $62
	db HAPPINESS_STEP,              PIKACHU_MOOD_NEUTRAL
	db -1

; Pikachu-specific rules

PikachuRefusesEvoStone::
; Called from EvoStoneEffect for wCurPartyMon and wCurItem.
; Return carry (after Yellow's "is refusing!") for the starter Pikachu and a
; Thunder Stone.
	ld a, [wCurItem]
	cp THUNDERSTONE
	jr nz, .no
	ld a, [wCurPartyMon]
	call IsPartyMonStarterPikachu
	ret nc
	ld a, [wCurPartyMon]
	ld hl, wPartyMonNicknames
	call GetNickname
	ld c, LOW(PIKACHU)
	ld b, PLAIN_FORM
	call PlayMonCry
	ld hl, .RefusingText
	call PrintText
	ld a, $82 ; Yellow's mood after refusing
	ld [wPikachuMood], a
	scf
	ret

.no
	and a
	ret

.RefusingText:
	text_ram wStringBuffer1
	text_start
	line "is refusing!"
	prompt

; Talking

PikachuTalkScript::
	faceplayer
	special PikachuGetEmotion ; wPikachuEmotion; hScriptVar = emote or -1
	ifequalfwd -1, .no_emote
	loademote EMOTE_FROM_MEM
	applymovementlasttalked .ShowEmote
	pause 20
	applymovementlasttalked .HideEmote
.no_emote
	opentext
	special PikachuShowEmotion
	waitbutton
	special PikachuClosePortrait
	closetext
	end

.ShowEmote:
	show_emote
	step_sleep_1
	step_end

.HideEmote:
	hide_emote
	step_sleep_1
	step_end

INCLUDE "engine/pikachu/emotions.asm"
