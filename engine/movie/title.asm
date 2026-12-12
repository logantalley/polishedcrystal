DEF PIKA_X EQU 4 ; Yellow's spot, below the logo
DEF PIKA_Y EQU 9
DEF PIKA_W EQU 13
DEF PIKA_H EQU 9

_TitleScreen:

	call ClearBGPalettes
	call ClearSprites
	call ClearTileMap

; Turn BG Map update off
	xor a
	assert NO_BG_MAP_TRANSFER == 0
	ldh [hBGMapMode], a

; Reset timing variables
	ld hl, wJumptableIndex
	ld [hli], a ; wJumptableIndex
	ld [hli], a ; wIntroSceneFrameCounter
	ld [hli], a ; wTitleScreenTimer
	ld [hl], a  ; wTitleScreenTimer+1

; Turn LCD off
	call DisableLCD

; VRAM bank 1
	ld a, 1
	ldh [rVBK], a

; Decompress Pikachu gfx
	ld hl, TitlePikachuGFX
	ld de, vTiles2
	call Decompress

; Clear screen palettes
	hlbgcoord 0, 0
	ld bc, SCREEN_WIDTH * TILEMAP_WIDTH
	xor a
	rst ByteFill

; Fill tile palettes:

; BG Map 1:

; line 0 (copyright)
	hlbgcoord 0, 0, vBGMap1
	ld bc, TILEMAP_WIDTH
	ld a, 7 ; palette
	rst ByteFill

; BG Map 0:

; Apply logo gradient:

; lines 2-5 (all a row higher than PC's, making room for Pikachu)
	hlbgcoord 0, 2
	ld bc, 4 * TILEMAP_WIDTH
	ld a, 2
	rst ByteFill
; lines 6-8
	hlbgcoord 0, 6
	ld bc, 3 * TILEMAP_WIDTH
	ld a, 3
	rst ByteFill

; 'POLISHED YELLOW'
	hlbgcoord 5, 8
	ld bc, 11
	ld a, 1
	rst ByteFill

; Pikachu
	hlbgcoord PIKA_X, PIKA_Y
	lb bc, PIKA_H, PIKA_W
	ld a, 4 | BG_BANK1
	call DrawTitleBGBox

; Back to VRAM bank 0
	xor a
	ldh [rVBK], a

; Decompress logo
	ld hl, TitleLogoGFX
	ld de, vTiles1
	call Decompress

; Decompress version
	ld hl, TitleVersionGFX
	ld de, vTiles2
	call Decompress

; Clear screen tiles
	hlbgcoord 0, 0
	ld bc, 64 * TILEMAP_WIDTH
	ld a, ' '
	rst ByteFill

; Draw Pokemon logo
	hlcoord 1, 2
	lb bc, 7, 18
	lb de, $80, 18
	call DrawTitleGraphic

; Draw copyright text
	hlbgcoord 0, 0, vBGMap1
	lb bc, 1, SCREEN_WIDTH
	lb de, $00, 0
	call DrawTitleGraphic

; Draw Pikachu
	hlcoord PIKA_X, PIKA_Y
	ld de, TitlePikachuTilemap
	ld b, PIKA_H
.pika_row
	ld c, PIKA_W
.pika_col
	ld a, [de]
	inc de
	ld [hli], a
	dec c
	jr nz, .pika_col
	ld a, l
	add SCREEN_WIDTH - PIKA_W
	ld l, a
	adc h
	sub l
	ld h, a
	dec b
	jr nz, .pika_row

; Save WRAM bank
	ldh a, [rWBK]
	push af
; WRAM bank 5
	ld a, 5
	ldh [rWBK], a

; Update palette colors
	ld hl, TitleScreenPalettes
	ld de, wBGPals1
	ld bc, 16 palettes
	rst CopyBytes

	ld hl, TitleScreenPalettes
	ld de, wBGPals2
	ld bc, 16 palettes
	rst CopyBytes

; Restore WRAM bank
	pop af
	ldh [rWBK], a

; LY/SCX trickery starts here

	push af
	ld a, BANK(wLYOverrides)
	ldh [rWBK], a

; Make sure the LYOverrides buffer is empty
	ld hl, wLYOverrides
	xor a
	ld bc, wLYOverridesEnd - wLYOverrides
	rst ByteFill

; Let LCD Stat know we're messing around with SCX
	ld hl, rIE
	set B_IE_STAT, [hl]
	ld a, rSCX - rJOYP
	ldh [hLCDCPointer], a

	pop af
	ldh [rWBK], a

; Reset audio
	call ChannelsOff
	call EnableLCD

	ldh a, [rLCDC]
	set B_LCDC_OBJ_SIZE, a
	ldh [rLCDC], a

	ld a, +112
	ldh [hSCX], a
	ld a, 8
	ldh [hSCY], a
	ld a, 7
	ldh [hWX], a
	ld a, -112
	ldh [hWY], a

	ld a, 1
	ldh [hCGBPalUpdate], a

	assert TRANSFER_TILEMAP == 1
	ldh [hBGMapMode], a

; Play starting sound effect
	call SFXChannelsOff
	ld de, SFX_TITLE_SCREEN_ENTRANCE
	jmp PlaySFX

DrawTitleGraphic:
; input:
;   hl: draw location
;   b: height
;   c: width
;   d: tile to start drawing from
;   e: number of tiles to advance for each bgrows
.bgrows
	push de
	push bc
	push hl
.col
	ld a, d
	ld [hli], a
	inc d
	dec c
	jr nz, .col
	pop hl
	ld bc, SCREEN_WIDTH
	add hl, bc
	pop bc
	pop de
	ld a, e
	add d
	ld d, a
	dec b
	jr nz, .bgrows
	ret

DrawTitleBGBox:
; input:
;   hl: draw location
;   b: height
;   c: width
;   a: tile or attribute value
.row
	push bc
	push hl
.col
	ld [hli], a
	dec c
	jr nz, .col
	pop hl
	ld bc, TILEMAP_WIDTH
	add hl, bc
	pop bc
	dec b
	jr nz, .row
	ret

TitlePikachuTilemap:
INCBIN "gfx/title/pikachu.tilemap"

TitlePikachuGFX:
INCBIN "gfx/title/pikachu.2bpp.lzp"

TitleLogoGFX:
INCBIN "gfx/title/logo.2bpp.lzp"

TitleVersionGFX:
INCBIN "gfx/title/version.2bpp.lzp"

TitleScreenPalettes:
INCLUDE "gfx/title/title.pal"
