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
