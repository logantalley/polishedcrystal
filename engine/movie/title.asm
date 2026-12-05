; Pokémon Yellow's title screen, ported from pokeyellow (engine/movie/title.asm
; DisplayTitleScreen, engine/movie/title_yellow.asm). RunTitleScreen in
; engine/menus/intro_menu.asm runs it afterwards (timer, buttons) and calls
; YellowTitleScreenBlink every frame.

DEF TITLE_VERSION_TILE EQU $c0 ; 20 tiles of fine print, BG $c0-$d3

_TitleScreen:
; The logo bounces in over Pikachu, then the speech bubble pops up, Pikachu
; cries and the title music starts.
	xor a
	assert NO_BG_MAP_TRANSFER == 0
	ldh [hBGMapMode], a
	ld hl, wJumptableIndex
	ld [hli], a ; wJumptableIndex
	ld [hli], a ; wIntroSceneFrameCounter
	ld [hli], a ; wTitleScreenTimer
	ld [hl], a  ; wTitleScreenTimer + 1
	ld [wYITitleBlinkScene], a
	ld [wYITitleBlinkTimer], a
	ldh [hSCX], a
	ldh [hLCDCPointer], a
	ld hl, rIE
	res B_IE_STAT, [hl]
	ld a, $40
	ldh [hSCY], a
	ld a, $90
	ldh [hWY], a
	ld a, 7
	ldh [hWX], a

; white out (GBPalWhiteOut)
	ld hl, YI_TitleScreenPals
	call YI_SetBasePals
	xor a
	ld d, a
	ld e, a
	call YI_SetDMGPals
	call ClearSprites
	call DelayFrame
	call DisableLCD

; graphics (LoadYellowTitleScreenGFX and the copyright tiles)
	ld hl, TitlePokemonLogoGFX
	ld de, vTiles2
	ld bc, TitlePokemonLogoGFXEnd - TitlePokemonLogoGFX
	rst CopyBytes
	ld hl, vTiles2 tile $7f ; ' '
	ld bc, 1 tiles
	xor a
	rst ByteFill
	ld hl, TitlePikachuBGGFX
	ld de, vTiles1
	ld bc, TitlePikachuBGGFXEnd - TitlePikachuBGGFX
	rst CopyBytes
	ld hl, TitleVersionGFX
	ld de, vTiles1 tile (TITLE_VERSION_TILE - $80)
	ld bc, TitleVersionGFXEnd - TitleVersionGFX
	rst CopyBytes
	ld hl, TitleCopyrightGFX
	ld de, vTiles1 tile $60
	ld bc, TitleCopyrightGFXEnd - TitleCopyrightGFX
	rst CopyBytes
	ld hl, TitleGameFreakIncGFX
	ld de, vTiles1 tile $65
	ld bc, TitleGameFreakIncGFXEnd - TitleGameFreakIncGFX
	rst CopyBytes
	ld hl, TitleNineGFX
	ld de, vTiles1 tile $6e
	ld bc, 1 tiles
	rst CopyBytes
	ld hl, TitlePikachuOBGFX
	ld de, vTiles1 tile $70
	ld bc, TitlePikachuOBGFXEnd - TitlePikachuOBGFX
	rst CopyBytes
	ld hl, TitlePokemonLogoCornerGFX
	ld de, vTiles1 tile $7d
	ld bc, TitlePokemonLogoCornerGFXEnd - TitlePokemonLogoCornerGFX
	rst CopyBytes

; the logo screen: logo, version line and copyright, no Pikachu yet
	ld hl, wTilemap
	ld bc, SCREEN_AREA
	ld a, ' '
	rst ByteFill
	ld hl, wAttrmap
	ld bc, SCREEN_AREA
	xor a
	rst ByteFill
	hlcoord 2, 1
	ld de, TitleScreenPokemonLogoTilemap
	lb bc, 7, 16
	call TitleScreen_CopyBox
	hlcoord 0, 0
	ld a, TITLE_VERSION_TILE
	ld c, SCREEN_WIDTH
.version_loop
	ld [hli], a
	inc a
	dec c
	jr nz, .version_loop
	hlcoord 2, 17
	ld de, .CopyrightTiles
.copyright_loop
	ld a, [de]
	inc de
	cp $ff
	jr z, .copyright_done
	ld [hli], a
	jr .copyright_loop
.copyright_done

