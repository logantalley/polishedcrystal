rept NUM_MOVES - 1
	ld [hli], a
endr
	ld [hl], a

	ld hl, wTempMonEggCycles
	ld a, 20
	ld [hli], a
	xor a
rept MON_CAUGHTDATA - MON_PKRUS
	ld [hli], a
endr
	ld a, POKE_BALL
	ld [hli], a
	xor a
	ld [hli], a ; caught level
	ld [hli], a ; caught location
	assert EGG_LEVEL == 1
	inc a
	ld [hl], a

	ld hl, wTempMonNickname
	ld de, .EggName
	call CopyName2

	ld hl, wTempMonOT
	ld de, .EggName
	call CopyName2

	ld hl, wTempMonExtra
	xor a
	ld [hli], a
	ld [hli], a
	ld [hl], a
	farcall SetTempPartyMonData
	farcall AddTempMonToParty
	jr c, .box
	ld a, 1
	jr .done

.box
	farcall NewStorageBoxPointer
	jr c, .failed
	ld a, c
	ld [wTempMonSlot], a
	ld a, b
	ld [wTempMonBox], a
	farcall UpdateStorageBoxMonFromTemp
	ld a, 2
	jr .done

.failed
	xor a
.done
	ldh [hScriptVar], a
	ret

.EggName:
	rawchar "Egg@"

INCLUDE "data/events/odd_eggs.asm"
