; Pokégear cards
	const_def
	const POKEGEARCARD_CLOCK ; 0
	const POKEGEARCARD_MAP   ; 1
DEF NUM_POKEGEAR_CARDS EQU const_value

; PokegearJumptable.Jumptable indexes
	const_def
	const POKEGEARSTATE_CLOCKINIT   ; 0
	const POKEGEARSTATE_CLOCKJOYPAD ; 1
	const POKEGEARSTATE_MAPINIT     ; 2
	const POKEGEARSTATE_MAPJOYPAD   ; 3

PokeGear:
	ld hl, wOptions1
	ld a, [hl]
	push af
	set NO_TEXT_SCROLL, [hl]
	ldh a, [hInMenu]
	push af
	ld a, $1
	ldh [hInMenu], a
	ld [wInPokegear], a
	ld a, [wStateFlags]
	push af
	xor a
	ld [wStateFlags], a
	call .InitTilemap
	call DelayFrame
.loop
	call UpdateTime
	call JoyTextDelay
	ld a, [wJumptableIndex]
	bit 7, a
	jr nz, .done
	call PokegearJumptable
	farcall PlaySpriteAnimations
	call DelayFrame
	jr .loop

.done
	ld de, SFX_READ_TEXT_2
	call PlaySFX
	call WaitSFX
	pop af
	ld [wStateFlags], a
	pop af
	ldh [hInMenu], a
	pop af
	ld [wOptions1], a
	call ClearBGPalettes
	xor a ; LOW(vBGMap0)
	ldh [hBGMapAddress], a
	ld [wInPokegear], a
	ld a, HIGH(vBGMap0)
	ldh [hBGMapAddress + 1], a
	ld a, $90
	ldh [hWY], a
	ret

.InitTilemap:
	call ClearBGPalettes
	call ClearTileMap
	call ClearSprites
	call DisableLCD
	xor a
	ldh [hSCY], a
	ldh [hSCX], a
	ld a, $7
	ldh [hWX], a
	call Pokegear_LoadGFX
	call ClearSpriteAnims
	call InitPokegearModeIndicatorArrow
	ld a, 8
	call SkipMusic
	ld a, LCDC_DEFAULT
	ldh [rLCDC], a
	call TownMap_InitCursorAndPlayerIconPositions
	xor a
	ld [wJumptableIndex], a ; POKEGEARSTATE_CLOCKINIT
	ld [wPokegearCard], a ; POKEGEARCARD_CLOCK
	ld [wPokegearMapRegion], a
	ld [wDefaultSpawnpoint], a
	call InitPokegearTilemap
	ld a, CGB_POKEGEAR_PALS
	call GetCGBLayout
	call SetDefaultBGPAndOBP
	ld a, %11100100
	jmp DmgToCgbObjPal0

Pokegear_LoadGFX:
	call ClearVBank1
	ld hl, TownMapGFX
	ld de, vTiles2
	ld a, BANK(TownMapGFX)
	call FarDecompressToDE
	ld hl, PokegearGFX
	ld de, vTiles2 tile $50
	ld a, BANK(PokegearGFX)
	call Decompress
	ld hl, PokegearSpritesGFX
	ld de, vTiles0
	ld a, BANK(PokegearSpritesGFX)
	call Decompress
	farcall GetPlayerIcon
	ldh a, [rWBK]
	push af
	ld a, 6
	ldh [rWBK], a
	push de
	ld h, d
	ld l, e
	ld a, b
	; standing sprite
	push af
	ld de, vTiles0 tile $10
	ld bc, 4 tiles
	call FarCopyBytes
	pop af
	pop hl
	; walking sprite
	ld de, 12 tiles
	add hl, de
	ld de, vTiles0 tile $14
	ld bc, 4 tiles
	call FarCopyBytes
	pop af
	ldh [rWBK], a
	ret

InitPokegearModeIndicatorArrow:
	depixel 4, 2, 4, 0
	ld a, SPRITE_ANIM_INDEX_POKEGEAR_MODE_ARROW
	call InitSpriteAnimStruct
	ld hl, SPRITEANIMSTRUCT_TILE_ID
	add hl, bc
	ld [hl], $0
	ret

