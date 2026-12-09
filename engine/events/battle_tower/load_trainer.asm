DEF BTMON_SIZE EQU 9 ; species + personality extspecies/gender/form + item + 4 moves + DV index + personality ability/nature

INCLUDE "data/battle_tower/tiers.asm"

LoadOpponentParty:
; Loads opponent party in wBT_OTMonParty to the OT party.
	ld hl, wBT_OTMonParty
	ld b, BATTLETOWER_PARTY_LENGTH
	; fallthrough
LoadAnyParty:
	xor a
	ld [wOTPartyCount], a
.loop
	push bc
	ld a, [hli]
	ld b, a
	ld a, [hli]
	ld c, a
	call BT_AppendOTMon
	pop bc
	dec b
	jr nz, .loop
	ret

BT_AppendOTMon:
; Appends mon c from set b to OT party. If c is -1, appends a random set b mon.
; Preserves de, hl, b. If c is -1, it is set to the actual resulting index.
	push hl
	push de
	push bc
	ld hl, BattleTowerMons
	ld a, b
	push bc
	call BT_GetTargetTier
	pop bc
	ld a, c
	inc a
	jr nz, .got_mon_index
	call BT_GetTierSize
	call RandomRange
	ld c, a

.got_mon_index
	; hl now points to the correct set. Make it point to the correct index.
	push bc
	ld b, 0
	ld a, BTMON_SIZE
	rst AddNTimes

	; Now we can actually start adding data.
	ld a, [hli]
	ld [wNamedObjectIndex], a ; for later nickname setup
	ld a, [hld]
	ld [wNamedObjectIndex+1], a
	push hl

	; Set de to the relevant partymon struct.
	ld a, [wOTPartyCount]
	ld hl, wOTPartyMon1
	call GetPartyLocation
	ld d, h
	ld e, l
	pop hl

	; Add species byte
	ld bc, 1
	ld a, MON_SPECIES
	call .Copy

	; Add form byte
	ld bc, 1
	ld a, MON_FORM
	call .Copy

	; Add item
	ld bc, 1
	ld a, MON_ITEM
	call .Copy

	; Add moves
	ld bc, NUM_MOVES
	ld a, MON_MOVES
	call .Copy

	push hl
	ld hl, MON_MOVES
	add hl, de
	push de
	push hl
	ld hl, MON_PP
	add hl, de
	ld d, h
	ld e, l
	pop hl
	farcall FillPP
	pop de
	pop hl

	; Look up 3 actual DV bytes from a 1-byte ID
	ld a, [hli]
	ld b, a
	add a
	add b
	push hl
	add LOW(BattleTower_DVSpreads)
	ld l, a
	adc HIGH(BattleTower_DVSpreads)
	sub l
	ld h, a
	ld bc, 3
	ld a, MON_DVS
	call .Copy
	pop hl

	; The 2nd personality byte is specified as part of extspecies
	ld bc, 1
	ld a, MON_PERSONALITY
	call .Copy

	; We're done copying the struct. Now generate the rest.
	; Some of this might seem unnecessary, but is required to
	; make the stats screen look good for rental mons.
	; Happiness is always 255
	ld hl, MON_HAPPINESS
	add hl, de
	ld [hl], MAX_RETURN_HAPPINESS

	; Clear status conditions
	ld hl, MON_STATUS
	add hl, de
	xor a
	ld [hl], a

	; Set capture data
	ld hl, MON_CAUGHTDATA
	add hl, de
	ld a, [wTimeOfDay]
	inc a
	rrca
	rrca
	rrca
	and CAUGHT_TIME_MASK
	or POKE_BALL
	ld [hli], a
	ld a, BATTLETOWER_FORCED_LEVEL
	ld [hli], a
	ld a, BATTLE_TOWER
	ld [hli], a

	; Set EVs
	farcall BT_GetCurTrainer
	call BT_GetEVsForTrainer
	ld hl, MON_EVS
	add hl, de
	ld bc, 6
	rst ByteFill

	; If Speed DV is zero, also set Speed EV to zero
	ld hl, wPartyMon1DefSpeDV - wPartyMon1
	add hl, de
	ld a, [hl]
	and $f
	jr nz, .speed_dv_ok
	ld hl, MON_SPE_EV
	add hl, de
	ld [hl], a

.speed_dv_ok
	; Set up nickname. Species is already in named object index buffer.
	call GetPokemonName
	ld hl, wOTPartyMonNicknames
	ld a, [wOTPartyCount]
	call SkipNames
	ld d, h
	ld e, l
	ld hl, wStringBuffer1
	ld bc, MON_NAME_LENGTH
	rst CopyBytes

	; All done, now we just have to increment the party counter
	ld hl, wOTPartyCount
	inc [hl]
	pop bc

	; Overwrite c with actual set index, assuming it was -1 previously.
	ld a, c
	pop bc
	ld c, a
	pop de
	pop hl
	ret

.Copy:
; Copies bc bytes from hl to de+a. Preserves de but (deliberately) not hl.
	push de
	add e
	ld e, a
	adc d
	sub e
	ld d, a
	rst CopyBytes
	pop de
	ret

BT_GetEVsForTrainer:
; Return EVs for given trainer in a. Value is (CurStreak + CurTrainer) * 16,
; capped at 252 in Battle Tower, and always 252 in Battle Factory.
; If modern EVs are enabled, the EVs are divided by 3 before return.
	ld b, a
	farcall BT_InRentalMode
	jr z, .max

	; If our current streak exceeds 255, just return 252.
	ld a, [wBattleTowerCurStreak]
	and a
	jr nz, .max

	ld a, [wBattleTowerCurStreak + 1]
	add b
	jr c, .max
	cp 16
	jr nc, .max

	; EVs = (current streak + current trainer) * 16
	swap a
	jr DivideModernEVs

.max
	ld a, MODERN_MAX_EV
	; fallthrough
DivideModernEVs:
; Divides a by 3 if modern EVs are enabled. Intended to be run on a classical
; EV input. 252 -> 84, a single stat point below the 510 limit (close enough).
	push bc
	ld b, a
	ld a, [wInitialOptions2]
	and EV_OPTMASK
	cp EVS_OPT_MODERN
	ld a, b
	ld c, 3
	call z, SimpleDivide
	ld a, b ; Quotient if zero, otherwise a no-op.
	pop bc
	ret

BT_GetTargetTier:
; Set hl to target tier a. If higher than the amount of tiers, gives the last tier.
	cp BATTLETOWER_NUM_TIERS
	jr c, .ok
	ld a, BATTLETOWER_NUM_TIERS - 1
.ok
	inc a
	ld hl, BattleTowerMons
	ld bc, BTMON_SIZE
	ld d, a
.loop
	dec d
	ret z
.loop_inner
	ld a, [hl]
	inc a
	jr z, .next
	add hl, bc
	jr .loop_inner
.next
	inc hl
	jr .loop

BT_GetTierSize:
; Return size of battle tower tier in hl
	ld bc, BTMON_SIZE
	push hl
	ld d, 0
.loop
	ld a, [hl]
	inc a
	jr z, .done
	add hl, bc
	inc d
	jr .loop
.done
	pop hl
	ld a, d
	ret

INCLUDE "data/battle_tower/parties.asm"
INCLUDE "data/battle_tower/dvs.asm"
