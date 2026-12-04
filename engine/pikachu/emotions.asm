; Talking to the starter Pikachu: Yellow's emotion choice
; (engine/pikachu/pikachu_emotions.asm, pikachu_pic_animation.asm).

PikachuGetEmotion:
; special: hScriptVar = PIKAEMO_* for the starter Pikachu.
	call FindStarterPikachu
	jr c, .found
	ld a, PIKAEMO_BLINK
	jr .done
.found
	ld [wCurPartyMon], a
	; Yellow's Pewter Pokécenter: talking wakes a sleeping Pikachu up
	ld hl, wPikachuFollowFlags
	bit PIKAFOLLOW_ASLEEP_F, [hl]
	jr z, .awake
	res PIKAFOLLOW_ASLEEP_F, [hl]
	set PIKAFOLLOW_RESET_F, [hl] ; back to the player's side after the talk
	ld a, PIKAEMO_WAKE_UP
	jr .done
.awake
	ld a, [wCurPartyMon]
	ld hl, wPartyMon1Status
	call GetPartyLocation
	ld a, [hl]
	and SLP_MASK
	ld a, PIKAEMO_SLEEP
	jr nz, .done
	ld a, [hl]
	and a
	ld a, PIKAEMO_CRY
	jr nz, .done
	ld a, [wMapGroup]
	cp GROUP_POKEMON_TOWER_1F
	jr nz, .not_tower
	ld a, [wMapNumber]
	cp MAP_POKEMON_TOWER_1F
	jr c, .not_tower
	cp MAP_POKEMON_TOWER_7F + 1
	ld a, PIKAEMO_SCARED
	jr c, .done
.not_tower
	; mood column
	call GetPikachuMood
	ld d, a
	ld hl, .MoodColumns
.mood_loop
	ld a, [hli]
	cp d
	jr nc, .got_mood
	inc hl
	jr .mood_loop
.got_mood
	ld e, [hl]
	; happiness row
	ld a, [wCurPartyMon]
	ld hl, wPartyMon1Happiness
	call GetPartyLocation
	ld d, [hl]
	ld hl, .HappinessRows
	ld bc, 6
.row_loop
	ld a, [hl]
	cp d
	jr nc, .got_row
	add hl, bc
	jr .row_loop
.got_row
	ld d, 0
	add hl, de
	ld a, [hl]
.done
	ld [wPikachuEmotion], a
	; hScriptVar = the emote bubble for it
	ld hl, PikachuPortraits + 4
	ld bc, 5
	rst AddNTimes
	ld a, [hl]
	ldh [hScriptVar], a
	ret

.MoodColumns:
; mood threshold, column
	db  40, 1
	db 127, 2
	db 128, 3
	db 210, 4
	db 255, 5

.HappinessRows:
; happiness threshold, then one emotion per mood column
	db  50, PIKAEMO_ANGRY_BOLT, PIKAEMO_ANGRY_BOLT, PIKAEMO_SIDE_BLINK, PIKAEMO_SIDE,      PIKAEMO_SIDE
	db 100, PIKAEMO_BACK_TURN,  PIKAEMO_BACK_TURN,  PIKAEMO_SAD,        PIKAEMO_BORED,     PIKAEMO_BORED
	db 130, PIKAEMO_EAR_TWITCH, PIKAEMO_EAR_TWITCH, PIKAEMO_BLINK,      PIKAEMO_SMILE,     PIKAEMO_SMILE
	db 160, PIKAEMO_EAR_TWITCH, PIKAEMO_EAR_TWITCH, PIKAEMO_HAPPY,      PIKAEMO_FIST_PUMP, PIKAEMO_FIST_PUMP
	db 200, PIKAEMO_MAD,        PIKAEMO_MAD,        PIKAEMO_JUMP,       PIKAEMO_EXCITED,   PIKAEMO_EXCITED
	db 250, PIKAEMO_MAD,        PIKAEMO_MAD,        PIKAEMO_HEART,      PIKAEMO_JOY,       PIKAEMO_JOY
	db 255, PIKAEMO_MAD,        PIKAEMO_MAD,        PIKAEMO_2_HEARTS,   PIKAEMO_LOVE,      PIKAEMO_LOVE

