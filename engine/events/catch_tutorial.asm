CatchTutorial::
; wCatchTutorialTrainer picks who catches: Lyra (Polished Crystal), or Yellow's
; Prof. Oak (the wild Pikachu in Pallet Town) or old man (Viridian City)
; Back up your name
	ld hl, wPlayerName
	ld de, wBackupName
	ld bc, NAME_LENGTH
	rst CopyBytes
; Copy the tutorial trainer's name to your name
	call .GetTrainerData
	push hl
	ld a, [hli]
	ld h, [hl]
	ld l, a
	ld de, wPlayerName
	ld bc, NAME_LENGTH
	rst CopyBytes
	pop hl
	inc hl
	inc hl

	call .LoadDudeData

	xor a
	ldh [hJoyDown], a
	ldh [hJoyPressed], a

	ld hl, .AutoInput
	ld a, BANK(.AutoInput)
	call StartAutoInput
	farcall StartBattle
	call StopAutoInput

	ld hl, wBackupName
	ld de, wPlayerName
	ld bc, NAME_LENGTH
	rst CopyBytes
	xor a ; CATCHTUTORIAL_LYRA
	ld [wCatchTutorialTrainer], a
	ret

.GetTrainerData:
; hl = .TrainerData entry for wCatchTutorialTrainer
	ld a, [wCatchTutorialTrainer]
	and CATCHTUTORIAL_TRAINER_MASK
	ld hl, .TrainerData
	ld bc, .TrainerDataEnd - .TrainerData
	rst AddNTimes
	ret

.LoadDudeData:
; hl = pointers to the items, medicine and balls lists
	push hl
	ld a, [hli]
	ld e, a
	ld d, [hl]
	ld hl, wDudeNumItems
	call .CopyDudeData
	pop hl
	inc hl
	inc hl
	push hl
	ld a, [hli]
	ld e, a
	ld d, [hl]
	ld hl, wDudeNumMedicine
	call .CopyDudeData
	pop hl
	inc hl
	inc hl
	ld a, [hli]
	ld e, a
	ld d, [hl]
	ld hl, wDudeNumBalls
.CopyDudeData:
	ld a, [de]
	inc de
	ld [hli], a
	cp -1
	jr nz, .CopyDudeData
	ret

.TrainerData:
; name, items, medicine, balls
	table_width 2 * 4
	dw .Lyra, .LyraItems, .LyraMedicine, .LyraBalls
.TrainerDataEnd:
	dw .Oak, .NoItems, .NoItems, .YellowBalls
	dw .OldMan, .NoItems, .NoItems, .YellowBalls
	assert_table_length NUM_CATCHTUTORIAL_TRAINERS

.Lyra:
	db "Lyra@"
.LyraItems:
	db 2, REPEL, 1, GOLD_LEAF, 1, -1
.LyraMedicine:
	db 3, POTION, 2, ANTIDOTE, 1, FRESH_WATER, 1, -1
.LyraBalls:
	db 2, POKE_BALL, 10, PREMIER_BALL, 1, -1

.Oak:
	db "Oak@"
.OldMan:
	db "Old Man@"
.NoItems:
	db 0, -1
.YellowBalls:
; pokeyellow's SimulatedInputBattleItemList
	db 1, POKE_BALL, 1, -1

.AutoInput:
	db NO_INPUT, $ff ; end