AnimatePokegearModeIndicatorArrow:
	ld a, [wPokegearCard]
	swap a ; x coord = card id * $10
	ld hl, SPRITEANIMSTRUCT_XOFFSET
	add hl, bc
	ld [hl], a
	ret

TownMap_InitCursorAndPlayerIconPositions:
	call GetCurrentLandmark
	ld [wPokegearMapPlayerIconLandmark], a
	ld [wPokegearMapCursorLandmark], a
	ret

InitPokegearTilemap:
	xor a
	assert NO_BG_MAP_TRANSFER == 0
	ldh [hBGMapMode], a
	hlcoord 0, 0
	ld bc, wTilemapEnd - wTilemap
	ld a, '<BLACK>'
	rst ByteFill
	ld a, [wPokegearCard]
	and $1
	add a
	ld e, a
	ld d, 0
	ld hl, .Jumptable
	add hl, de
	ld a, [hli]
	ld h, [hl]
	ld l, a
	call _hl_
	call Pokegear_FinishTilemap
	call TownMapPals
	ld a, [wPokegearCard]
	cp POKEGEARCARD_MAP
	jr nz, .not_town_map
	call TownMapKantoFlips
.not_town_map
	ld a, [wPokegearMapRegion]
	and a
	jr nz, .transition
	xor a ; LOW(vBGMap0)
	ldh [hBGMapAddress], a
	ld a, HIGH(vBGMap0)
	ldh [hBGMapAddress + 1], a
	call .UpdateBGMap
	ld a, $90
	jr .finish

.transition
	xor a ; LOW(vBGMap1)
	ldh [hBGMapAddress], a
	ld a, HIGH(vBGMap1)
	ldh [hBGMapAddress + 1], a
	call .UpdateBGMap
	xor a
.finish
	ldh [hWY], a
	ld a, [wPokegearMapRegion]
	and 1
	xor 1
	ld [wPokegearMapRegion], a
	ret

.UpdateBGMap:
	ld a, TRANSFER_ATTRMAP
	ldh [hBGMapMode], a
	ld c, 3
	call DelayFrames
	jmp ApplyTilemapInVBlank

.Jumptable:
	dw .Clock
	dw .Map

.Clock:
	ld hl, ClockTilemapRLE
	call Pokegear_LoadTilemapRLE
	hlcoord 12, 1
	ld de, .switch
	rst PlaceString
	hlcoord 0, 12
	lb bc, 4, 18
	call Textbox
	jmp Pokegear_UpdateClock

.switch
	db " Switch▶@"

.Map:
	call PokegearMap
	ld a, $07
	ld bc, 18
	hlcoord 1, 2
	rst ByteFill
	hlcoord 0, 2
	ld [hl], $06
	hlcoord 19, 2
	ld [hl], $17
	ld a, [wPokegearMapCursorLandmark]
	jmp PokegearMap_UpdateLandmarkName

Pokegear_FinishTilemap:
	hlcoord 0, 0
	ld bc, $8
	ld a, '<BLACK>'
	rst ByteFill
	hlcoord 0, 1
	ld bc, $8
	ld a, '<BLACK>'
	rst ByteFill
	ld de, wPokegearFlags
	ld a, [de]
	bit POKEGEAR_MAP_CARD_F, a
	call nz, .PlaceMapIcon
	hlcoord 0, 0
	ld a, $56
	jr .PlacePokegearCardIcon

.PlaceMapIcon:
	hlcoord 2, 0
	ld a, $50
	jr .PlacePokegearCardIcon

.PlacePokegearCardIcon:
	ld [hli], a
	inc a
	ld [hld], a
	ld bc, $14
	add hl, bc
	add $f
	ld [hli], a
	inc a
	ld [hld], a
	ret

PokegearJumptable:
	call StandardStackJumpTable

.Jumptable:
	dw PokegearClock_Init
	dw PokegearClock_Joypad
	dw PokegearMap_Init
	dw PokegearMap_Joypad

