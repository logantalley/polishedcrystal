_SweetHoney:
	farcall CanUseSweetHoney
	jr nc, .no_battle
	farcall GetMapEncounterRate
	and a
	jr z, .no_battle
	ld hl, wStatusFlags2
	set STATUSFLAGS2_USING_SWEET_HONEY_F, [hl]

	farcall ChooseWildEncounter
	jr nz, .no_battle

	; This might do useless things due to improperly filled level data.
	; This is harmless, because we only run this to deal with Magnet Pull,
	; Static, etc.
	farcall ApplyAbilityEffectsOnEncounterMon

	; Force the mon to be the same level as the lead, not necessarily the one
	; we send out.
	ld a, [wPartyMon1Level]
	ld [wCurPartyLevel], a
	ld a, TRUE
	jr .done
.no_battle
	xor a
	ld [wBattleType], a
.done
	ldh [hScriptVar], a
	ld [wFieldMoveSucceeded], a
	ld hl, wStatusFlags2
	res STATUSFLAGS2_USING_SWEET_HONEY_F, [hl]
	ld hl, SweetHoneyScript
	jmp QueueScript

SweetHoneyScript:
	refreshmap
	special UpdateTimePals
	writetext UseSweetHoneyText
	waitbutton
	; [hScriptVar] was set by _SweetHoney
	iffalse_jumpopenedtext SweetHoneyNothingText
	randomwildmon
	startbattle
	reloadmapafterbattle
	end

UseSweetHoneyText:
	text_farend _UseSweetHoneyText
SweetHoneyNothingText:
	text_farend _SweetHoneyNothingText