PikachuShowEmotion:
; special: show emotion wPikachuEmotion (text box already open):
; portrait (Yellow's 2-frame animation), text and cry.
	call PikachuShowPortrait
	call FindStarterPikachu
	jr nc, .no_name
	ld hl, wPartyMonNicknames
	call GetNickname
	jr .got_name
.no_name
	ld hl, .DefaultName
	ld de, wStringBuffer1
	ld bc, 8
	rst CopyBytes
.got_name
	ld a, [wPikachuEmotion]
	cp NUM_PIKAEMOS
	jr c, .ok
	ld a, PIKAEMO_BLINK
.ok
	ld e, a
	ld d, 0
	ld hl, .Texts
	add hl, de
	add hl, de
	ld a, [hli]
	ld h, [hl]
	ld l, a
	call PrintText
	ld c, LOW(PIKACHU)
	ld b, PLAIN_FORM
	jmp PlayMonCry

.DefaultName:
	db "Pikachu@"

.Texts:
	table_width 2
	dw .AngryBoltText
	dw .SideBlinkText
	dw .SideText
	dw .BackTurnText
	dw .SadText
	dw .BoredText
	dw .EarTwitchText
	dw .BlinkText
	dw .SmileText
	dw .HappyText
	dw .FistPumpText
	dw .MadText
	dw .JumpText
	dw .ExcitedText
	dw .HeartText
	dw .JoyText
	dw .TwoHeartsText
	dw .LoveText
	dw .SleepText
	dw .CryText
	dw .ScaredText
	dw .WakeUpText
	assert_table_length NUM_PIKAEMOS

.AngryBoltText:
	text_ram wStringBuffer1
	text " is"
	line "angry! Bzzt!"
	done

.SideBlinkText:
	text_ram wStringBuffer1
	text " looks"
	line "away from you."
	done

.SideText:
	text_ram wStringBuffer1
	text " won't"
	line "look at you."
	done

.BackTurnText:
	text_ram wStringBuffer1
	text " turned"
	line "its back on you."
	done

.SadText:
	text_ram wStringBuffer1
	text " looks"
	line "sad…"
	done

.BoredText:
	text_ram wStringBuffer1
	text " looks"
	line "bored."
	done

.EarTwitchText:
	text_ram wStringBuffer1
	text " is"
	line "twitching its ear."
	done

.BlinkText:
	text_ram wStringBuffer1
	text " is"
	line "blinking at you."
	done

.SmileText:
	text_ram wStringBuffer1
	text " is"
	line "smiling."
	done

.HappyText:
	text_ram wStringBuffer1
	text " looks"
	line "happy!"
	done

.FistPumpText:
	text_ram wStringBuffer1
	text " is"
	line "full of energy!"
	done

.MadText:
	text_ram wStringBuffer1
	text " is"
	line "in a bad mood!"
	done

.JumpText:
	text_ram wStringBuffer1
	text " jumped"
	line "for joy!"
	done

.ExcitedText:
	text_ram wStringBuffer1
	text " is"
	line "excited!"
	done

.HeartText:
	text_ram wStringBuffer1
	text " likes"
	line "you a lot!"
	done

.JoyText:
	text_ram wStringBuffer1
	text " is"
	line "overjoyed!"
	done

.TwoHeartsText:
	text_ram wStringBuffer1
	text " loves"
	line "you!"
	done

.LoveText:
	text_ram wStringBuffer1
	text " is"
	line "so happy with you!"
	done

.SleepText:
	text_ram wStringBuffer1
	text " is"
	line "fast asleep. Zzz…"
	done

.CryText:
	text_ram wStringBuffer1
	text " doesn't"
	line "feel well…"
	done

.ScaredText:
	text_ram wStringBuffer1
	text " is"
	line "trembling…"
	done

.WakeUpText:
	text_ram wStringBuffer1
	text " woke"
	line "up with a start!"
	done

; Portraits

PikachuShowPortrait:
; Only on Gen 1 tilesets: they leave VRAM bank 1 free (docs/yellow/tilesets.md).
	ld a, [wMapTileset]
	cp TILESET_GEN1_OVERWORLD
	ret c
	ld a, 1
	ld [wPikachuPortraitShown], a
	call BackupSprites
	call PikachuClearSpritesUnderPortrait
	ld hl, PikachuPortraitMenuHeader
	call CopyMenuHeader
	call MenuBox
	call UpdateSprites
	ld a, LOW(PIKACHU)
	ld [wCurPartySpecies], a
	ld a, PLAIN_FORM
	ld [wCurForm], a
	ld de, wBGPals1 palette PAL_BG_TEXT + 2
	farcall LoadPokemonPalette
	call UpdateTimePals
	xor a
	assert NO_BG_MAP_TRANSFER == 0
	ldh [hBGMapMode], a
	xor a ; frame 1
	call PikachuLoadPortraitFrame
	ld a, [wMenuBorderTopCoord]
	inc a
	ld b, a
	ld a, [wMenuBorderLeftCoord]
	inc a
	ld c, a
	call Coord2Tile
	push hl
	xor a ; tile 0 of VRAM bank 1 (vTiles5)
	ldh [hGraphicStartTile], a
	ld [wBoxAlignment], a
	lb bc, 5, 5
	farcall PlaceGraphic
	; the portrait tiles are in VRAM bank 1
	pop hl
	ld de, wAttrmap - wTilemap
	add hl, de
	ld c, 5
.attr_row
	ld b, 5
	push hl
.attr_col
	set B_BG_BANK1, [hl]
	inc hl
	dec b
	jr nz, .attr_col
	pop hl
	ld de, SCREEN_WIDTH
	add hl, de
	dec c
	jr nz, .attr_row
	ld b, MAPS_COPY_SET_PALS
	call SafeCopyTilemapAtOnce
	; Yellow's pic animations alternate two frames
	ld b, 4
.anim
	push bc
	ld c, 12
	call DelayFrames
	pop bc
	push bc
	ld a, b
	and 1
	xor 1
	call PikachuLoadPortraitFrame
	pop bc
	dec b
	jr nz, .anim
	ret

PikachuLoadPortraitFrame:
; a = 0 (frame 1) or 1 (frame 2) of wPikachuEmotion's portrait
	add a
	ld e, a
	ld a, [wPikachuEmotion]
	cp NUM_PIKAEMOS
	jr c, .ok
	ld a, PIKAEMO_BLINK
.ok
	ld hl, PikachuPortraits
	ld bc, 5
	rst AddNTimes
	ld d, 0
	add hl, de
	ld a, [hli]
	ld h, [hl]
	ld l, a
	ld de, vTiles5
	lb bc, BANK(PikachuPortraitsGFX), 5 * 5
	ld a, 1
	ldh [rVBK], a
	call DecompressRequest2bpp
	xor a
	ldh [rVBK], a
	ret

PikachuClosePortrait:
; special
	ld hl, wPikachuPortraitShown
	ld a, [hl]
	and a
	ret z
	ld [hl], 0
	ld hl, PikachuPortraitMenuHeader
	call CopyMenuHeader
	call ClearMenuBoxInterior
	call GetMemCGBLayout
	xor a
	assert NO_BG_MAP_TRANSFER == 0
	ldh [hBGMapMode], a
	call LoadMapPart
	call RestoreSprites
	call UpdateSprites
	ld b, MAPS_COPY_SET_PALS
	call SafeCopyTilemapAtOnce
	ret

PikachuPortraitMenuHeader:
	db MENU_BACKUP_TILES
	menu_coords 7, 3, 13, 9
	dw NULL
	db 1 ; default option

PikachuClearSpritesUnderPortrait:
; hide OAM entries inside the portrait box (rows 3-9, columns 7-13)
	ld hl, wShadowOAMSprite00
	ld c, OAM_COUNT
.loop
	ld a, [hl]
	cp 4 * TILE_WIDTH + 1
	jr c, .next
	cp 12 * TILE_WIDTH
	jr nc, .next
	inc hl
	ld a, [hld]
	cp 7 * TILE_WIDTH + 1
	jr c, .next
	cp 15 * TILE_WIDTH
	jr nc, .next
	ld [hl], OAM_YCOORD_HIDDEN
.next
	ld de, OBJ_SIZE
	add hl, de
	dec c
	jr nz, .loop
	ldh a, [hOAMUpdate]
	push af
	ld a, TRUE
	ldh [hOAMUpdate], a
	call DelayFrame
	pop af
	ldh [hOAMUpdate], a
	ret

INCLUDE "engine/pikachu/portraits.asm"