PokegearClock_Init:
	call InitPokegearTilemap
	ld hl, PokegearText_PressAnyButtonToExit
	call PrintText
	ld hl, wJumptableIndex
	inc [hl]
	ret

PokegearClock_Joypad:
	call .UpdateClock
	ld hl, hJoyLast
	ld a, [hl]
	and PAD_B | PAD_START | PAD_SELECT
	jr nz, .quit
	ldh a, [hJoyPressed]
	and PAD_A
	jr nz, .quit
	ld a, [hl]
	and PAD_RIGHT
	ret z
	ld a, [wPokegearFlags]
	bit POKEGEAR_MAP_CARD_F, a
	ret z
	lb bc, POKEGEARCARD_MAP, POKEGEARSTATE_MAPINIT
	jmp Pokegear_SwitchPage

.quit
	ld hl, wJumptableIndex
	set 7, [hl]
	ret

.UpdateClock:
	xor a
	assert NO_BG_MAP_TRANSFER == 0
	ldh [hBGMapMode], a
	call Pokegear_UpdateClock
	ld a, TRANSFER_TILEMAP
	ldh [hBGMapMode], a
	ret

Pokegear_UpdateClock:
	hlcoord 3, 4
	lb bc, 7, 14
	call ClearBox
	ldh a, [hHours]
	ld b, a
	ldh a, [hMinutes]
	ld c, a
	ld a, [wOptions2]
	bit CLOCK_FORMAT, a
	decoord 6, 9
	jr z, .h12
	decoord 8, 9
.h12
	call PrintHoursMins
	ld hl, TimeOfDayStrings
	ld a, [wTimeOfDay]
	ld b, 0
	ld c, a
	add hl, bc
	ld c, [hl]
	add hl, bc
	ld d, h
	ld e, l
	hlcoord 6, 7
	rst PlaceString
	ld hl, .DayText
	bccoord 6, 5
	jmp PlaceWholeStringInBoxAtOnce

.DayText:
	text_farend _GearTodayText
PokegearMap_Init:
	call InitPokegearTilemap
	call TownMap_InitFlyPossible
	ld a, [wPokegearMapPlayerIconLandmark]
	call PokegearMap_InitPlayerIcon
	ld a, [wPokegearMapCursorLandmark]
	call PokegearMap_InitCursor
	ld a, c
	ld [wPokegearMapCursorObjectPointer], a
	ld a, b
	ld [wPokegearMapCursorObjectPointer + 1], a
	ld a, [wTownMapCanShowFly]
	and a
	jr z, .no_fly
	depixel 18, 13, 0, 0
	ld a, SPRITE_ANIM_INDEX_TOWN_MAP_FLY
	call InitSpriteAnimStruct
.no_fly
	ld hl, wJumptableIndex
	inc [hl]
	ret

PokegearMap_Joypad:
	call TownMap_GetKantoLandmarkLimits
	ld hl, hJoyLast
	ld a, [hl]
	and PAD_A
	jr nz, .fly
	ld a, [hl]
	and PAD_B
	jr nz, .cancel
	ld a, [hl]
	and PAD_LEFT
	jr nz, .left
	jr .DPad

.left
	lb bc, POKEGEARCARD_CLOCK, POKEGEARSTATE_CLOCKINIT
	jmp Pokegear_SwitchPage

.fly
	ld a, [wTownMapCanFlyHere]
	and a
	ret z
	ld a, [wPokegearMapCursorSpawnpoint]
	ld [wDefaultSpawnpoint], a
	ld a, BANK(FlyFunction.FlyScript)
	ld hl, FlyFunction.FlyScript
	call FarQueueScript
	; fallthrough
.cancel
	ld hl, wJumptableIndex
	set 7, [hl]
	ret

.DPad:
	ld hl, hJoyLast
	ld a, [hl]
	and PAD_UP
	jr nz, .up
	ld a, [hl]
	and PAD_DOWN
	jr nz, .down
	ret

.up
	ld hl, wPokegearMapCursorLandmark
	ld a, [hl]
	cp d
	jr c, .wrap_around_up
	ld a, e
	dec a
	ld [hl], a
.wrap_around_up
	inc [hl]
	jr .done_dpad

