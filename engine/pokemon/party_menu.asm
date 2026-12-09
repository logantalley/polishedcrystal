SelectMonFromParty:
	xor a ; PARTYMENUACTION_CHOOSE_POKEMON
	ld b, a
	; fallthrough
SelectTradeOrDayCareMon:
	ld a, b
	ld [wPartyMenuActionText], a
	call DisableSpriteUpdates
	call ClearBGPalettes
	call InitPartyMenuLayout
	call ApplyTilemapInVBlank
	ld a, CGB_PARTY_MENU
	call GetCGBLayout
	call SetDefaultBGPAndOBP
	call DelayFrame
	call PartyMenuSelect
	jmp ReturnToMapWithSpeechTextbox

BT_CheckEnterState:
; Check enter state of party mon in a. Returns:
; z|c: Banned
; z|nc: Allowed, not entered
; nz|nc: Allowed and entered, a contains entry number (1-3)
	push hl
	push de
	push bc

	; Check if the mon is banned
	push af
	ld hl, wPartyMon1IsEgg
	call GetPartyLocation
	ld b, [hl]
	bit MON_IS_EGG_F, b
	jr nz, .banned
	pop af
	push af
	ld hl, wPartyMon1Species
	call GetPartyLocation
	ld c, [hl]
	ld hl, UberMons
	call GetSpeciesAndFormIndexFromHL
	jr c, .banned
	pop af

	; Check entry state. If we're rental-swapping, we want to display it a bit
	; differently.
	ld hl, wBT_PartySelectCounter
	ld c, [hl]
	inc c
	jr nz, .not_rental

	inc a
	cp 4
	jr c, .got_entry
	ld a, 4
	jr .got_entry

.not_rental
	ld b, a
	ld d, 0
	ld hl, wBT_PartySelections
.loop
	dec c
	ld a, c
	and a
	jr z, .return ; Not entered
	inc d
	ld a, [hli]
	cp b
	jr nz, .loop

	; Entry number is stored in d
	ld a, d
.got_entry
	and a
	jr .return

.banned
	pop af
	xor a
	scf
.return
	jmp PopBCDEHL

InitPartyMenuLayout:
	call LoadPartyMenuGFX
	call InitPartyMenuWithCancel
	call InitPartyMenuGFX
	call WritePartyMenuTilemap
	jmp PlacePartyMenuText

LoadPartyMenuGFX:
	call LoadFontsBattleExtra
	ld hl, GFX_StatusIcons
	ld de, vTiles2 tile $00
	lb bc, BANK(GFX_StatusIcons), 8 * 2
	call DecompressRequest2bpp
	farcall InitPartyMenuPalettes
	jmp ClearSpriteAnims2

WritePartyMenuTilemap:
	ld hl, wOptions1
	ld a, [hl]
	push af
	set NO_TEXT_SCROLL, [hl]

	xor a
	assert NO_BG_MAP_TRANSFER == 0
	ldh [hBGMapMode], a

	hlcoord 0, 0
	ld bc, SCREEN_AREA
	ld a, ' '
	rst ByteFill

	call PlacePartyNicknames
	call PlacePartyMonStatus

	ld a, [wPartyMenuActionText]
	and $f0
	ld hl, PartyMenuActionQualities
	jr nz, .default
	ld a, [wPartyMenuActionText]
	and $f
	add a
	ld c, a
	ld b, 0
	add hl, bc
.default
	call IndirectHL

	call PlacePartyMonLevel
	call PlacePartyMonGender

	pop af
	ld [wOptions1], a
	ret

PartyMenuActionQualities:
; entries correspond to PARTYMENUACTION_* constants
	table_width 2
	dw PlacePartyHPBar                    ; PARTYMENUACTION_CHOOSE_POKEMON
	dw PlacePartyHPBar                    ; PARTYMENUACTION_HEALING_ITEM
	dw PlacePartyHPBar                    ; PARTYMENUACTION_SWITCH
	dw PlacePartyMonTMHMCompatibility     ; PARTYMENUACTION_TEACH_TMHM
	dw PlacePartyHPBar                    ; PARTYMENUACTION_MOVE
	dw PlacePartyMonEvoStoneCompatibility ; PARTYMENUACTION_EVO_STONE
	dw PlacePartyHPBar                    ; PARTYMENUACTION_GIVE_MON
	dw PlacePartyHPBar                    ; PARTYMENUACTION_GIVE_ITEM
	dw PlacePartyMonRemindable            ; PARTYMENUACTION_MOVE_RELEARNER
	dw PlacePartyMonBattleTower           ; PARTYMENUACTION_BATTLE_TOWER
	assert_table_length NUM_PARTYMENUACTIONS

PlacePartyNicknames:
	hlcoord 3, 1
	ld a, [wPartyCount]
	and a
	jr z, .end
	ld c, a
	ld b, 0
.loop
	push bc
	push hl
	push hl
	ld hl, wPartyMonNicknames
	ld a, b
	call GetNickname
	pop hl
	rst PlaceString
	pop hl
	ld de, 2 * SCREEN_WIDTH
	add hl, de
	pop bc
	inc b
	dec c
	jr nz, .loop

.end
	dec hl
	dec hl
	ld de, .Cancel
	rst PlaceString
	ret

.Cancel:
	db "Cancel@"

PlacePartyHPBar:
	ld a, [wPartyCount]
	and a
	ret z
	ld c, a
	ld b, 0
	push bc
	hlcoord 11, 2
	xor a
	ld [wHPPalIndex], a
.loop
	push bc
	push hl
	call PartyMenuCheckEgg
	jr nz, .skip
	push hl
	call PlacePartymonHPBar
	pop hl
	ld d, 6
	call DrawBattleHPBar
	ld a, [wHPPalIndex]
	ld hl, wPartyMon1HP
	call GetPartyLocation
	call GetHPPal
	ld a, [wHPPalIndex]
	add LOW(wHPPals)
	ld l, a
	adc HIGH(wHPPals)
	sub l
	ld h, a
	ld [hl], d
	farcall ApplyPartyMenuHPPals ; updates wHPPalIndex
.skip
	ld hl, wHPPalIndex
	inc [hl]
	pop hl
	ld de, 2 * SCREEN_WIDTH
	add hl, de
	pop bc
	inc b
	dec c
	jr nz, .loop

; print digits
	pop bc
	hlcoord 13, 1
.loop2
	push bc
	push hl
	call PartyMenuCheckEgg
	jr nz, .skip2
	push hl
	ld a, b
	ld bc, PARTYMON_STRUCT_LENGTH
	ld hl, wPartyMon1HP
	rst AddNTimes
	ld e, l
	ld d, h
	pop hl
	push de
	lb bc, 2, 3
	call PrintNum
	pop de
	ld a, '/'
	ld [hli], a
	inc de
	inc de
	lb bc, 2, 3
	call PrintNum
.skip2
	pop hl
	ld de, 2 * SCREEN_WIDTH
	add hl, de
	pop bc
	inc b
	dec c
	jr nz, .loop2
	ret

PlacePartymonHPBar:
	ld a, b
	ld bc, PARTYMON_STRUCT_LENGTH
	ld hl, wPartyMon1HP
	rst AddNTimes
	ld a, [hli]
	or [hl]
	jr nz, .not_fainted
	xor a
	ld e, a
	ld c, a
	ret

.not_fainted
	dec hl
	ld a, [hli]
	ld b, a
	ld a, [hli]
	ld c, a
	ld a, [hli]
	ld d, a
	ld a, [hli]
	ld e, a
	farjp ComputeHPBarPixels

PlacePartyMonLevel:
	ld a, [wPartyCount]
	and a
	ret z
	ld c, a
	ld b, 0
	hlcoord 7, 2
.loop
	push bc
	push hl
	call PartyMenuCheckEgg
	jr nz, .next
	push hl
	ld a, b
	ld bc, PARTYMON_STRUCT_LENGTH
	ld hl, wPartyMon1Level
	rst AddNTimes
	ld e, l
	ld d, h
	pop hl
	ld a, [de]
	cp 100 ; This is distinct from MAX_LEVEL.
	jr nc, .ThreeDigits
	ld a, '<LV>'
	ld [hli], a
	lb bc, PRINTNUM_LEFTALIGN | 1, 2
	; jr .okay
