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

BT_GetCurTrainer:
; Returns beaten trainers so far in a.
	ld a, BANK(sBT_CurTrainerAndSwap)
	call GetSRAMBank
	ld a, [sBT_CurTrainerAndSwap]
	and BATTLETOWER_TRAINERMASK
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