; vBGMap0 gets the logo screen; the window (vBGMap1) gets Pikachu's half of
; the full screen, the way pokeyellow's TitleScreenCopyTileMapToVRAM spills
; over into it.
	ld hl, vBGMap0
	ld bc, 2 * TILEMAP_AREA
	ld a, ' '
	rst ByteFill
	ld a, 1
	ldh [rVBK], a
	ld hl, vBGMap0
	ld bc, 2 * TILEMAP_AREA
	xor a
	rst ByteFill
	xor a
	ldh [rVBK], a
	hlcoord 0, 0
	ld de, vBGMap0
	ld b, SCREEN_HEIGHT
	call TitleScreen_CopyRowsToVRAM
	call TitleScreen_PlacePikachu
	hlcoord 0, 8
	ld de, vBGMap1
	ld b, SCREEN_HEIGHT - 8
	call TitleScreen_CopyRowsToVRAM
	ld a, 1
	ldh [rVBK], a
	hlcoord 0, 8, wAttrmap
	ld de, vBGMap1
	ld b, SCREEN_HEIGHT - 8
	call TitleScreen_CopyRowsToVRAM
	xor a
	ldh [rVBK], a

	ld a, LCDC_DEFAULT
	ldh [rLCDC], a
	ld a, $40
	ldh [hWY], a
	ld a, %11100100
	lb de, %11100000, 0
	call YI_SetDMGPals

; make the Pokémon logo bounce up and down
	ld hl, .PokemonLogoYScrolls
.bounce_loop
	ld a, [hli]
	and a
	jr z, .finished_bouncing
	ld d, a
	cp -3
	jr nz, .no_sound
	push hl
	push de
	ld de, SFX_INTRO_CRASH
	call PlaySFX
	pop de
	pop hl
.no_sound
	ld a, [hli]
	ld e, a
.scroll_loop
	call DelayFrame
	ldh a, [hSCY]
	add d
	ldh [hSCY], a
	dec e
	jr nz, .scroll_loop
	jr .bounce_loop

.finished_bouncing
; the full screen goes to vBGMap0 (LoadScreenTilesFromBuffer1)
	xor a
	ldh [hBGMapAddress], a
	ld a, HIGH(vBGMap0)
	ldh [hBGMapAddress + 1], a
	call ApplyAttrAndTilemapInVBlank
	xor a
	assert NO_BG_MAP_TRANSFER == 0
	ldh [hBGMapMode], a
	ld c, 36 - 4
	call DelayFrames
	ld de, SFX_INTRO_WHOOSH
	call PlaySFX

	call TitleScreen_PlacePikaSpeechBubble
	call ApplyAttrAndTilemapInVBlank
	xor a
	assert NO_BG_MAP_TRANSFER == 0
	ldh [hBGMapMode], a
	ld a, SCREEN_HEIGHT_PX
	ldh [hWY], a
	call DelayFrame

; Pikachu's cry (pokeyellow plays a PCM clip), then the title music
	ld c, LOW(PIKACHU)
	ld b, PLAIN_FORM
	call PlayMonCry
	ld e, MUSIC_NONE
	call PlayMusic
	call DelayFrame
	ld e, MUSIC_TITLE_RBY
	jmp PlayMusic

.PokemonLogoYScrolls:
; y scroll amount, number of times to scroll
	db -4, 16
	db  3,  4
	db -3,  4
	db  2,  2
	db -2,  2
	db  1,  2
	db -1,  2
	db 0 ; end

.CopyrightTiles:
	db $e0,$e1,$e2,$e3,$e1,$e2,$ee,$e5,$e6,$e7,$e8,$e9,$ea,$eb,$ec,$ed,$ff ; ©1995-1999 GAME FREAK inc.

TitleScreen_CopyRowsToVRAM:
; copy b screen rows from hl to the BG map at de (LCD off)
.row
	ld c, SCREEN_WIDTH
.col
	ld a, [hli]
	ld [de], a
	inc de
	dec c
	jr nz, .col
	ld a, e
	add TILEMAP_WIDTH - SCREEN_WIDTH
	ld e, a
	adc d
	sub e
	ld d, a
	dec b
	jr nz, .row
	ret

TitleScreen_PlacePikachu:
	hlcoord 4, 8
	ld de, TitleScreenPikachuTilemap
	lb bc, 9, 12
	call TitleScreen_CopyBox
	hlcoord 16, 10
	ld [hl], $96
	hlcoord 16, 11
	ld [hl], $9d
	hlcoord 16, 12
	ld [hl], $a7
	hlcoord 16, 13
	ld [hl], $b1
; Pikachu and the copyright: BG palette 2
	hlcoord 0, 8, wAttrmap
	ld bc, SCREEN_WIDTH * (SCREEN_HEIGHT - 8)
	ld a, 2
	rst ByteFill
	ld hl, TitleScreenPikachuEyesOAMData
	ld de, wShadowOAM
	ld bc, TitleScreenPikachuEyesOAMDataEnd - TitleScreenPikachuEyesOAMData
	rst CopyBytes
	ret