.down
	ld hl, wPokegearMapCursorLandmark
	ld a, [hl]
	cp e
	jr nz, .wrap_around_down
	ld a, d
	inc a
	ld [hl], a
.wrap_around_down
	dec [hl]

.done_dpad
	ld a, [wPokegearMapCursorLandmark]
	call PokegearMap_UpdateLandmarkName
	ld a, [wPokegearMapCursorObjectPointer]
	ld c, a
	ld a, [wPokegearMapCursorObjectPointer + 1]
	ld b, a
	ld a, [wPokegearMapCursorLandmark]
	jmp PokegearMap_UpdateCursorPosition

PokegearMap_InitPlayerIcon:
	push af
	call InitializePokegearPlayerIcon
	pop af
	ld e, a
	push bc
	farcall GetLandmarkCoords
	pop bc
	ld hl, SPRITEANIMSTRUCT_XCOORD
	add hl, bc
	ld [hl], e
	ld hl, SPRITEANIMSTRUCT_YCOORD
	add hl, bc
	ld [hl], d
	ret

PokegearMap_InitCursor:
	push af
	depixel 0, 0
	ld a, SPRITE_ANIM_INDEX_POKEGEAR_MODE_ARROW
	call InitSpriteAnimStruct
	ld hl, SPRITEANIMSTRUCT_TILE_ID
	add hl, bc
	ld [hl], $4
	ld hl, SPRITEANIMSTRUCT_ANIM_SEQ_ID
	add hl, bc
	ld [hl], SPRITE_ANIM_SEQ_NULL
	pop af
	push bc
	call PokegearMap_UpdateCursorPosition
	pop bc
	ret

TownMap_UpdateLandmarkName:
	hlcoord 0, 0
	jr _UpdateLandmarkName

PokegearMap_UpdateLandmarkName:
	hlcoord 8, 0
	; fallthrough
_UpdateLandmarkName:
	push hl
	push af
	lb bc, 2, 12
	call ClearBox
	pop af
	ld e, a
	push de
	farcall GetLandmarkName
	pop de
	pop hl
	ld a, $44 ; up/down arrow
	ld [hli], a
	push hl
	ld hl, wStringBuffer1
	ld d, h
	ld e, l
.loop
	ld a, [hl]
	cp '@'
	jr z, .end
	cp '¯'
	jr z, .line_break
	inc hl
	jr .loop
.line_break
	ld [hl], '<LNBRK>'
.end
	pop hl
	rst PlaceString
	ret

PokegearMap_UpdateCursorPosition:
	push bc
	ld e, a
	farcall GetLandmarkCoords
	pop bc
	ld hl, SPRITEANIMSTRUCT_XCOORD
	add hl, bc
	ld [hl], e
	ld hl, SPRITEANIMSTRUCT_YCOORD
	add hl, bc
	ld [hl], d
	ret

TownMap_GetKantoLandmarkLimits:
	lb de, NUM_LANDMARKS - 1, KANTO_LANDMARK
	ret

Pokegear_SwitchPage:
	ld de, SFX_READ_TEXT_2
	call PlaySFX
	ld a, c
	ld [wJumptableIndex], a
	ld a, b
	ld [wPokegearCard], a
	ld hl, wSpriteAnim2
	ld bc, wSpriteAnimationStructsEnd - wSpriteAnim2
	xor a
	rst ByteFill
	ld a, 2
	ld [wSpriteAnimCount], a
	ret

Pokegear_LoadTilemapRLE:
	; Format: repeat count, tile ID
	; Terminated with $ff
	decoord 0, 0
	jmp CopyRLE

PokegearText_PressAnyButtonToExit:
	; Press any button to exit.
	text_farend _PokegearPressButtonText
PokegearSpritesGFX:
INCBIN "gfx/pokegear/pokegear_sprites.2bpp.lzp"

ClockTilemapRLE:
INCBIN "gfx/pokegear/clock.tilemap.rle"

; called from engine/sprite_anims.asm

_TownMap:
	ld hl, wOptions1
	ld a, [hl]
	push af
	set NO_TEXT_SCROLL, [hl]

	ldh a, [hInMenu]
	push af
	ld a, $1
	ldh [hInMenu], a

	ld a, [wStateFlags]
	push af
	xor a
	ld [wStateFlags], a

	call ClearBGPalettes
	call ClearTileMap
	call ClearSprites
	call DisableLCD
	farcall InitPokegearPalettes
	call Pokegear_LoadGFX
	call ClearSpriteAnims
	ld a, 8
	call SkipMusic
	ld a, LCDC_DEFAULT
	ldh [rLCDC], a
	call TownMap_InitCursorAndPlayerIconPositions
	ld [wTownMapPlayerIconLandmark], a
	ld [wTownMapCursorLandmark], a
	xor a
	assert NO_BG_MAP_TRANSFER == 0
	ldh [hBGMapMode], a
	call .InitTilemap
	call ApplyAttrAndTilemapInVBlank
	ld a, [wTownMapPlayerIconLandmark]
	call PokegearMap_InitPlayerIcon
	ld a, [wTownMapCursorLandmark]
	call PokegearMap_InitCursor
	ld a, c
	ld [wTownMapCursorObjectPointer], a
	ld a, b
	ld [wTownMapCursorObjectPointer + 1], a
	ld a, CGB_POKEGEAR_PALS
	call GetCGBLayout
	call SetDefaultBGPAndOBP
	ld a, %11100100
	call DmgToCgbObjPal0
	call DelayFrame

	call TownMap_GetKantoLandmarkLimits
	call .loop
	pop af
	ld [wStateFlags], a
	pop af
	ldh [hInMenu], a
	pop af
	ld [wOptions1], a
	jmp ClearBGPalettes

.loop
	call JoyTextDelay
	ld hl, hJoyPressed
	ld a, [hl]
	and PAD_B
	ret nz

	ld hl, hJoyLast
	ld a, [hl]
	and PAD_UP
	jr nz, .pressed_up

	ld a, [hl]
	and PAD_DOWN
	jr nz, .pressed_down
.loop2
	push de
	farcall PlaySpriteAnimations
	pop de
	call DelayFrame
	jr .loop

.pressed_up
	ld hl, wTownMapCursorLandmark
	ld a, [hl]
	cp d
	jr c, .okay
	ld a, e
	dec a
	ld [hl], a

.okay
	inc [hl]
	push de
	jr .next

.pressed_down
	ld hl, wTownMapCursorLandmark
	ld a, [hl]
	cp e
	jr nz, .okay2
	ld a, d
	inc a
	ld [hl], a

.okay2
	dec [hl]
	push de

.next
	ld a, [wTownMapCursorLandmark]
	call TownMap_UpdateLandmarkName
	ld a, [wTownMapCursorObjectPointer]
	ld c, a
	ld a, [wTownMapCursorObjectPointer + 1]
	ld b, a
	ld a, [wTownMapCursorLandmark]
	call PokegearMap_UpdateCursorPosition
	pop de
	jr .loop2

.InitTilemap:
	call PokegearMap
	ld a, $06
	hlcoord 12, 0
	ld [hl], a
	hlcoord 12, 1
	ld [hl], $16
	hlcoord 0, 2
	ld [hli], a
	inc a
	ld bc, NAME_LENGTH
	hlcoord 1, 2
	rst ByteFill
	ld [hl], $27
	ld a, [wTownMapCursorLandmark]
	call TownMap_UpdateLandmarkName
	call TownMapPals

	jmp TownMapKantoFlips

TownMap_InitFlyPossible:
	lb de, FLY, HM_FLY
	farcall CheckPartyMove
	jr c, .no_fly
	ld de, ENGINE_THUNDERBADGE
	farcall CheckBadge
	jr c, .no_fly
	farcall CheckFlyAllowedOnMap
	jr nz, .no_fly
	ld a, TRUE
	jr .done
.no_fly
	xor a ; FALSE
	ld [wTownMapCanFlyHere], a
.done
	ld [wTownMapCanShowFly], a
	ret

AnimateTownMapFly:
	push bc
	ld a, [wPokegearMapCursorLandmark]
	ld b, a
	ld hl, Flypoints
.loop
	ld a, [hli]
	inc a
	jr z, .done
	dec a
	cp b
	jr z, .found
	inc hl
	jr .loop

.found
	ld a, [hli]
	ld c, a
	ld [wPokegearMapCursorSpawnpoint], a
	call HasVisitedSpawn
	and a
	jr z, .done
	ld a, SCREEN_HEIGHT_PX
.done
	pop bc
	ld hl, SPRITEANIMSTRUCT_YCOORD
	add hl, bc
	ld [hl], a
	ld [wTownMapCanFlyHere], a
	ret

PokegearMap:
	call LoadTownMapGFX
	jmp FillKantoMap

_FlyMap:
	call ClearBGPalettes
	call ClearTileMap
	call ClearSprites
	ld hl, hInMenu
	ld a, [hl]
	push af
	ld [hl], $1
	xor a
	assert NO_BG_MAP_TRANSFER == 0
	ldh [hBGMapMode], a
	call ClearSpriteAnims
	call LoadTownMapGFX
	call FlyMap
	ld a, CGB_FLY_MAP
	call GetCGBLayout
	call SetDefaultBGPAndOBP
.loop
	call JoyTextDelay
	ld hl, hJoyPressed
	ld a, [hl]
	and PAD_B
	jr nz, .pressedB
	ld a, [hl]
	and PAD_A
	jr nz, .pressedA
	call FlyMapScroll
	call GetMapCursorCoordinates
	farcall PlaySpriteAnimations
	call DelayFrame
	jr .loop

.pressedB
	ld a, -1
	jr .exit

.pressedA
	ld a, [wTownMapPlayerIconLandmark]
	ld l, a
	ld h, 0
	add hl, hl
	ld de, Flypoints + 1
	add hl, de
	ld a, [hl]
.exit
	ld [wTownMapPlayerIconLandmark], a
	pop af
	ldh [hInMenu], a
	call ClearBGPalettes
	ld a, $90
	ldh [hWY], a
	xor a ; LOW(vBGMap0)
	ldh [hBGMapAddress], a
	ld a, HIGH(vBGMap0)
	ldh [hBGMapAddress + 1], a
	ld a, [wTownMapPlayerIconLandmark]
	ld e, a
	ret

FlyMapScroll:
	ld a, [wStartFlypoint]
	ld e, a
	ld a, [wEndFlypoint]
	ld d, a
	ld hl, hJoyLast
	ld a, [hl]
	and PAD_UP
	jr nz, .ScrollNext
	ld a, [hl]
	and PAD_DOWN
	jr nz, .ScrollPrev
	ret

.ScrollNext:
	ld hl, wTownMapPlayerIconLandmark
	ld a, [hl]
	cp d
	jr nz, .NotAtEndYet
	ld a, e
	dec a
	ld [hl], a
.NotAtEndYet:
	inc [hl]
	call CheckIfVisitedFlypoint
	jr z, .ScrollNext
	jr .Finally

.ScrollPrev:
	ld hl, wTownMapPlayerIconLandmark
	ld a, [hl]
	cp e
	jr nz, .NotAtStartYet
	ld a, d
	inc a
	ld [hl], a
.NotAtStartYet:
	dec [hl]
	call CheckIfVisitedFlypoint
	jr z, .ScrollPrev
.Finally:
	call TownMapBubble
	call ApplyTilemapInVBlank
	xor a
	assert NO_BG_MAP_TRANSFER == 0
	ldh [hBGMapMode], a
	ret

TownMapBubble:
; Draw the bubble containing the location text in the town map HUD

; Top-left corner
	hlcoord 1, 0
	ld a, $40
	ld [hli], a
; Top row
	ld bc, 16
	ld a, ' '
	rst ByteFill
; Top-right corner
	ld [hl], $41
	hlcoord 1, 1

; Middle row
	ld bc, 18
	ld a, ' '
	rst ByteFill

; Bottom-left corner
	hlcoord 1, 2
	ld a, $42
	ld [hli], a
; Bottom row
	ld bc, 16
	ld a, ' '
	rst ByteFill
; Bottom-right corner
	ld [hl], $43

; Print "Where?"
	hlcoord 2, 0
	ld de, .Where
	rst PlaceString
; Print the name of the default flypoint
	call .Name
; Up/down arrows
	hlcoord 18, 1
	ld [hl], $44
	ret

.Where:
	db "Where?@"

.Name:
; We need the map location of the default flypoint
	ld a, [wTownMapPlayerIconLandmark]
	ld l, a
	ld h, 0
	add hl, hl ; two bytes per flypoint
	ld de, Flypoints
	add hl, de
	ld e, [hl]
	farcall GetLandmarkName
	ld de, wStringBuffer1
	hlcoord 2, 1
	rst PlaceString
	ret

GetMapCursorCoordinates:
	ld a, [wTownMapPlayerIconLandmark]
	ld l, a
	ld h, 0
	add hl, hl
	ld de, Flypoints
	add hl, de
	ld e, [hl]
	farcall GetLandmarkCoords
	ld hl, wTownMapCursorCoordinates
	ld a, [hli]
	ld h, [hl]
	ld l, a
	ld bc, 4
	add hl, bc
	ld a, e
	ld [hli], a
	ld [hl], d
	ret

CheckIfVisitedFlypoint:
; Check if the flypoint loaded in [hl] has been visited yet.
	push bc
	push de
	push hl
	ld l, [hl]
	ld h, 0
	add hl, hl
	ld de, Flypoints + 1
	add hl, de
	ld c, [hl]
	call HasVisitedSpawn
	pop hl
	pop de
	pop bc
	and a
	ret

HasVisitedSpawn:
; Check if spawn point c has been visited.
	ld hl, wVisitedSpawns
	ld b, CHECK_FLAG
	ld d, 0
	farcall SmallFlagAction
	ld a, c
	ret

INCLUDE "data/maps/flypoints.asm"

FlyMap:
	call GetCurrentLandmark
	push af
; Start from Pallet Town
	ld a, FLY_PALLET
	ld [wTownMapPlayerIconLandmark], a
; Flypoints begin at Pallet Town...
	ld [wStartFlypoint], a
; ...and end at Indigo Plateau
	ld a, NUM_FLYPOINTS - 1
	ld [wEndFlypoint], a
; Fill out the map
	call FillKantoMap
	call TownMapBubble
	call TownMapPals
	call TownMapKantoFlips
	call .MapHud
	pop af
	jmp TownMapPlayerIcon

.MapHud:
	hlbgcoord 0, 0 ; BG Map 0
	call TownMapBGUpdate
	call TownMapMon
	ld a, c
	ld [wTownMapCursorCoordinates], a
	ld a, b
	ld [wTownMapCursorCoordinates + 1], a
	ret

TownMapBGUpdate:
; Update BG Map tiles and attributes

; BG Map address
	ld a, l
	ldh [hBGMapAddress], a
	ld a, h
	ldh [hBGMapAddress + 1], a
	ld a, TRANSFER_ATTRMAP
	ldh [hBGMapMode], a
	; wait to update the whole screen's palettes.
	ld c, 3
	call DelayFrames
	call ApplyTilemapInVBlank
	xor a
	assert NO_BG_MAP_TRANSFER == 0
	ldh [hBGMapMode], a
	ret

FillKantoMap:
	ld de, KantoMap
FillTownMap:
	hlcoord 0, 0
.loop
	ld a, [de]
	cp -1
	ret z
	; [de] == yxTTTTTT
	ld a, [de]
	and %00111111
	; a == 00TTTTTT
	ld [hli], a
	inc de
	jr .loop

TownMapPals:
; Assign palettes based on tile ids
	hlcoord 0, 0
	decoord 0, 0, wAttrmap
	ld bc, SCREEN_AREA
.loop
	ld a, [hli]
	push hl
	cp $40 ; tiles after TownMapGFX use palette 0
	jr nc, .pal0
	call GetNextTownMapTilePalette
	jr .update
.pal0
	xor a
.update
	pop hl
	ld [de], a
	inc de
	dec bc
	ld a, b
	or c
	jr nz, .loop
	ret