.ThreeDigits:
	lb bc, PRINTNUM_LEFTALIGN | 1, 3
; .okay
	call PrintNum

.next
	pop hl
	ld de, SCREEN_WIDTH * 2
	add hl, de
	pop bc
	inc b
	dec c
	jr nz, .loop
	ret

PlacePartyMonStatus:
	ld a, [wPartyCount]
	and a
	ret z
	ld c, a
	ld b, 0
	hlcoord 4, 2
.loop
	push bc
	push hl
	call PartyMenuCheckEgg
	jr nz, .next

	push hl
	ld a, b
	ld bc, PARTYMON_STRUCT_LENGTH
	ld hl, wPartyMon1Status
	rst AddNTimes
	ld e, l
	ld d, h
	call GetStatusConditionOrFaintIndex
	pop hl

	push af
	add a
	ld [hli], a
	inc a
	ld [hl], a
	pop af

	srl a
	add 4
	ld de, wAttrmap - wTilemap
	add hl, de
	ld [hld], a
	ld [hl], a

.next
	pop hl
	ld de, SCREEN_WIDTH * 2
	add hl, de
	pop bc
	inc b
	dec c
	jr nz, .loop
	ret

PlacePartyMonTMHMCompatibility:
	ld a, [wPartyCount]
	and a
	ret z
	ld c, a
	ld b, 0
	xor a
	ld [wCurPartyMon], a
	hlcoord 12, 2
.loop
	push bc
	push hl
	call PartyMenuCheckEgg
	jr nz, .next
	push hl
	ld hl, wPartyMon1Species
	ld a, b
	call GetPartyLocation

	; check if move is already known
	push hl
	ld a, MON_MOVES
	call GetPartyParamLocationAndValue
	ld a, [wPutativeTMHMMove]
	ld b, a
	ld c, NUM_MOVES
.knows_move_loop
	ld a, [hli]
	cp b
	jr z, .already_known
	dec c
	jr nz, .knows_move_loop
	pop hl

	; check if move is learnable if not already known
	ld a, [hl]
	ld [wCurPartySpecies], a
	ld bc, MON_FORM - MON_SPECIES
	add hl, bc
	ld a, [hl]
	and SPECIESFORM_MASK
	ld [wCurForm], a
	farcall CanLearnTMHMMove
	pop hl
	call .PlaceAbleNotAble
	rst PlaceString

.next
	ld hl, wCurPartyMon
	inc [hl]
	pop hl
	ld de, SCREEN_WIDTH * 2
	add hl, de
	pop bc
	inc b
	dec c
	jr nz, .loop
	ret

.already_known:
	pop hl
	pop hl

	ld de, .string_learned
	rst PlaceString
	jr .next

.PlaceAbleNotAble:
	ld a, c
	and a
	jr nz, .able

.not_able
	ld de, .string_not_able
	ret

.able
	ld de, .string_able
	ret

.string_able
	db "Able@"

.string_not_able
	db "Not able@"

.string_learned
	db "Learned@"

PlacePartyMonEvoStoneCompatibility:
	ld a, [wPartyCount]
	and a
	ret z
	ld c, a
	ld b, 0
	hlcoord 12, 2
.loop
	push bc
	push hl
	call PartyMenuCheckEgg
	jr nz, .next
	push hl
	; d = party index
	ld d, b
	; e = species
	ld a, d
	ld hl, wPartyMon1Species
	ld bc, PARTYMON_STRUCT_LENGTH
	rst AddNTimes
	ld e, [hl]
	; b = form
	ld a, d
	ld hl, wPartyMon1Form
	ld bc, PARTYMON_STRUCT_LENGTH
	rst AddNTimes
	ld a, [hl]
	and SPECIESFORM_MASK
	ld b, a
	; c = species
	ld c, e
	; bc = index
	farcall GetEvosAttacksPointer
; Reads up to 10 EVOLVE_ITEM entries
	ld de, wStringBuffer3
	ld a, BANK(EvosAttacks)
	ld bc, 10 * 4 + 1
	push de
	call FarCopyBytes
	pop hl
	ld a, [wCurItem]
	ld b, a
	ld de, .string_not_able
.loop2
	ld a, b
	cp LINKING_CORD
	ld c, EVOLVE_TRADE + 1 ; due to "inc a"
	jr z, .got_evolve_type
	ld c, EVOLVE_ITEM + 1
.got_evolve_type
	ld a, [hli]
	inc a
	jr z, .done
	cp c
	ld a, [hli]
	inc hl
	inc hl
	jr nz, .loop2
	cp b
	jr nz, .loop2
	ld de, .string_able
.done
	pop hl
	rst PlaceString

.next
	pop hl
	ld de, 2 * SCREEN_WIDTH
	add hl, de
	pop bc
	inc b
	dec c
	jr nz, .loop
	ret

.string_able
	db "Able@"
.string_not_able
	db "Not able@"

PlacePartyMonGender:
	ld a, [wPartyCount]
	and a
	ret z
	ld c, a
	ld b, 0
	hlcoord 10, 2
.loop
	push bc
	push hl
	call PartyMenuCheckEgg
	jr nz, .next
	ld a, [wCurPartyMon]
	push af
	ld a, b
	ld [wCurPartyMon], a
	push hl
	ld a, MON_SPECIES
	call GetPartyParamLocationAndValue
	ld [wCurPartySpecies], a
	xor a
	ld [wMonType], a
	call GetGender
	ld a, ' '
	jr c, .got_gender
	ld a, '<MALE>'
	jr nz, .got_gender
	inc a ; "<FEMALE>"

.got_gender
	pop hl
	ld [hli], a
	pop af
	ld [wCurPartyMon], a

.next
	pop hl
	ld de, 2 * SCREEN_WIDTH
	add hl, de
	pop bc
	inc b
	dec c
	jr nz, .loop

	ld a, CGB_PARTY_MENU
	jmp GetCGBLayout

PlacePartyMonRemindable:
	ld a, [wPartyCount]
	and a
	ret z
	ld c, a
	ld b, 0
	hlcoord 12, 2
.loop
	push bc
	push hl
	call PartyMenuCheckEgg
	jr nz, .next
	push hl
	ld a, b
	ld [wCurPartyMon], a
	farcall GetForgottenMoves
	pop hl
	call .PlaceAbleNotAble
	rst PlaceString

.next
	pop hl
	ld de, SCREEN_WIDTH * 2
	add hl, de
	pop bc
	inc b
	dec c
	jr nz, .loop
	ret

.PlaceAbleNotAble:
	ld a, c
	and a
	jr nz, .able
	ld de, .string_not_able
	ret

.able
	ld de, .string_able
	ret

.string_able
	db "Able@"

.string_not_able
	db "Not able@"

PlacePartyMonBattleTower:
	ld bc, 0
	hlcoord 12, 2
.loop
	ld a, [wPartyCount]
	cp c
	ret z

	ld a, c
	call BT_CheckEnterState

	ld de, .Banned
	jr c, .next
	ld de, .Able
	jr z, .next
	dec a
	ld de, .First
	jr z, .next
	dec a
	ld de, .Second
	jr z, .next
	dec a
	ld de, .Third
	jr z, .next
	ld de, .LastFoe
.next
	push hl
	push bc
	rst PlaceString
	pop bc
	pop hl
	ld de, SCREEN_WIDTH * 2
	add hl, de
	inc c
	jr .loop

.Banned
	db "Banned@"

.Able
	db "Able@"

.First
	db "First@"

.Second
	db "Second@"

.Third
	db "Third@"

.LastFoe
	db "Last foe@"

PartyMenuCheckEgg:
	push hl
	ld a, b
	ld hl, wPartyMon1IsEgg
	call GetPartyLocation
	bit MON_IS_EGG_F, [hl]
	pop hl
	ret

InitPartyMenuGFX:
	ld a, [wPartyCount]
	and a
	ret z
	ld c, a
	xor a
	ldh [hObjectStructIndexBuffer], a
.loop
	push bc
	farcall LoadPartyMenuMonMini
	ldh a, [hObjectStructIndexBuffer]
	inc a
	ldh [hObjectStructIndexBuffer], a
	pop bc
	dec c
	jr nz, .loop
	farjp PlaySpriteAnimations

