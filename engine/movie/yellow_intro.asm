; Pokémon Yellow's opening: the Game Freak shooting star and the Pikachu movie.
; Ported from pokeyellow (engine/movie/intro.asm, engine/movie/splash.asm,
; engine/movie/intro_yellow.asm, engine/gfx/animated_objects.asm).
;
; Gen 1 colors the screen on CGB through the DMG palette registers: each of
; the four "base" palettes is turned into a CGB palette by mapping its colors
; through rBGP (BG palettes 0-3), rOBP0 (OBJ palettes 0-3) and rOBP1 (OBJ
; palettes 4-7) (pokeyellow's DMGPalToCGBPal). The port keeps the registers in
; wYIBGP/wYIOBP0/wYIOBP1 and YI_UpdatePals does the same mapping, so the
; flashes and fades come out as on pokeyellow's GBC build.

; YI_SpawnStateData indexes (pokeyellow's INTRO_FRAMESET_*)
	const_def
	const YI_FRAMESET_00              ; 00
	const YI_FRAMESET_PIKACHU_FAR     ; 01
	const YI_FRAMESET_PIKACHU_MID     ; 02
	const YI_FRAMESET_PIKACHU_NEAR    ; 03
	const YI_FRAMESET_PIKACHU_UNUSED  ; 04
	const YI_FRAMESET_PIKACHU_SURFING ; 05
	const YI_FRAMESET_PIKACHU_FLYING  ; 06
	const YI_FRAMESET_PIKACHU_THUNDER ; 07
	const YI_FRAMESET_SPEED_BAR       ; 08
	const YI_FRAMESET_PIKACHU_EYES    ; 09
	const YI_FRAMESET_CHEEK_SPARKS    ; 0a
DEF NUM_YI_FRAMESETS EQU const_value

; YI_OAMData indexes (pokeyellow's INTRO_OAMSET_*)
	const_def
	const YI_OAMSET_00              ; 00
	const YI_OAMSET_PIKACHU_FAR_1   ; 01
	const YI_OAMSET_PIKACHU_FAR_2   ; 02
	const YI_OAMSET_PIKACHU_FAR_3   ; 03
	const YI_OAMSET_PIKACHU_MID_1   ; 04
	const YI_OAMSET_PIKACHU_MID_2   ; 05
	const YI_OAMSET_PIKACHU_MID_3   ; 06
	const YI_OAMSET_PIKACHU_NEAR_1  ; 07
	const YI_OAMSET_PIKACHU_NEAR_2  ; 08
	const YI_OAMSET_PIKACHU_NEAR_3  ; 09
	const YI_OAMSET_PIKACHU_UNUSED  ; 0a
	const YI_OAMSET_PIKACHU_SURFING ; 0b
	const YI_OAMSET_PIKACHU_FLYING  ; 0c
	const YI_OAMSET_PIKACHU_THUNDER ; 0d
	const YI_OAMSET_SPEED_BAR       ; 0e
	const YI_OAMSET_PIKACHU_EYES_1  ; 0f
	const YI_OAMSET_PIKACHU_EYES_2  ; 10
	const YI_OAMSET_PIKACHU_EYES_3  ; 11
	const YI_OAMSET_CHEEK_SPARKS_1  ; 12
	const YI_OAMSET_CHEEK_SPARKS_2  ; 13
DEF NUM_YI_OAMSETS EQU const_value

MACRO yi_frame
	db \1 ; oam set
	db \2 ; duration
ENDM

MACRO yi_endanim
	db $ff
ENDM

MACRO yi_dorestart
	db $fe
ENDM

; animated object struct (pokeyellow's animated_object)
	rsreset
DEF YI_OBJ_INDEX       rb
DEF YI_OBJ_FRAMESET    rb
DEF YI_OBJ_CALLBACK    rb
DEF YI_OBJ_TILE        rb
DEF YI_OBJ_X           rb
DEF YI_OBJ_Y           rb
DEF YI_OBJ_X_OFFSET    rb
DEF YI_OBJ_Y_OFFSET    rb
DEF YI_OBJ_DURATION    rb
DEF YI_OBJ_DURATION_OFFSET rb
DEF YI_OBJ_FRAME_INDEX rb
DEF YI_OBJ_FIELD_B     rb
DEF YI_OBJ_FIELD_C     rb
DEF YI_OBJ_LENGTH EQU $10
DEF YI_NUM_OBJECTS EQU 10

; Gen 1: OBJ palettes 4-7 are OBP1's
DEF YI_OAM_HIGH_PALS EQU 1 << 2

; base palettes (pokeyellow's CGBBasePalettes)
MACRO yi_pal
	if !STRCMP("\1", "ROUTE")
		RGB 31,31,31, 16,31,04, 11,23,31, 03,03,03
	elif !STRCMP("\1", "MEWMON")
		RGB 31,31,31, 31,31,00, 31,01,01, 03,03,03
	elif !STRCMP("\1", "PIKACHUS_BEACH")
		RGB 31,31,31, 31,31,00, 11,23,31, 03,03,03
	elif !STRCMP("\1", "LOGO1")
		RGB 31,31,31, 31,31,00, 31,00,00, 31,00,00
	elif !STRCMP("\1", "LOGO2")
		RGB 31,31,31, 31,31,00, 07,07,25, 00,00,17
	elif !STRCMP("\1", "PURPLEMON")
		RGB 31,31,31, 25,15,31, 19,00,22, 03,03,03
	elif !STRCMP("\1", "GAMEFREAK")
		RGB 31,31,31, 31,19,00, 19,19,00, 03,03,03
	elif !STRCMP("\1", "REDMON")
		RGB 31,31,31, 31,17,00, 31,00,00, 03,03,03
	elif !STRCMP("\1", "VIRIDIAN")
		RGB 31,31,31, 19,31,00, 11,23,31, 03,03,03
	elif !STRCMP("\1", "BLUEMON")
		RGB 31,31,31, 16,18,31, 00,01,25, 03,03,03
	else
		fail "unknown base palette \1"
	endc
ENDM

YI_GenericPals: ; PalPacket_Generic
	yi_pal MEWMON
	yi_pal ROUTE
	yi_pal ROUTE
	yi_pal ROUTE

YI_PikachusBeachPals: ; YellowIntroPaletteAction with e = 1
	yi_pal PIKACHUS_BEACH
	yi_pal MEWMON
	yi_pal PIKACHUS_BEACH
	yi_pal PIKACHUS_BEACH

YI_GameFreakPals: ; PalPacket_GameFreakIntro
	yi_pal GAMEFREAK
	yi_pal REDMON
	yi_pal VIRIDIAN
	yi_pal BLUEMON

YI_TitleScreenPals:: ; PalPacket_Titlescreen
	yi_pal LOGO2
	yi_pal LOGO1
	yi_pal MEWMON
	yi_pal PURPLEMON

YI_SetBasePals::
; hl = four base palettes
	ld de, wYIBasePals
	ld bc, 4 palettes
	rst CopyBytes
	ret

YI_SetDMGPals::
; a = BGP, d = OBP0, e = OBP1
	ld [wYIBGP], a
	ld a, d
	ld [wYIOBP0], a
	ld a, e
	ld [wYIOBP1], a
	; fallthrough

YI_UpdatePals::
; Turn the four base palettes into CGB palettes through the DMG registers.
	ldh a, [rWBK]
	push af
	ld a, BANK(wBGPals2)
	ldh [rWBK], a
	ld a, [wYIBGP]
	ld de, wBGPals2
	call .Convert
	ld a, [wYIOBP0]
	ld de, wOBPals2
	call .Convert
	ld a, [wYIOBP1]
	ld de, wOBPals2 + 4 palettes
	call .Convert
	pop af
	ldh [rWBK], a
	; with the LCD off there is no V-blank to apply them
	ldh a, [rLCDC]
	bit B_LCDC_ENABLE, a
	jmp z, ForceUpdateCGBPals
	ld a, TRUE
	ldh [hCGBPalUpdate], a
	ret

.Convert:
; a = DMG palette register, de = 4 palettes to fill
	ld hl, wYIBasePals
	ld c, 4
.pal_loop
	ld b, PAL_COLORS
.color_loop
	push af
	push hl
	and %11
	add a
	add l
	ld l, a
	adc h
	sub l
	ld h, a
	ld a, [hli]
	ld [de], a
	inc de
	ld a, [hl]
	ld [de], a
	inc de
	pop hl
	pop af
	rrca
	rrca
	dec b
	jr nz, .color_loop
	push de
	ld de, 1 palettes
	add hl, de
	pop de
	dec c
	jr nz, .pal_loop
	ret

YI_CheckForUserInterruption:
; Wait c frames; return carry if A or Start is pressed (Gen 1's
; CheckForUserInterruption).
	call DelayFrame
	push bc
	call GetJoypad
	pop bc
	ldh a, [hJoyDown]
	and PAD_A | PAD_START
	jr nz, .input
	dec c
	jr nz, YI_CheckForUserInterruption
	and a
	ret

.input
	scf
	ret

YI_UpdateMusicCTimes:
; Gen 1's UpdateMusicCTimes: the music keeps time while the LCD is off
; (no V-blank runs the sound engine).
	call UpdateSound
	dec c
	jr nz, YI_UpdateMusicCTimes
	ret

YI_FillMemory:
; fill bc bytes at hl with a
	push de
	ld e, a
.loop
	ld a, e
	ld [hli], a
	dec bc
	ld a, c
	or b
	jr nz, .loop
	pop de
	ret

YI_ClearBGMapAttrs:
; zero the attributes of vBGMap0 and vBGMap1 (LCD off)
	ld a, 1
	ldh [rVBK], a
	ld hl, vBGMap0
	ld bc, 2 * TILEMAP_AREA
	xor a
	call YI_FillMemory
	xor a
	ldh [rVBK], a
	ret

YI_CopyTilemapToVRAM:
; Copy wTilemap to vBGMap0 through V-blank in three frames (Gen 1's
; hAutoBGTransferEnabled for three frames).
	xor a
	ldh [hBGMapAddress], a
	ld a, HIGH(vBGMap0)
	ldh [hBGMapAddress + 1], a
	call ApplyTilemapInVBlank
	call DelayFrame
	xor a
	assert NO_BG_MAP_TRANSFER == 0
	ldh [hBGMapMode], a
	ret

; Game Freak splash ("PlayShootingStar")

YellowSplash::
; Return carry if the player interrupted it.
	xor a
	assert NO_BG_MAP_TRANSFER == 0
	ldh [hBGMapMode], a
	ldh [hSCX], a
	ldh [hSCY], a
	ld a, $90
	ldh [hWY], a
	ld a, 7
	ldh [hWX], a
	call ClearSprites
	ld hl, YI_GameFreakPals
	call YI_SetBasePals
	ld a, %11100100
	lb de, %11100100, %11100100
	call YI_SetDMGPals
	call DisableLCD
	call YI_ClearBGMapAttrs
; black bars at the top and bottom
	call YI_DrawLetterbox
; the black and white tiles
	ld hl, vTiles2
	ld bc, 1 tiles
	xor a
	call YI_FillMemory
	ld hl, vTiles2 tile $01
	ld bc, 1 tiles
	ld a, $ff
	call YI_FillMemory
; the Game Freak logo and the stars, as OBJ tiles $80-$a2
	ld hl, YI_GameFreakIntroGFX
	ld de, vTiles1
	ld bc, YI_GameFreakIntroGFXEnd - YI_GameFreakIntroGFX
	rst CopyBytes
	ld hl, YI_ShootingStarGFX
	ld de, vTiles1 tile $20
	ld bc, YI_ShootingStarGFXEnd - YI_ShootingStarGFX
	rst CopyBytes
	ld a, LCDC_DEFAULT
	ldh [rLCDC], a
	ld c, 64
	call DelayFrames
	call YI_AnimateShootingStar
	jr c, .done ; skip the delay if the user interrupted the animation
	ld c, 40
	call DelayFrames
	and a
.done
	push af
	call ClearSprites
	ld c, 3
	call DelayFrames
	pop af
	ret

YI_DrawLetterbox:
; vBGMap0: rows 0-3 and 14-17 black, rows 4-13 white (LCD off)
	ld hl, vBGMap0
	ld bc, TILEMAP_WIDTH * 4
	ld a, $1
	call YI_FillMemory
	ld bc, TILEMAP_WIDTH * 10
	xor a
	call YI_FillMemory
	ld bc, TILEMAP_WIDTH * 4
	ld a, $1
	call YI_FillMemory
	ld bc, TILEMAP_AREA - TILEMAP_WIDTH * SCREEN_HEIGHT
	xor a
	jmp YI_FillMemory

YI_AnimateShootingStar:
	call YI_LoadShootingStarGraphics
	ld de, SFX_SHOOTING_STAR
	call PlaySFX

; Move the big star down and left across the screen.
	ld hl, wShadowOAM
	lb bc, $a0, $4
.bigStarLoop
	push hl
	push bc
.bigStarInnerLoop
	ld a, [hl] ; Y
	add 4
	ld [hli], a
	ld a, [hl] ; X
	add -4
	ld [hli], a
	inc hl
	inc hl
	dec c
	jr nz, .bigStarInnerLoop
	ld c, 1
	call YI_CheckForUserInterruption
	pop bc
	pop hl
	ret c
	ld a, [hl]
	cp 80
	jr nz, .next
	jr .bigStarLoop
.next
	cp b
	jr nz, .bigStarLoop

; Clear big star OAM.
	ld hl, wShadowOAMSprite00YCoord
	ld c, 4
	ld de, OBJ_SIZE
.clearOAMLoop
	ld [hl], SCREEN_HEIGHT_PX + OAM_Y_OFS
	add hl, de
	dec c
	jr nz, .clearOAMLoop

; Make Gamefreak logo flash.
	ld b, 3
.flashLogoLoop
	ld hl, wYIOBP0
	rrc [hl]
	rrc [hl]
	push bc
	call YI_UpdatePals
	pop bc
	ld c, 10
	call YI_CheckForUserInterruption
	ret c
	dec b
	jr nz, .flashLogoLoop

; Copy 24 instances of the small stars OAM data.
; Note that their coordinates put them off-screen.
	ld de, wShadowOAM
	ld a, 24
.initSmallStarsOAMLoop
	push af
	ld hl, .SmallStarsOAM
	ld bc, .SmallStarsOAMEnd - .SmallStarsOAM
	rst CopyBytes
	pop af
	dec a
	jr nz, .initSmallStarsOAMLoop

; Animate the small stars falling from the Gamefreak logo.
	xor a
	ld [wYIMoveDownSmallStarsCount], a
	ld hl, .SmallStarsWaveCoordsPointerTable
	ld c, 6
.smallStarsLoop
	ld a, [hli]
	ld e, a
	ld a, [hli]
	ld d, a
	push bc
	push hl
	ld hl, wShadowOAMSprite20
	ld c, 4
.smallStarsInnerLoop ; introduce new wave of 4 small stars OAM entries
	ld a, [de]
	cp -1
	jr z, .next2
	ld [hli], a ; Y
	inc de
	ld a, [de]
	ld [hli], a ; X
	inc de
	inc hl
	push bc
	ld a, [de]
	ld b, a
	ld a, [hl]
	and $f0
	or b
	ld [hl], a
	inc de
	pop bc
	inc hl
	dec c
	jr nz, .smallStarsInnerLoop
	ld a, [wYIMoveDownSmallStarsCount]
	cp 24
	jr z, .next2
	add 6 ; should be 4, but the extra 2 aren't visible on screen
	ld [wYIMoveDownSmallStarsCount], a
.next2
	call .MoveDownSmallStars
	push af

; shift the existing OAM entries down to make room for the next wave
	ld hl, wShadowOAMSprite04
	ld de, wShadowOAM
	ld bc, OBJ_SIZE * 20
	rst CopyBytes

	pop af
	pop hl
	pop bc
	ret c
	dec c
	jr nz, .smallStarsLoop
	and a
	ret

.MoveDownSmallStars:
	ld b, 8
.moveLoop
	ld hl, wShadowOAMSprite23
	ld a, [wYIMoveDownSmallStarsCount]
	ld de, -4
	ld c, a
.moveInnerLoop
	inc [hl] ; Y
	add hl, de
	dec c
	jr nz, .moveInnerLoop
; Toggle the palette so that the lower star in the small stars tile blinks in
; and out.
	ld a, [wYIOBP1]
	xor %10100000
	ld [wYIOBP1], a
	push bc
	call YI_UpdatePals
	pop bc
	ld c, 3
	call YI_CheckForUserInterruption
	ret c
	dec b
	jr nz, .moveLoop
	ret

.SmallStarsOAM:
	dbsprite  0,  0,  0,  0, $a2, OAM_PRIO | OAM_PAL1
.SmallStarsOAMEnd:

.SmallStarsWaveCoordsPointerTable:
	dw .SmallStarsWave1Coords
	dw .SmallStarsWave2Coords
	dw .SmallStarsWave3Coords
	dw .SmallStarsWave4Coords
	dw .SmallStarsEmptyWave
	dw .SmallStarsEmptyWave

; The stars that fall from the Gamefreak logo come in 4 waves of 4 OAM entries.
; These arrays contain the Y and X coordinates and the CGB palette of each.
.SmallStarsWave1Coords:
	db $68, $30, $05
	db $68, $40, $05
	db $68, $58, $04
	db $68, $78, $07
.SmallStarsWave2Coords:
	db $68, $38, $05
	db $68, $48, $06
	db $68, $60, $04
	db $68, $70, $07
.SmallStarsWave3Coords:
	db $68, $34, $05
	db $68, $4c, $06
	db $68, $54, $06
	db $68, $64, $07
.SmallStarsWave4Coords:
	db $68, $3c, $05
	db $68, $5c, $04
	db $68, $6c, $07
	db $68, $74, $07
.SmallStarsEmptyWave:
	db -1 ; end

YI_LoadShootingStarGraphics:
	ld a, %11111001
	ld [wYIOBP0], a
	ld a, %10100100
	ld [wYIOBP1], a
	call YI_UpdatePals
	ld hl, .GameFreakLogoOAMData
	ld de, wShadowOAMSprite24
	ld bc, .GameFreakLogoOAMDataEnd - .GameFreakLogoOAMData
	rst CopyBytes
	ld hl, .GameFreakShootingStarOAMData
	ld de, wShadowOAM
	ld bc, .GameFreakShootingStarOAMDataEnd - .GameFreakShootingStarOAMData
	rst CopyBytes
	ret

.GameFreakLogoOAMData:
	dbsprite 10,  9,  0,  0, $8d, 0
	dbsprite 11,  9,  0,  0, $8e, 0
	dbsprite 10, 10,  0,  0, $8f, 0
	dbsprite 11, 10,  0,  0, $90, 0
	dbsprite 10, 11,  0,  0, $91, 0
	dbsprite 11, 11,  0,  0, $92, 0
	dbsprite  6, 12,  0,  0, $80, 0
	dbsprite  7, 12,  0,  0, $81, 0
	dbsprite  8, 12,  0,  0, $82, 0
	dbsprite  9, 12,  0,  0, $83, 0
	dbsprite 10, 12,  0,  0, $93, 0
	dbsprite 11, 12,  0,  0, $84, 0
	dbsprite 12, 12,  0,  0, $85, 0
	dbsprite 13, 12,  0,  0, $83, 0
	dbsprite 14, 12,  0,  0, $81, 0
	dbsprite 15, 12,  0,  0, $86, 0
.GameFreakLogoOAMDataEnd:

.GameFreakShootingStarOAMData:
	dbsprite 20,  0,  0,  0, $a0, OAM_PAL1 | YI_OAM_HIGH_PALS
	dbsprite 21,  0,  0,  0, $a0, OAM_PAL1 | YI_OAM_HIGH_PALS | OAM_XFLIP
	dbsprite 20,  1,  0,  0, $a1, OAM_PAL1 | YI_OAM_HIGH_PALS
	dbsprite 21,  1,  0,  0, $a1, OAM_PAL1 | YI_OAM_HIGH_PALS | OAM_XFLIP
.GameFreakShootingStarOAMDataEnd:

YI_GameFreakIntroGFX:
	INCBIN "gfx/splash/gamefreak_presents.2bpp"
	INCBIN "gfx/splash/gamefreak_logo.2bpp"
	ds 1 tiles, $00 ; blank tile
YI_GameFreakIntroGFXEnd:

YI_ShootingStarGFX:
	INCBIN "gfx/splash/shooting_star.2bpp"
	INCBIN "gfx/splash/falling_star.2bpp"
YI_ShootingStarGFXEnd:

; The Pikachu movie ("PlayIntroScene")

YellowIntro::
	ldh a, [hInMenu]
	push af
	ldh a, [hVBlank]
	push af
	xor a
	ldh [hVBlank], a
	ldh [hMapAnims], a
	assert NO_BG_MAP_TRANSFER == 0
	ldh [hBGMapMode], a
	inc a
	ldh [hInMenu], a
	call YI_InitGFXAndMusic
	call DelayFrame
.loop
	ld a, [wYIScene]
	bit 7, a
	jr nz, .go_to_title_screen
	call GetJoypad
	ldh a, [hJoyPressed]
	and PAD_A | PAD_B | PAD_START
	jr nz, .go_to_title_screen
	call YI_DoScene
	xor a
	ld [wYIOAMBufferOffset], a
	call YI_RunObjectAnimations
	ld a, [wYIScene]
	cp 7
	call z, YI_AlternateSurfingPikachuSpritePalette
	cp 11
	call z, YI_AlternateFlyingPikachuSpritePalette
	call DelayFrame
	jr .loop

.go_to_title_screen
	call YI_BlankPalettes
	call YI_StopLYOverrides
	call DelayFrame
	ld a, $90
	ldh [hWY], a
	call YI_ClearObjectAnimationBuffers
	ld hl, wTilemap
	ld bc, SCREEN_AREA
	xor a
	call YI_FillMemory
	call YI_BlankOAMBuffer
	call YI_CopyTilemapToVRAM
	pop af
	ldh [hVBlank], a
	pop af
	ldh [hInMenu], a
	ret

YI_AlternateSurfingPikachuSpritePalette:
	ld a, [wShadowOAMSprite08Attributes]
	or $1
	ld [wShadowOAMSprite08Attributes], a
	ld a, [wShadowOAMSprite14Attributes]
	or $1
	ld [wShadowOAMSprite14Attributes], a
	ld a, [wShadowOAMSprite16Attributes]
	or $1
	ld [wShadowOAMSprite16Attributes], a
	ld a, [wShadowOAMSprite18Attributes]
	or $1
	ld [wShadowOAMSprite18Attributes], a
	ld a, [wShadowOAMSprite19Attributes]
	or $1
	ld [wShadowOAMSprite19Attributes], a
	ret

YI_AlternateFlyingPikachuSpritePalette:
	ld a, [wShadowOAMSprite18Attributes]
	or $1
	ld [wShadowOAMSprite18Attributes], a
	ld a, [wShadowOAMSprite19Attributes]
	or $1
	ld [wShadowOAMSprite19Attributes], a
	ld a, [wShadowOAMSprite20Attributes]
	or $1
	ld [wShadowOAMSprite20Attributes], a
	ld a, [wShadowOAMSprite25Attributes]
	or $1
	ld [wShadowOAMSprite25Attributes], a
	ld a, [wShadowOAMSprite26Attributes]
	or $1
	ld [wShadowOAMSprite26Attributes], a
	ld a, [wShadowOAMSprite28Attributes]
	or $1
	ld [wShadowOAMSprite28Attributes], a
	ret

YI_DoScene:
	ld a, [wYIScene]
	ld hl, .Jumptable
	call YI_GetJumptableEntry
	jp hl

.Jumptable:
	dw YI_Scene0 ; running pika 1
	dw YI_Scene1 ; wait last
	dw YI_Scene2 ; pikachu kick
	dw YI_Scene3 ; wait last
	dw YI_Scene4 ; running pika 2
	dw YI_Scene5 ; wait last
	dw YI_Scene6 ; surfing pika
	dw YI_Scene7 ; wait last
	dw YI_Scene8 ; running pika 3
	dw YI_Scene9 ; wait last
	dw YI_Scene10 ; flying pika
	dw YI_Scene11 ; wait last
	dw YI_Scene12 ; pika close up
	dw YI_Scene13 ; wait last
	dw YI_Scene14 ; pika thunderbolt
	dw YI_Scene15 ; wait last
	dw YI_Scene16 ; fade to white
	dw YI_Scene17 ; wait and quit

YI_NextScene:
	ld hl, wYIScene
	inc [hl]
	ret

YI_Scene0:
	call YI_StopLYOverrides
	lb de, $58, $58
	ld a, YI_FRAMESET_PIKACHU_FAR
	call YI_SpawnAnimatedObjectAndSavePointer
	xor a
	ldh [hSCX], a
	ldh [hSCY], a
	ld a, $90
	ldh [hWY], a
	ld a, $e4
	lb de, $e4, $c4
	call YI_SetDMGPals
	ld a, 130
	ld [wYISceneTimer], a
	jmp YI_NextScene

YI_Scene1:
	call YI_CheckFrameTimerDecrement
	ret nc
	call YI_MaskCurrentAnimatedObjectStruct
	jmp YI_NextScene

YI_Scene2:
	call YI_BlankPalsDelay2AndDisableLCD
	ld c, $8
	call YI_UpdateMusicCTimes
	call YI_StopLYOverrides
	ld hl, vBGMap0
	ld bc, TILEMAP_AREA
	xor a
	call YI_FillMemory
	call YI_Scene2_PlaceGraphic
	call YI_LoadFlyingSpeedBars
	ld a, $1
	call YI_PrepareNextScenePalette
	call YI_SetTimerFor128Frames
	jmp YI_NextScene

YI_Scene2_PlaceGraphic:
	hlbgcoord 20, 6 ; top-left coordinate
	ld de, TILEMAP_WIDTH
	ld b, 6 ; graphic height
	ld a, $90 ; initial tile ID
.row
	ld c, 6 ; graphic width
	push af
	push hl
.col
	ld [hli], a
	inc a
	dec c
	jr nz, .col
	pop hl
	add hl, de
	pop af
	add $10 ; skip vtiles at the end of each row
	dec b
	jr nz, .row

	ld a, $1
	jr YI_FillKickAttrs

YI_FillKickAttrs:
; the 6x6 kick graphic at (20, 6) gets BG palette a
	hlbgcoord 20, 6
	ld de, TILEMAP_WIDTH
	ld b, 6 ; graphic height
	ld c, a
	ld a, $1
	ldh [rVBK], a
	ld a, c
.attr_row
	ld c, 6 ; graphic width
	push hl
.attr_col
	ld [hli], a
	dec c
	jr nz, .attr_col
	pop hl
	add hl, de
	dec b
	jr nz, .attr_row
	xor a
	ldh [rVBK], a
	ret

YI_LoadFlyingSpeedBars:
	ld hl, .SpeedBarData
	ld a, $8
.loop
; Spawn speed bar object at indicated coordinates with indicated speeds
	push af
	ld e, [hl]
	inc hl
	ld d, [hl]
	inc hl
	ld a, [hli]
	push hl
	push af
	ld a, YI_FRAMESET_SPEED_BAR
	call YI_SpawnAnimatedObject
	pop af
	ld hl, YI_OBJ_FIELD_B
	add hl, bc
	ld [hl], a
	pop hl
	pop af
	dec a
	jr nz, .loop
	ret

.SpeedBarData:
	; y, x, speed
	db $d0, $20, $02
	db $f0, $30, $04
	db $d0, $40, $06
	db $c0, $50, $08
	db $e0, $60, $08
	db $c0, $70, $06
	db $e0, $80, $04
	db $f0, $90, $02

YI_Scene3:
	call YI_CheckFrameTimerDecrement
	jr c, .expired
	ldh a, [hSCX]
	cp $68
	ret z
	add $4
	ldh [hSCX], a
	ret

.expired
	call YI_MaskAllAnimatedObjectStructs
	jmp YI_NextScene

YI_Scene4:
	call YI_BlankPalsDelay2AndDisableLCD
	ld c, $5
	call YI_UpdateMusicCTimes
	xor a
	call YI_FillKickAttrs
	call YI_StopLYOverrides
	call YI_DrawLetterbox
	lb de, $58, $58
	ld a, YI_FRAMESET_PIKACHU_MID
	call YI_SpawnAnimatedObjectAndSavePointer
	xor a
	call YI_PrepareNextScenePalette
	call YI_SetTimerFor128Frames
	jmp YI_NextScene

YI_Scene5:
	call YI_CheckFrameTimerDecrement
	ret nc
	call YI_MaskCurrentAnimatedObjectStruct
	jmp YI_NextScene

YI_Scene6:
	call YI_BlankPalsDelay2AndDisableLCD
	ld c, $5
	call YI_UpdateMusicCTimes
	xor a
	ld [wYISurfWaveFrame], a
	call YI_UpdateSurfWaves
	ld hl, rIE
	set B_IE_STAT, [hl]
	ld a, LOW(rSCY)
	ldh [hLCDCPointer], a
	ld hl, vBGMap0
	ld bc, TILEMAP_WIDTH * 3
	xor a
	call YI_FillMemory
	hlbgcoord 0, 3
	ld c, TILEMAP_WIDTH / 2
	ld a, $20
.loop
	ld [hli], a
	inc a
	ld [hli], a
	dec a
	dec c
	jr nz, .loop
	hlbgcoord 0, 4
	ld bc, TILEMAP_WIDTH * (TILEMAP_HEIGHT - 4)
	ld a, $10
	call YI_FillMemory
	lb de, $40, $f8
	ld a, YI_FRAMESET_PIKACHU_SURFING
	call YI_SpawnAnimatedObjectAndSavePointer
	ld a, $1
	call YI_PrepareNextScenePalette
	call YI_SetTimerFor88Frames
	jmp YI_NextScene

YI_Scene7:
	call YI_CheckFrameTimerDecrement
	jr c, .expired
	ld hl, hSCX
	inc [hl]
	inc [hl]
	ld hl, wYISurfWaveFrame
	inc [hl]
	call YI_UpdateSurfWaves
; On a GBC, pokeyellow's surfing scene takes two frames per step (its main
; loop overruns a frame); keep its pace, which the music is timed to.
	jmp DelayFrame

.expired
	call YI_MaskCurrentAnimatedObjectStruct
	jmp YI_NextScene

YI_UpdateSurfWaves:
; Gen 1 rotates a 256-byte sine wave buffer by one line each frame and copies
; its lines 16-127 to the LY overrides (rSCY); the rest stay 0.
	ldh a, [rWBK]
	push af
	ld a, BANK(wLYOverrides)
	ldh [rWBK], a
	ld hl, wLYOverrides
	ld bc, 16
	xor a
	call YI_FillMemory
	ld a, [wYISurfWaveFrame]
	add 16
	ld e, a
	ld c, 128 - 16
.loop
	ld a, e
	and $1f
	push hl
	ld hl, .SineWave
	add l
	ld l, a
	adc h
	sub l
	ld h, a
	ld a, [hl]
	pop hl
	ld [hli], a
	inc e
	dec c
	jr nz, .loop
	ld bc, SCREEN_HEIGHT_PX - 128
	xor a
	call YI_FillMemory
	pop af
	ldh [rWBK], a
	ret

.SineWave:
; a sine wave with amplitude 4
	db  0,  0,  1,  2,  2,  3,  3,  3
	db  4,  3,  3,  3,  2,  2,  1,  0
	db  0,  0, -1, -2, -2, -3, -3, -3
	db -4, -3, -3, -3, -2, -2, -1,  0

YI_StopLYOverrides:
	xor a
	ldh [hLCDCPointer], a
	ld hl, rIE
	res B_IE_STAT, [hl]
	ret

YI_Scene8:
	call YI_BlankPalsDelay2AndDisableLCD
	ld c, $5
	call YI_UpdateMusicCTimes
	call YI_StopLYOverrides
	call YI_DrawLetterbox
	lb de, $58, $58
	ld a, YI_FRAMESET_PIKACHU_NEAR
	call YI_SpawnAnimatedObjectAndSavePointer
	xor a
	call YI_PrepareNextScenePalette
	call YI_SetTimerFor128Frames
	jmp YI_NextScene

YI_Scene9:
	call YI_CheckFrameTimerDecrement
	ret nc
	call YI_MaskCurrentAnimatedObjectStruct
	jmp YI_NextScene

YI_Scene10:
	call YI_BlankPalsDelay2AndDisableLCD
	ld c, $5
	call YI_UpdateMusicCTimes
	call YI_StopLYOverrides
	ld hl, vBGMap0
	ld bc, TILEMAP_AREA
	xor a
	call YI_FillMemory
	ld hl, vBGMap0
	ld bc, TILEMAP_WIDTH * 8
	ld a, $2
	call YI_FillMemory
	hlbgcoord 0, 8
	ld de, YI_CloudsTilemap
	lb bc, 6, 20
	call .FillBGMapBox
	hlbgcoord 12, 4
	ld de, YI_CloudPairTilemap
	lb bc, 3, 4
	call .FillBGMapBox
	hlbgcoord 3, 7
	ld de, YI_SmallCloudTilemap
	lb bc, 2, 2
	call .FillBGMapBox
	lb de, $98, $58
	ld a, YI_FRAMESET_PIKACHU_FLYING
	call YI_SpawnAnimatedObjectAndSavePointer
	ld a, $1
	call YI_PrepareNextScenePalette
	call YI_SetTimerFor128Frames
	jmp YI_NextScene

.FillBGMapBox:
.fill_row
	push bc
	push hl
.fill_col
	ld a, [de]
	inc de
	ld [hli], a
	dec c
	jr nz, .fill_col
	pop hl
	ld bc, TILEMAP_WIDTH
	add hl, bc
	pop bc
	dec b
	jr nz, .fill_row
	ret

YI_Scene11:
	call YI_CheckFrameTimerDecrement
	jr c, .expired
	ld a, [wYISceneTimer]
	and $7
	ret nz
	ld a, [wYISceneTimer]
	and $8
	add a
	add a
	add a
	ld hl, YI_CloudGFX
	add l
	ld l, a
	adc h
	sub l
	ld h, a
; Copy 4 tiles to vTiles2 tile $60 while the LCD is on, a byte at a time
; outside of mode 3 (Gen 1 does it in V-blank).
	ld de, vTiles2 tile $60
	ld c, 4 tiles
.copy
	ldh a, [rSTAT]
	and STAT_BUSY
	jr nz, .copy
	ld a, [hli]
	ld [de], a
	inc de
	dec c
	jr nz, .copy
	ret

.expired
	call YI_MaskCurrentAnimatedObjectStruct
	jmp YI_NextScene

YI_Scene12:
	call YI_BlankPalsDelay2AndDisableLCD
	ld c, $5
	call YI_UpdateMusicCTimes
	call YI_StopLYOverrides
	call YI_DrawLetterbox

	hlbgcoord 5, 6 ; top-left coordinate
	ld de, TILEMAP_WIDTH
	ld a, $4 ; initial tile ID
	ld b, 8 ; graphic height
.row
	ld c, 12 ; graphic width
	push hl
.col
	ld [hli], a
	inc a
	dec c
	jr nz, .col
	pop hl
	add hl, de
	add $4 ; skip vtiles at the end of each row
	dec b
	jr nz, .row

	hlbgcoord 4, 6
	ld [hl], $3
	hlbgcoord 4, 7
	ld [hl], $74
	hlbgcoord 5, 13
	ld [hl], $0
	lb de, $60, $58
	ld a, YI_FRAMESET_PIKACHU_EYES
	call YI_SpawnAnimatedObjectAndSavePointer
	xor a
	call YI_PrepareNextScenePalette
	call YI_SetTimerFor128Frames
	jmp YI_NextScene

YI_Scene13:
	call YI_CheckFrameTimerDecrement
	ret nc
	lb de, $68, $58
	ld a, YI_FRAMESET_CHEEK_SPARKS
	call YI_SpawnAnimatedObject
	jmp YI_NextScene

YI_Scene14:
	ld de, .ThunderboltPalSequence
	call YI_LoadDMGPalAndIncrementCounter
	jr c, .expired
	ld hl, wYIBGP
	cp [hl]
	push af
	ld [wYIBGP], a
	ld [wYIOBP0], a
	and $f0
	ld [wYIOBP1], a
	call YI_UpdatePals
	pop af
	ret z
; On a GBC, each palette change overruns pokeyellow's frame (it waits for
; H-blank to write every color); keep its pace, which the music is timed to.
	jmp DelayFrame

.expired
	call YI_MaskAllAnimatedObjectStructs
	call YI_BlankOAMBuffer
	ld hl, wTilemap
	ld bc, SCREEN_WIDTH * 4
	ld a, $1
	call YI_FillMemory
	ld bc, SCREEN_WIDTH * 10
	xor a
	call YI_FillMemory
	ld bc, SCREEN_WIDTH * 4
	ld a, $1
	call YI_FillMemory
	call YI_CopyTilemapToVRAM
	ld a, $e4
	ld [wYIOBP0], a
	ld [wYIBGP], a
	call YI_UpdatePals
	lb de, $58, $58
	ld a, YI_FRAMESET_PIKACHU_THUNDER
	call YI_SpawnAnimatedObjectAndSavePointer
	call YI_NextScene
	ld a, $28
	ld [wYISceneTimer], a
	ret

.ThunderboltPalSequence:
	db $e4, $c0, $c0, $e4
	db $e4, $c0, $c0, $e4
	db $e4, $c0, $c0, $e4
	db $e4, $c0, $c0, $e4
	db $e4, $c0, $c0, $e4
	db $e4, $c0, $c0, $e4
	db $e4, $c0, $c0, $e4
	db $e4, $c0, $c0, $e4
	db $e4, $c0, $c0, $e4
	db $e4, $c0, $c0, $e4
	db $e4, $c0, $c0, $e4
	db $e4, $c0, $c0, $e4
	db $e4, $c0, $c0, $ff

YI_Scene15:
	call YI_CheckFrameTimerDecrement
	jr c, .expired
	ld a, [wYISceneTimer]
	and $3
	ret nz
	ld a, [wYIOBP0]
	xor $ff
	ld [wYIOBP0], a
	ld a, [wYIBGP]
	xor $3
	ld [wYIBGP], a
	call YI_UpdatePals
	jmp DelayFrame ; as in YI_Scene14

.expired
	call YI_StopLYOverrides
	ld a, $e4
	ld [wYIBGP], a
	ld [wYIOBP0], a
	call YI_UpdatePals
	call YI_NextScene
	; fallthrough

YI_Scene16:
	ld de, .FadeToWhitePalSequence
	call YI_LoadDMGPalAndIncrementCounter
	jr c, .expired
	ld hl, wYIBGP
	cp [hl]
	push af
	ld [wYIOBP0], a
	ld [wYIBGP], a
	call YI_UpdatePals
	pop af
	ret z
	jmp DelayFrame ; as in YI_Scene14

.expired
	jmp YI_NextScene

.FadeToWhitePalSequence:
	db $e4, $90, $90, $40
	db $40, $00, $00, $ff

YI_Scene17:
	ld c, 64
	call DelayFrames
	ld hl, wYIScene
	set 7, [hl]
	ret

YI_SpawnAnimatedObjectAndSavePointer:
	call YI_SpawnAnimatedObject
	ld a, c
	ld [wYIObjectPointer], a
	ld a, b
	ld [wYIObjectPointer + 1], a
	ret

YI_MaskCurrentAnimatedObjectStruct:
	ld a, [wYIObjectPointer]
	ld c, a
	ld a, [wYIObjectPointer + 1]
	ld b, a
	jmp YI_MaskAnimatedObjectStruct

YI_SetTimerFor128Frames:
	ld a, 128
	ld [wYISceneTimer], a
	ret

YI_SetTimerFor88Frames:
	ld a, 88
	ld [wYISceneTimer], a
	ret

YI_CheckFrameTimerDecrement:
	ld hl, wYISceneTimer
	ld a, [hl]
	and a
	jr z, .expired
	dec [hl]
	and a
	ret

.expired
	scf
	ret

YI_LoadDMGPalAndIncrementCounter:
	ld hl, wYISceneTimer
	ld a, [hl]
	inc [hl]
	ld l, a
	ld h, $0
	add hl, de
	ld a, [hl]
	cp $ff
	jr z, .expired
	and a
	ret

.expired
	scf
	ret

YI_BlankPalettes:
	xor a
	ld d, a
	ld e, a
	jmp YI_SetDMGPals

YI_BlankPalsDelay2AndDisableLCD:
	call YI_BlankPalettes
	call DelayFrame
	call DelayFrame
	jmp DisableLCD

YI_PrepareNextScenePalette:
; a = 0: Generic (Pikachu on white), 1: Pikachu's Beach (blue sky and sea)
	ld hl, YI_GenericPals
	and a
	jr z, .got_pals
	ld hl, YI_PikachusBeachPals
.got_pals
	call YI_SetBasePals
	xor a
	ldh [hSCX], a
	ldh [hSCY], a
	ld a, $90
	ldh [hWY], a
	ld a, $e4
	lb de, $e4, $e0
	call YI_SetDMGPals ; the LCD is still off: applies them at once
	ld a, LCDC_DEFAULT
	ldh [rLCDC], a
	ret

YI_InitGFXAndMusic:
	xor a
	ldh [hSCX], a
	ldh [hSCY], a
	ld a, $90
	ldh [hWY], a
	ld a, 7
	ldh [hWX], a
	call YI_StopLYOverrides
	call YI_BlankPalettes
	call ClearSprites
	call DelayFrame
	call DisableLCD
	call YI_ClearBGMapAttrs
	call YI_DrawLetterbox
	ld hl, YI_Graphics2
	ld de, vTiles0
	ld bc, YI_Graphics2End - YI_Graphics2 - 1 tiles
	rst CopyBytes
	ld hl, YI_Graphics1
	ld de, vTiles2
	ld bc, YI_Graphics1End - YI_Graphics1
	rst CopyBytes
	call YI_ClearObjectAnimationBuffers
	ld hl, YI_GenericPals
	call YI_SetBasePals
	ld a, LCDC_DEFAULT
	ldh [rLCDC], a
	xor a
	ld hl, wYIScene
	ld [hli], a
	ld [hli], a
	ld [hli], a
	ld [hl], a
	ld e, MUSIC_YELLOW_INTRO
	jmp PlayMusic

YI_ClearObjectAnimationBuffers:
	ld hl, wYIAnimatedObjectsData
	ld bc, wYIAnimatedObjectsDataEnd - wYIAnimatedObjectsData
	xor a
	jmp YI_FillMemory

YI_BlankOAMBuffer:
	ld hl, wShadowOAM
	ld bc, wShadowOAMEnd - wShadowOAM
	xor a
	jmp YI_FillMemory

YI_GetJumptableEntry:
	ld e, a
	ld d, $0
	add hl, de
	add hl, de
	ld a, [hli]
	ld h, [hl]
	ld l, a
	ret

; Gen 1's animated objects (engine/gfx/animated_objects.asm)

YI_RunObjectAnimations:
	ld hl, wYIAnimatedObjectStructs
	ld e, YI_NUM_OBJECTS
.loop
	ld a, [hl]
	and a
	jr z, .next
	ld c, l
	ld b, h
	push hl
	push de
	call .ExecuteCallback
	call YI_UpdateCurrentAnimatedObjectFrame
	pop de
	pop hl
	ret c
.next
	ld bc, YI_OBJ_LENGTH
	add hl, bc
	dec e
	jr nz, .loop
	ld a, [wYIOAMBufferOffset]
	ld l, a
	ld h, HIGH(wShadowOAM)
.deinit_unused_oam_loop
	ld a, l
	cp LOW(wShadowOAMEnd)
	ret nc
	xor a
	ld [hli], a
	jr .deinit_unused_oam_loop

.ExecuteCallback:
	ld hl, YI_OBJ_CALLBACK
	add hl, bc
	ld a, [hl]
	ld hl, YI_ObjectCallbacks
	call YI_GetJumptableEntry
	jp hl

YI_SpawnAnimatedObject:
; a = YI_FRAMESET_* (spawn state), e = x, d = y; return the struct in bc
	push de
	push af
	ld hl, wYIAnimatedObjectStructs
	ld e, YI_NUM_OBJECTS
.loop
	ld a, [hl]
	and a
	jr z, .init
	ld bc, YI_OBJ_LENGTH
	add hl, bc
	dec e
	jr nz, .loop
	pop af
	pop de
	scf
	ret

.init
	pop af
	ld c, l
	ld b, h
	ld hl, wYINumLoadedAnimatedObjects
	inc [hl]
	ld e, a
	ld d, $0
	ld hl, YI_SpawnStateData
	add hl, de
	add hl, de
	add hl, de
	ld e, l
	ld d, h
	ld hl, YI_OBJ_INDEX
	add hl, bc
	ld a, [wYINumLoadedAnimatedObjects]
	ld [hli], a
	ld a, [de]
	ld [hli], a ; YI_OBJ_FRAMESET
	inc de
	ld a, [de]
	ld [hli], a ; YI_OBJ_CALLBACK
	xor a
	ld [hli], a ; YI_OBJ_TILE
	pop de
	ld a, e
	ld [hli], a ; YI_OBJ_X
	ld a, d
	ld [hli], a ; YI_OBJ_Y
	xor a
	ld [hli], a ; YI_OBJ_X_OFFSET
	ld [hli], a ; YI_OBJ_Y_OFFSET
	ld [hli], a ; YI_OBJ_DURATION
	ld [hli], a ; YI_OBJ_DURATION_OFFSET
	dec a
	ld [hli], a ; YI_OBJ_FRAME_INDEX
	xor a
	ld [hli], a
	ld [hli], a
	ld [hli], a
	ld [hli], a
	ld [hl], a
	ret

YI_MaskAnimatedObjectStruct:
	ld hl, YI_OBJ_INDEX
	add hl, bc
	ld [hl], $0
	ret

YI_MaskAllAnimatedObjectStructs:
	ld hl, wYIAnimatedObjectStructs
	ld e, YI_NUM_OBJECTS
	ld bc, YI_OBJ_LENGTH
.loop
	ld [hl], $0
	add hl, bc
	dec e
	jr nz, .loop
	ret

YI_UpdateCurrentAnimatedObjectFrame:
	xor a
	ld [wYICurOAMAttributes], a
	ld hl, YI_OBJ_TILE
	add hl, bc
	ld a, [hli]
	ld [wYICurVTileOffset], a
	ld a, [hli]
	ld [wYICurXCoord], a
	ld a, [hli]
	ld [wYICurYCoord], a
	ld a, [hli]
	ld [wYICurXOffset], a
	ld a, [hl]
	ld [wYICurYOffset], a
	call .UpdateDurationTimerAndFrameState
	cp $fd
	jmp z, .finish
	cp $fc
	jmp z, .delete_animation
	ld e, a
	ld d, $0
	ld hl, YI_OAMData
	add hl, de
	add hl, de
	add hl, de
	ld a, [wYICurVTileOffset]
	add [hl]
	ld [wYICurVTileOffset], a
	inc hl
	ld a, [hli]
	ld h, [hl]
	ld l, a
	push bc
	ld a, [wYIOAMBufferOffset]
	ld e, a
	ld d, HIGH(wShadowOAM)
	ld a, [hli]
	ld c, a
.loop
	ld a, [wYICurYCoord]
	ld b, a
	ld a, [wYICurYOffset]
	add b
	ld b, a
	ld a, [hl]
	push hl
	ld hl, wYICurOAMAttributes
	bit B_OAM_YFLIP, [hl]
	jr z, .no_yflip
	add $8
	cpl
	inc a
.no_yflip
	pop hl
	add b
	ld [de], a
	inc hl
	inc de
	ld a, [wYICurXCoord]
	ld b, a
	ld a, [wYICurXOffset]
	add b
	ld b, a
	ld a, [hl]
	push hl
	ld hl, wYICurOAMAttributes
	bit B_OAM_XFLIP, [hl]
	jr z, .no_xflip
	add $8
	cpl
	inc a
.no_xflip
	pop hl
	add b
	ld [de], a
	inc hl
	inc de
	ld a, [wYICurVTileOffset]
	add [hl]
	ld [de], a
	inc hl
	inc de
; attributes (pokeyellow's GBC build keeps the CGB palette bits)
	ld a, [wYICurOAMAttributes]
	ld b, a
	ld a, [hl]
	xor b
	and OAM_XFLIP | OAM_YFLIP | OAM_PRIO
	ld b, a
	ld a, [hl]
	and OAM_PAL1 | OAM_PALETTE
	or b
	bit B_OAM_PAL1, a
	jr z, .got_attributes
	or YI_OAM_HIGH_PALS
.got_attributes
	ld b, a
	ld a, [wYIScene]
	cp $7
	ld a, b
	jr z, .skip_load
	ld [de], a
.skip_load
	inc hl
	inc de
	ld a, e
	ld [wYIOAMBufferOffset], a
	cp LOW(wShadowOAMEnd)
	jr nc, .oam_is_full
	dec c
	jr nz, .loop
	pop bc
	jr .finish

.delete_animation
	call YI_MaskAnimatedObjectStruct
.finish
	and a
	ret

.oam_is_full
	pop bc
	scf
	ret

.UpdateDurationTimerAndFrameState:
.timer_loop
	ld hl, YI_OBJ_DURATION
	add hl, bc
	ld a, [hl]
	and a
	jr z, .next_frame
	dec [hl]
	call .GetFrameScriptPointer
	ld a, [hli]
	push af
	jr .got_frame

.next_frame
	ld hl, YI_OBJ_FRAME_INDEX
	add hl, bc
	inc [hl]
	call .GetFrameScriptPointer
	ld a, [hli]
	cp $fe
	jr z, .restart_anim
	cp $ff
	jr z, .hold_last_frame_state
	push af
	ld a, [hl]
	push hl
	and $3f
	ld hl, YI_OBJ_DURATION_OFFSET
	add hl, bc
	add [hl]
	ld hl, YI_OBJ_DURATION
	add hl, bc
	ld [hl], a
	pop hl
.got_frame
	ld a, [hl]
	and $c0
	srl a
	ld [wYICurOAMAttributes], a
	pop af
	ret

.hold_last_frame_state
	xor a
	ld hl, YI_OBJ_DURATION
	add hl, bc
	ld [hl], a
	ld hl, YI_OBJ_FRAME_INDEX
	add hl, bc
	dec [hl]
	dec [hl]
	jr .timer_loop

.restart_anim
	xor a
	ld hl, YI_OBJ_DURATION
	add hl, bc
	ld [hl], a
	dec a
	ld hl, YI_OBJ_FRAME_INDEX
	add hl, bc
	ld [hl], a
	jr .timer_loop

.GetFrameScriptPointer:
	ld hl, YI_OBJ_FRAMESET
	add hl, bc
	ld e, [hl]
	ld d, $0
	ld hl, YI_FramesData
	add hl, de
	add hl, de
	ld e, [hl]
	inc hl
	ld d, [hl]
	ld hl, YI_OBJ_FRAME_INDEX
	add hl, bc
	ld l, [hl]
	ld h, $0
	add hl, hl
	add hl, de
	ret

YI_SpawnStateData:
	table_width 3
	db $00, $00, $00
	db $01, $01, $00
	db $02, $01, $00
	db $03, $01, $00
	db $04, $02, $00
	db $05, $03, $00
	db $06, $04, $00
	db $07, $01, $00
	db $08, $05, $00
	db $09, $01, $00
	db $0a, $01, $00
	assert_table_length NUM_YI_FRAMESETS

YI_ObjectCallbacks:
	dw YI_ObjectFn_DoNothing
	dw YI_ObjectFn_DoNothing
	dw YI_ObjectFn_MoveLeft
	dw YI_ObjectFn_MoveRightAndDown
	dw YI_ObjectFn_MoveUpThenBob
	dw YI_ObjectFn_ChangeXCoord

YI_ObjectFn_DoNothing:
	ret

YI_ObjectFn_MoveLeft:
	ld hl, YI_OBJ_X
	add hl, bc
	ld a, [hl]
	cp $58
	ret z
	sub $4
	ld [hl], a
	ret

YI_ObjectFn_MoveRightAndDown:
	ld hl, YI_OBJ_X
	add hl, bc
	ld a, [hl]
	cp $58
	jr z, .moved_right
	add $4
	ld [hl], a
.moved_right
	ld hl, YI_OBJ_Y
	add hl, bc
	cp $58
	ret z
	add $1
	ld [hl], a
	ret

YI_ObjectFn_MoveUpThenBob:
	ld hl, YI_OBJ_FIELD_B
	add hl, bc
	ld a, [hl]
	and a
	jr nz, .BobUpAndDown
; move up before bobbing
	ld hl, YI_OBJ_Y
	add hl, bc
	ld a, [hl]
	cp $58
	jr z, .moved_up
	sub $2
	ld [hl], a
	ret

.moved_up
	ld hl, YI_OBJ_FIELD_B
	add hl, bc
	inc [hl]
.BobUpAndDown:
	ld hl, YI_OBJ_FIELD_C
	add hl, bc
	ld a, [hl]
	inc [hl]
	ld d, $8
	call YI_Sine
	ld hl, YI_OBJ_Y_OFFSET
	add hl, bc
	ld [hl], a
	ret

YI_ObjectFn_ChangeXCoord:
	ld hl, YI_OBJ_FIELD_B
	add hl, bc
	ld a, [hl]
	ld hl, YI_OBJ_X
	add hl, bc
	add [hl]
	ld [hl], a
	ret

YI_Sine:
; return d * sin(a) in a (pokeyellow's Intro_Sine)
	and $3f ; wrap the 64-step full sine cycle
	cp $20 ; the second half-cycle is negative
	jr nc, .negative
	call .GetSine
	ld a, h
	ret

.negative
	and $1f ; index the 32-entry half-wave table
	call .GetSine
	ld a, h
	cpl
	inc a
	ret

.GetSine:
	ld e, a
	ld a, d
	ld d, $0
	ld hl, .SineWave
	add hl, de
	add hl, de
	ld e, [hl]
	inc hl
	ld d, [hl]
	ld hl, $0
.loop
	srl a
	jr nc, .noAdd
	add hl, de
.noAdd
	sla e
	rl d
	and a
	jr nz, .loop
	ret

.SineWave:
for x, 32
	dw sin(x * 0.5 / 32)
endr

INCLUDE "data/yellow_intro/frames.asm"
INCLUDE "data/yellow_intro/oam.asm"

YI_CloudsTilemap:     INCBIN "gfx/intro/clouds.tilemap"
YI_CloudPairTilemap:  INCBIN "gfx/intro/cloud_pair.tilemap"
YI_SmallCloudTilemap: INCBIN "gfx/intro/small_cloud.tilemap"

YI_CloudGFX:   INCBIN "gfx/intro/clouds.2bpp"
YI_Graphics1:  INCBIN "gfx/intro/yellow_intro_1.2bpp"
YI_Graphics1End:
YI_Graphics2:  INCBIN "gfx/intro/yellow_intro_2.2bpp"
YI_Graphics2End:
