; Wave-4 map fix-ups that need a little engine code.

; Safari Zone gate, Yellow's low-cost admission (scripts/SafariZoneGate_2.asm).

; Player has ¥1-499: take it all, start a game with money / 23 + 1 balls (max 29).
Special_YellowSafariPayWhatYouHave:
	ld hl, wMoney + 1
	ld a, [hli]
	ld l, [hl]
	ld h, a
	ld c, 1
.divide
	ld a, l
	sub 23
	ld l, a
	ld a, h
	sbc 0
	ld h, a
	jr c, .done
	inc c
	jr .divide
.done
	ld a, c
	cp 29
	jr c, .ok
	ld a, 29
.ok
	push af
	xor a
	ld hl, wMoney
	ld [hli], a
	ld [hli], a
	ld [hl], a
	farcall Special_YellowStartSafariGame
	pop af
	ld [wSafariBallsRemaining], a
	ret

; Player has no money: hScriptVar = how many times they were turned away
; before (0-3). Yellow keeps that count in the high byte of the step counter;
; so does this (wSafariTimeRemaining + 1 is 0 outside a game). The fourth
; time (3), start a free game with one ball.
Special_YellowSafariNoMoney:
	ld hl, wSafariTimeRemaining + 1
	ld a, [hl]
	cp 3
	jr c, .count
	ld a, 3
.count
	ldh [hScriptVar], a
	inc [hl]
	cp 3
	ret c
	farcall Special_YellowStartSafariGame
	ld a, 1
	ld [wSafariBallsRemaining], a
	ret

; Yellow sets BIT_NO_BATTLES in a few places (scripts/MtMoonB2F.asm,
; scripts/PokemonTower5F.asm). RandomEncounter calls this first: carry = no
; wild battle on this square.
YellowNoWildBattleHere::
	ld hl, YellowNoWildBattleZones
.loop
	ld a, [hli]
	cp -1
	ret z ; no carry
	ld b, a
	ld a, [wMapGroup]
	cp b
	ld a, [hli]
	ld c, a
	jr nz, .next
	ld a, [wMapNumber]
	cp c
	jr nz, .next
	ld a, [wXCoord]
	cp [hl] ; x min
	jr c, .next
	inc hl
	cp [hl] ; x max
	dec hl
	jr z, .in_x
	jr nc, .next
.in_x
	inc hl
	inc hl
	ld a, [wYCoord]
	cp [hl] ; y min
	dec hl
	dec hl
	jr c, .next
	inc hl
	inc hl
	inc hl
	cp [hl] ; y max
	dec hl
	dec hl
	dec hl
	jr z, .in_y
	jr nc, .next
.in_y
	; the zone counts once its event is set
	inc hl
	inc hl
	inc hl
	inc hl
	ld a, [hli]
	ld d, [hl]
	ld e, a
	and d
	inc a
	jr z, .yes ; -1: always
	ld b, CHECK_FLAG
	call EventFlagAction
	ret z ; event not set: no carry
.yes
	scf
	ret

.next
	ld bc, 6
	add hl, bc
	jr .loop

MACRO no_wild_battle_zone
; map, x min, x max, y min, y max, event that turns the zone on (-1: always)
	map_id \1
	db \2, \3, \4, \5
	dw \6
ENDM

YellowNoWildBattleZones:
	; the fossil area, once the Super Nerd is beaten
	no_wild_battle_zone MT_MOON_B2F, 11, 14, 5, 8, EVENT_BEAT_MT_MOON_EXIT_SUPER_NERD
	; the purified zone
	no_wild_battle_zone POKEMON_TOWER_5F, 10, 11, 8, 9, -1
	db -1