InitPartyMenuWithCancel:
; with cancel
	xor a
	ld [wSwitchMon], a
	call SetPartyMenuAttributes
	ld a, [wPartyCount]
	inc a
	ld [w2DMenuNumRows], a
	dec a
	ld b, a
	ld a, [wPartyMenuCursor]
	and a
	jr z, .skip
	inc b
	cp b
	jr c, .done

.skip
	ld a, 1

.done
	ld [wMenuCursorY], a
	ld a, PAD_A | PAD_B
	ld [wMenuJoypadFilter], a
	ret

InitPartySwap:
	ld a, [wCurPartyMon]
	inc a
	ld [wSwitchMon], a

	farcall HoldSwitchmonIcon

	call InitPartyMenuNoCancel
	call WritePartyMenuTilemap
	call PlacePartyMenuText

	hlcoord 0, 1
	ld bc, 20 * 2
	ld a, [wSwitchMon]
	dec a
	rst AddNTimes
	ld [hl], '▷'
	ret

InitPartyMenuNoCancel:
; no cancel
	call SetPartyMenuAttributes
	ld a, [wPartyCount]
	ld [w2DMenuNumRows], a
	ld b, a
	ld a, [wPartyMenuCursor]
	and a
	jr z, .skip
	inc b
	cp b
	jr c, .done
.skip
	ld a, 1
.done
	ld [wMenuCursorY], a
	ld a, PAD_A | PAD_B
	ld [wMenuJoypadFilter], a
	ret

SetPartyMenuAttributes:
	push hl
	ld de, PartyMenuAttributes
	ld hl, w2DMenuData
	call CopyName2
	pop hl
	ret

PartyMenuAttributes:
	db 1, 0 ; w2DMenuCursorInitY and w2DMenuCursorInitX
	db 0, 1 ; w2DMenuNumRows and w2DMenuNumCols
	db (1 << 6) | (1 << 5) ; w2DMenuFlags1 (animate sprites, wrap around)
	db 0    ; w2DMenuFlags2
	dn 2, 0 ; w2DMenuCursorOffsets (y, x)
	db 0    ; wMenuJoypadFilter
	db 1, 1 ; wMenuCursorY and wMenuCursorX
	db 0    ; wCursorOffCharacter
	dw 0    ; wCursorCurrentTile
	db '@'  ; end for CopyName2

PartyMenuSelect:
; sets carry if exited menu.
	call DoMenuJoypadLoop
	call PlaceHollowCursor
	ld a, [wPartyCount]
	inc a
	ld b, a
	ld a, [wMenuCursorY]
	cp b
	jr z, .exitmenu
	ld [wPartyMenuCursor], a
	ldh a, [hJoyLast]
	ld b, a
	bit B_PAD_B, b
	jr nz, .exitmenu
	ld a, [wMenuCursorY]
	dec a
	ld [wCurPartyMon], a
	ld bc, PARTYMON_STRUCT_LENGTH
	ld hl, wPartyMon1Species
	rst AddNTimes
	ld a, [hl]
	ld [wCurPartySpecies], a
	ld bc, MON_FORM - MON_SPECIES
	add hl, bc
	ld a, [hl]
	ld [wCurForm], a
	call .sfx_delay_2
	and a
	ret

.exitmenu
	call .sfx_delay_2
	scf
	ret

.sfx_delay_2
	ld de, SFX_READ_TEXT_2
	call PlaySFX
	push bc
	call SFXDelay2
	pop bc
	ret

PlacePartyMenuText:
	hlcoord 0, 14
	lb bc, 2, 18
	call Textbox
	ld a, [wPartyCount]
	and a
	jr nz, .haspokemon
	ld de, YouHaveNoPKMNString
	jr .gotstring
.haspokemon
	ld a, [wPartyMenuActionText]
	and $f
	ld hl, PartyMenuStrings
	ld e, a
	ld d, 0
	add hl, de
	add hl, de
	ld a, [hli]
	ld d, [hl]
	ld e, a
.gotstring
	ld a, [wOptions1]
	push af
	set NO_TEXT_SCROLL, a
	ld [wOptions1], a
	hlcoord 1, 16
	rst PlaceString
	pop af
	ld [wOptions1], a
	ret

PartyMenuStrings:
	table_width 2
	dw ChooseAMonString     ; PARTYMENUACTION_CHOOSE_POKEMON
	dw UseOnWhichPKMNString ; PARTYMENUACTION_HEALING_ITEM
	dw WhichPKMNString      ; PARTYMENUACTION_SWITCH
	dw TeachWhichPKMNString ; PARTYMENUACTION_TEACH_TMHM
	dw MoveToWhereString    ; PARTYMENUACTION_MOVE
	dw UseOnWhichPKMNString ; PARTYMENUACTION_EVO_STONE
	dw ChooseAMonString     ; PARTYMENUACTION_GIVE_MON
	dw ToWhichPKMNString    ; PARTYMENUACTION_GIVE_ITEM
	dw TutorWhichPKMNString ; PARTYMENUACTION_MOVE_RELEARNER
	dw Choose3MonString     ; PARTYMENUACTION_BATTLE_TOWER
	assert_table_length NUM_PARTYMENUACTIONS

ChooseAMonString:
	db "Choose a #mon.@"
UseOnWhichPKMNString:
	db "Use on which <PK><MN>?@"
WhichPKMNString:
	db "Which <PK><MN>?@"
TeachWhichPKMNString:
	db "Teach which <PK><MN>?@"
TutorWhichPKMNString:
	db "Tutor which <PK><MN>?@"
Choose3MonString:
	db "Choose 3 battle <PK><MN>@"
MoveToWhereString:
	db "Move to where?@"
ToWhichPKMNString:
	db "To which <PK><MN>?@"

YouHaveNoPKMNString:
	db "You have no <PK><MN>!@"

PrintPartyMenuActionText:
	ld a, [wCurPartyMon]
	ld hl, wPartyMonNicknames
	call GetNickname
	ld a, [wPartyMenuActionText]
	and $f
	add a
	add LOW(.MenuActionTexts)
	ld l, a
	adc HIGH(.MenuActionTexts)
	sub l
	ld h, a
	ld a, [hli]
	ld h, [hl]
	ld l, a
	ld a, [wOptions1]
	push af
	set NO_TEXT_SCROLL, a
	ld [wOptions1], a
	call PrintText
	pop af
	ld [wOptions1], a
	ret

.MenuActionTexts:
	table_width 2
	dw .Text_CuredOfPoison   ; PARTYMENUTEXT_HEAL_PSN
	dw .Text_BurnWasHealed   ; PARTYMENUTEXT_HEAL_BRN
	dw .Text_Defrosted       ; PARTYMENUTEXT_HEAL_FRZ
	dw .Text_WokeUp          ; PARTYMENUTEXT_HEAL_SLP
	dw .Text_RidOfParalysis  ; PARTYMENUTEXT_HEAL_PAR
	dw .Text_RecoveredSomeHP ; PARTYMENUTEXT_HEAL_HP
	dw .Text_HealthReturned  ; PARTYMENUTEXT_HEAL_ALL
	dw .Text_Revitalized     ; PARTYMENUTEXT_REVIVE
	dw .Text_GrewToLevel     ; PARTYMENUTEXT_LEVEL_UP
	dw .Text_CameToItsSenses ; PARTYMENUTEXT_HEAL_CONFUSION
	assert_table_length NUM_PARTYMENUTEXTS

.Text_RecoveredSomeHP:
	; recovered @ HP!
	text_farend _RecoveredSomeHPText
.Text_CuredOfPoison:
	; 's cured of poison.
	text_farend _CuredOfPoisonText
.Text_RidOfParalysis:
	; 's rid of paralysis.
	text_farend _RidOfParalysisText
.Text_BurnWasHealed:
	; 's burn was healed.
	text_farend _BurnWasHealedText
.Text_Defrosted:
	; was defrosted.
	text_farend _WasDefrostedText
.Text_WokeUp:
	; woke up.
	text_farend _WokeUpText
.Text_HealthReturned:
	; 's health returned.
	text_farend _HealthReturnedText
.Text_Revitalized:
	; is revitalized.
	text_farend _RevitalizedText
.Text_GrewToLevel:
	; grew to level @ !@ @
	text_farend _GrewToLevelText
.Text_CameToItsSenses:
	; came to its senses.
	text_farend _CameToItsSensesText
