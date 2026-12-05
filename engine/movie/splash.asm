SplashScreen:
; Play the copyright screen and Yellow's Game Freak shooting star.
; Return carry if user cancels animation by pressing a button.

; Reinitialize everything
	ld e, MUSIC_NONE
	call PlayMusic
	call ClearBGPalettes
	call ClearTileMap
	ld a, HIGH(vBGMap0)
	ldh [hBGMapAddress + 1], a
	xor a ; LOW(vBGMap0)
	ldh [hBGMapAddress], a
	ldh [hJoyDown], a
	ldh [hSCX], a
	ldh [hSCY], a
	ld a, $90
	ldh [hWY], a
	ld a, CGB_GAMEFREAK_LOGO
	call GetCGBLayout

; Draw copyright screen, check for BSOD
	farcall Copyright
	farcall BSOD
	call ApplyTilemapInVBlank
	ld c, 15
	call FadePalettes
	ld c, 80
	call DelayFrames
	call SetBlackPals
	ld c, 15
	call FadePalettes
	call ClearTileMap
	call ApplyTilemapInVBlank
	xor a
	assert NO_BG_MAP_TRANSFER == 0
	ldh [hBGMapMode], a
	farjp YellowSplash