GetNextTownMapTilePalette:
; The palette data is condensed to nybbles, least-significant first.
	ld hl, .PalMap
	srl a
	jr c, .odd
; Even-numbered tile ids take the bottom nybble...
	; hl += a
	add l
	ld l, a
	adc h
	sub l
	ld h, a
	ld a, [hl]
	and %111
	ret

.odd
; ...and odd ids take the top.
	; hl += a
	add l
	ld l, a
	adc h
	sub l
	ld h, a
	ld a, [hl]
	swap a
	and %111
	ret

.PalMap:
MACRO townmappals
	rept _NARG / 2
		dn \2, \1
		shift 2
	endr
ENDM
	townmappals 2, 2, 2, 3, 3, 6, 1, 1, 4, 4, 4, 5, 6, 7, 7, 6
	townmappals 2, 2, 2, 3, 3, 6, 1, 1, 4, 4, 4, 6, 4, 4, 1, 1
	townmappals 2, 2, 2, 6, 6, 6, 1, 1, 4, 4, 4, 7, 2, 4, 1, 1
	townmappals 2, 2, 2, 2, 4, 4, 6, 0, 0, 0, 0, 0, 0, 0, 0, 0

TownMapKantoFlips:
	decoord 0, 0, KantoMap

	hlcoord 0, 0, wAttrmap
	ld bc, SCREEN_AREA
.loop
	; [de] == YXtttttt
	ld a, [de]
	and %11000000
	srl a
	; a == 0YX00000
	or [hl]
	ld [hli], a
	inc de
	dec bc
	ld a, b
	or c
	jr nz, .loop
	ret

TownMapMon:
; Draw the FlyMon icon at town map location in

	farcall SetFlyMonColor
; Get FlyMon icon
	ld e, 8 ; starting tile in VRAM
	farcall FlyFunction_GetMonIcon
; Animation/palette
	depixel 0, 0
	ld a, SPRITE_ANIM_INDEX_PARTY_MON
	call InitSpriteAnimStruct
	ld hl, SPRITEANIMSTRUCT_TILE_ID
	add hl, bc
	ld [hl], $8
	ld hl, SPRITEANIMSTRUCT_ANIM_SEQ_ID
	add hl, bc
	ld [hl], SPRITE_ANIM_SEQ_NULL
	ret

TownMapPlayerIcon:
; Draw the player icon at town map location in a
	push af
	farcall GetPlayerIcon
; Standing icon
	ld hl, vTiles0 tile $10
	ld c, 4 ; # tiles
	push bc
	push de
	call Request2bppInWRA6
	pop de
	pop bc
; Walking icon
	ld hl, $c0
	add hl, de
	ld d, h
	ld e, l
	ld hl, vTiles0 tile $14
	call Request2bppInWRA6
; Animation/palette
	call InitializePokegearPlayerIcon
	pop af
	ld e, a
	push bc
	farcall GetLandmarkCoords
	pop bc
	ld hl, SPRITEANIMSTRUCT_XCOORD
	add hl, bc
	ld [hl], e
	ld hl, SPRITEANIMSTRUCT_YCOORD
	add hl, bc
	ld [hl], d
	ret

InitializePokegearPlayerIcon:
	depixel 0, 0
	ld a, [wPlayerGender]
	add LOW(.PlayerSpriteAnims)
	ld l, a
	adc HIGH(.PlayerSpriteAnims)
	sub l
	ld h, a
	ld a, [hl]
	call InitSpriteAnimStruct
	ld hl, SPRITEANIMSTRUCT_TILE_ID
	add hl, bc
	ld [hl], $10
	ret

.PlayerSpriteAnims:
INCLUDE "data/player/sprite_anims.asm"

LoadTownMapGFX:
	ld de, vTiles2
	ld hl, TownMapGFX
	lb bc, BANK(TownMapGFX), $45
	jmp DecompressRequest2bpp

KantoMap:
INCBIN "gfx/town_map/kanto.bin"

PokegearGFX:
INCBIN "gfx/pokegear/pokegear.2bpp.lzp"
