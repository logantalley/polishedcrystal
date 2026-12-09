Special_BattleTower_Battle:
	xor a
	ld [wBattleTowerBattleEnded], a
.loop
	call RunBattleTowerTrainer
	call DelayFrame
	ld a, [wBattleTowerBattleEnded]
	and a
	ret nz
	jr .loop

RunBattleTowerTrainer:
	ld a, [wOptions2]
	push af
	; force Set mode
	ld hl, wOptions2
	res BATTLE_SWITCH, [hl]
	res BATTLE_PREDICT, [hl]

	ld a, [wInBattleTowerBattle]
	push af
	ld a, TRUE
	ld [wInBattleTowerBattle], a

	xor a
	ld [wLinkMode], a
	ld [wTrainerPal], a
	farcall HealParty
	farcall PopulateBattleTowerTeam

	farcall StartBattle

	farcall LoadPokemonData
	farcall HealParty
	ld a, [wBattleResult]
	and a
	ld b, BTCHALLENGE_LOST
	jr nz, _RunBattleTowerTrainer_GotResult

	; Display awarded BP for the battle (saved after conclusion)
	call BT_GetCurTrainer
	farcall BT_GetPointsForTrainer
	add '0'
	ld hl, wStringBuffer1
	ld [hli], a
	ld [hl], '@'
	call BT_IncrementCurTrainer
	; fallthrough
_RunBattleTowerTrainer:
	cp BATTLETOWER_STREAK_LENGTH
	ld b, BTCHALLENGE_WON
	jr z, _RunBattleTowerTrainer_GotResult

	; Convert total winstreak to determine next battle number
	inc a
	push af
	call BT_GetCurStreakAddr
	pop af
	inc hl
	add [hl]
	ld [wStringBuffer3 + 1], a
	dec hl
	ld a, [hl]
	adc 0
	ld [wStringBuffer3], a

	; Check if we're battling the Tycoon/Head/etc. If so, give a special msg.
	call BT_GetCurTrainerIndex
	cp BATTLETOWER_NUM_TRAINERS
	ld b, BTCHALLENGE_FACILITYBRAIN
	jr nc, _RunBattleTowerTrainer_GotResult
	ld b, BTCHALLENGE_NEXT

_RunBattleTowerTrainer_GotResult:
	ld a, b
	ldh [hScriptVar], a
	pop af
	ld [wInBattleTowerBattle], a
	pop af
	ld [wOptions2], a
	ld a, TRUE
	ld [wBattleTowerBattleEnded], a
	ret

BT_InRentalMode:
; Returns z if we're in rental mode.
	push de
	push bc
	call BT_GetBattleMode
	pop bc
	pop de
	jr c, .not_rental_mode
	cp BATTLETOWER_RENTALMODE
	ret
.not_rental_mode
	or 1
	ret

BT_GetBattleMode:
	push hl
	call BT_GetTowerStatus
	pop hl
	ret c
	and BATTLETOWER_MODEMASK
	ret

BT_GetTowerStatus:
; Check tower status (challenge state + battle mode). Returns:
; z|c: The save isn't ours (a=0)
; z|nc: No ongoing challenge (a=0)
; nz|nc: Challenge ongoing, with status in a (a=1+)
	call BT_CheckSaveOwnership
	scf
	ret z

	ld hl, sBattleTowerChallengeState
	ld a, BANK(sBattleTowerChallengeState)
	call GetSRAMBank
	ld a, [hl]
	and a
	jmp CloseSRAM

BT_CheckSaveOwnership:
; Returns z if the save isn't ours.
	ld a, [wSaveFileExists]
	and a
	ret z

	farcall CompareLoadedAndSavedPlayerID
	jr z, .yes
	xor a
	ret
.yes
	or 1
	ret

BT_GetCurStreakAddr:
; Sets hl to the streak address for the current battle mode.
; Closes SRAM.
	call BT_InRentalMode
	ld hl, wBattleFactoryCurStreak
	ret z
	ld hl, wBattleTowerCurStreak
	ret

BT_LoadPartySelections:
; Loads party selections from SRAM
	; Set amount of mons for battle
	ld a, 3
	ld [wBT_PartySelectCounter], a
	ld a, BANK(sBT_PartySelections)
	call GetSRAMBank
	ld hl, sBT_PartySelections
	ld de, wBT_PartySelections
	ld bc, PARTY_LENGTH
	rst CopyBytes
	jmp CloseSRAM

BT_GetCurTrainer:
; Returns beaten trainers so far in a.
	ld a, BANK(sBT_CurTrainerAndSwap)
	call GetSRAMBank
	ld a, [sBT_CurTrainerAndSwap]
	and BATTLETOWER_TRAINERMASK
	jmp CloseSRAM

BT_IncrementCurTrainer:
; Increments amount of beaten trainers so far and returns result in a.
	ld a, BANK(sBT_CurTrainerAndSwap)
	call GetSRAMBank
	ld a, [sBT_CurTrainerAndSwap]
	inc a
	ld [sBT_CurTrainerAndSwap], a
	and BATTLETOWER_TRAINERMASK
	jmp CloseSRAM

BT_GetCurTrainerIndex:
; Get trainer index for current trainer
	call BT_GetCurTrainer
	; fallthrough
BT_GetTrainerIndex:
	ld c, a
	ld a, BANK(sBTTrainers)
	call GetSRAMBank
	ld b, 0
	ld hl, sBTTrainers
	add hl, bc
	ld a, [hl]
	jmp CloseSRAM

INCLUDE "data/trainers/sprites.asm"

BT_SetPlayerOT:
; Interprets the selected party mons for entering and populates wOTParty
; with the chosen Pokémon from the player. Used for 2 things: legality
; checking and to fix the party order according to player choices.
	; Number of party mons
	ld a, [wBT_PartySelectCounter]
	jr _BT_SetPlayerOT

_BT_SetPlayerOT:
	ld [wOTPartyCount], a

	; The rest is iterated
	ld bc, 0
	ld d, a
.loop
	; Main party struct
	push de
	ld hl, wPartyMons
	ld de, wOTPartyMons
	ld a, PARTYMON_STRUCT_LENGTH
	call .CopyPartyData

	; Nickname struct
	ld hl, wPartyMonNicknames
	ld de, wOTPartyMonNicknames
	ld a, MON_NAME_LENGTH
	call .CopyPartyData

	; OT name struct
	ld hl, wPartyMonOTs
	ld de, wOTPartyMonOTs
	ld a, NAME_LENGTH
	call .CopyPartyData

	; In rental mode, also copy party selection to SRAM
	call BT_InRentalMode
	jr nz, .not_rental
	ld a, BANK(sBT_MonParty)
	call GetSRAMBank
	ld hl, wBT_MonParty
	ld de, sBT_MonParty
	ld a, 2
	call .CopyPartyData
	call CloseSRAM
.not_rental
	pop de

	inc c
	ld a, c
	cp d
	jr nz, .loop
	ret

.CopyPartyData:
; Copy a bytes from hl to de, with relative addresses depending on
; which mon we're currently working on. Preserves bc.
	; First, correct de to the current mon target index we're adding.
	; Just add a*bc (struct length * loop iterator)
	push hl
	ld h, d
	ld l, e
	push af
	rst AddNTimes
	pop af
	ld d, h
	ld e, l
	pop hl

	; Now, correct hl to the current mon source index.
	; Get the source index from party selection
	push bc
	push hl
	ld hl, wBT_PartySelections
	add hl, bc
	ld c, [hl] ; b always remains zero, no need to mess with it
	pop hl

	; Now bc holds party index, so we can AddNTimes like with de earlier
	push af
	rst AddNTimes
	pop af

	; Now copy the data
	ld c, a
	rst CopyBytes
	pop bc
	ret

BT_LegalityCheck:
; Check OT party for violations of Species or Item Clause. Used to verify
; both the player team when entering after copying to OT data, and the
; generated AI team. Returns z if the team is legal, otherwise nz and the error
; in e (1: 2+ share species, 2: 2+ share item)
; Species Clause: more than 1 Pokémon are the same species
; Item Clause: more than 1 Pokémon holds the same item
	ld a, [wOTPartyCount]
	ld e, a

	; Do nothing if we have no mons at all
	and a
	ret z

	; Nor if we have a single mon (since we have nothing to compare with)
	dec e
	ret z

	ld hl, wOTPartyMon1
.outer_loop
	push de
	ld c, [hl]
	ld a, MON_FORM
	call .GetPartyValue
	ld b, a
	ld a, MON_ITEM
	call .GetPartyValue
	ld d, a
	push hl
	call .NextPartyMon
.inner_loop
	; Compare species
	ld a, [hl]
	cp c
	jr nz, .species_not_identical

	; Compare extspecies
	ld a, MON_FORM
	call .GetPartyValue
	xor b
	and EXTSPECIES_MASK
	ld a, 1
	jr z, .identical

.species_not_identical
	call BT_InRentalMode
	jr z, .item_not_identical

	ld a, MON_ITEM
	call .GetPartyValue

	; Allow several mons with no item
	and a
	jr z, .item_not_identical
	cp d
	ld a, 2
	jr z, .identical

.item_not_identical
	call .NextPartyMon
	dec e
	jr nz, .inner_loop
	pop hl
	call .NextPartyMon
	pop de
	dec e
	jr nz, .outer_loop
	ret

.identical
	pop hl
	pop de
	ld e, a
	and a
	ret

.NextPartyMon:
; Advance to next party mon.
	push bc
	ld bc, PARTYMON_STRUCT_LENGTH
	add hl, bc
	pop bc
	ret

.GetPartyValue:
; From party field in a, get value for current partymon in hl.
; Preserves hl.
	push hl
	add l
	ld l, a
	adc h
	sub l
	ld h, a
	ld a, [hl]
	pop hl
	ret
