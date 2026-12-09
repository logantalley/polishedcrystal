PrintLetterDelay::
; Wait before printing the next letter.

; wTextboxFlags[!0] and A or B override text speed with a one-frame delay.
; wOptions1[4] and wTextboxFlags[!1] disable the delay.
	ld a, [wTextboxFlags]
	bit 1, a
	ret z
	bit 0, a
	jr z, .forceFastScroll

	ld a, [wOptions1]
	bit NO_TEXT_SCROLL, a
	ret nz

	push af
	xor a
	ld [wTimeSinceText], a
	pop af

	and TEXT_DELAY_MASK
	cp INST_TEXT
	ret z
	ld a, $1
	ldh [hBGMapHalf], a
.forceFastScroll
	push hl
	push de
	push bc
; force fast scroll?
	ld a, [wTextboxFlags]
	bit 0, a
	ld a, FAST_TEXT
	jr z, .updateDelay
; text speed

	; Slow/Mid/Fast: 5/3/1 frames.
	ld a, [wOptions1]
	and TEXT_DELAY_MASK
.updateDelay
	add a
	cpl
	add 6
	ld [wTextDelayFrames], a
.textDelayLoop
	ld a, [wTextDelayFrames]
	and a
	jr z, .done
	call DelayFrame
	call GetJoypad
; Finish execution if A or B is pressed
	ldh a, [hJoyDown]
	and PAD_A | PAD_B
	jr z, .textDelayLoop
.done
	jmp PopBCDEHL

PrintNumFromReg::
	homecall _PrintNumFromReg
	ret

FarPrintText::
	push de
	ld d, a
	ldh a, [hROMBank]
	ld e, a
	ld a, d
	rst Bankswitch
	push de
	call PrintText
	pop de
	ld a, e
	rst Bankswitch
	pop de
	ret