TitleScreen_PlacePikaSpeechBubble:
	hlcoord 6, 4
	ld de, TitleScreenPikaBubbleTilemap
	lb bc, 4, 7
	call TitleScreen_CopyBox
	hlcoord 9, 8
	ld [hl], $64
	inc hl
	ld [hl], $65
; the bubble's tail: BG palette 0
	hlcoord 9, 8, wAttrmap
	xor a
	ld [hli], a
	ld [hl], a
	ret

TitleScreenPikachuEyesOAMData:
	db $60, $40, $f1, $22
	db $60, $48, $f0, $22
	db $68, $40, $f3, $22
	db $68, $48, $f2, $22
	db $60, $60, $f0, $02
	db $60, $68, $f1, $02
	db $68, $60, $f2, $02
	db $68, $68, $f3, $02
TitleScreenPikachuEyesOAMDataEnd:

TitleScreen_CopyBox:
; copy a c x b box from de to hl
.row
	push bc
	push hl
.col
	ld a, [de]
	inc de
	ld [hli], a
	dec c
	jr nz, .col
	pop hl
	ld bc, SCREEN_WIDTH
	add hl, bc
	pop bc
	dec b
	jr nz, .row
	ret

YellowTitleScreenBlink:
; Pikachu blinks (DoTitleScreenFunction)
	call .CheckTimer
	ld a, [wYITitleBlinkScene]
	ld e, a
	ld d, 0
	ld hl, .Jumptable
	add hl, de
	add hl, de
	ld a, [hli]
	ld h, [hl]
	ld l, a
	jp hl

.Jumptable:
	dw .Nop
	dw .BlinkHalf
	dw .BlinkWait
	dw .BlinkWait
	dw .BlinkClosed
	dw .BlinkWait
	dw .BlinkWait
	dw .BlinkHalf
	dw .BlinkWait
	dw .BlinkWait
	dw .BlinkOpen
	dw .GoBackToStart

.GoBackToStart:
	xor a
	ld [wYITitleBlinkScene], a
.Nop
	ret

.BlinkOpen:
	ld e, 0
	jr .LoadBlinkFrame

.BlinkHalf:
	ld e, 4
	jr .LoadBlinkFrame

.BlinkClosed:
	ld e, 8
.LoadBlinkFrame:
	ld hl, wShadowOAMSprite00TileID
	ld c, 8
.loop
	ld a, [hl]
	and $f3
	or e
	ld [hli], a
	inc hl
	inc hl
	inc hl
	dec c
	jr nz, .loop
.BlinkWait:
	ld hl, wYITitleBlinkScene
	inc [hl]
	ret

.CheckTimer:
	ld hl, wYITitleBlinkTimer
	ld a, [hl]
	inc [hl]
	and a
	jr z, .restart
	cp $80
	jr z, .restart
	cp $90
	ret nz
.restart
	ld a, $1
	ld [wYITitleBlinkScene], a
	ret

YellowTitleScreenStartGame:
; Pikachu cries when the game starts (pokeyellow plays a PCM clip)
	ld c, LOW(PIKACHU)
	ld b, PLAIN_FORM
	jmp PlayMonCry

TitleScreenPokemonLogoTilemap: ; 16x7
	INCBIN "gfx/title/pokemon_logo.tilemap"

TitleScreenPikaBubbleTilemap: ; 7x4
	INCBIN "gfx/title/pika_bubble.tilemap"

TitleScreenPikachuTilemap: ; 12x9
	INCBIN "gfx/title/pikachu.tilemap"

TitlePokemonLogoGFX:       INCBIN "gfx/title/pokemon_logo.2bpp"
TitlePokemonLogoGFXEnd:
TitlePokemonLogoCornerGFX: INCBIN "gfx/title/pokemon_logo_corner.2bpp"
TitlePokemonLogoCornerGFXEnd:
TitlePikachuBGGFX:         INCBIN "gfx/title/pikachu_bg.2bpp"
TitlePikachuBGGFXEnd:
TitlePikachuOBGFX:         INCBIN "gfx/title/pikachu_ob.2bpp"
TitlePikachuOBGFXEnd:
TitleCopyrightGFX:         INCBIN "gfx/title/copyright.2bpp"
TitleCopyrightGFXEnd:
TitleGameFreakIncGFX:      INCBIN "gfx/title/gamefreak_inc.2bpp"
TitleGameFreakIncGFXEnd:
TitleNineGFX:              INCBIN "gfx/title/nine.2bpp"
TitleVersionGFX:           INCBIN "gfx/title/version.2bpp"
TitleVersionGFXEnd:
