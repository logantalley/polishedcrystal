; Yellow's Safari Game (500 Safari Balls... 30 balls, 502 steps, ¥500)
; on PC's Safari battle engine (BATTLETYPE_SAFARI, wSafariBallsRemaining).
; Hooks: CountStep (engine/overworld/events.asm) calls YellowSafariStep;
; SafariGameBattleScript (engine/events/safari_game.asm) calls
; YellowSafariAfterBattleScript. The gate (maps/SafariZoneGate.asm) starts
; the game with `special Special_YellowStartSafariGame` and handles leaving.

DEF YELLOW_SAFARI_BALLS EQU 30
DEF YELLOW_SAFARI_STEPS EQU 502

Special_YellowStartSafariGame:
	ld a, YELLOW_SAFARI_BALLS
	ld [wSafariBallsRemaining], a
	ld a, LOW(YELLOW_SAFARI_STEPS)
	ld [wSafariTimeRemaining], a
	ld a, HIGH(YELLOW_SAFARI_STEPS)
	ld [wSafariTimeRemaining + 1], a
	ld hl, wStatusFlags2
	set STATUSFLAGS2_SAFARI_GAME_F, [hl]
	ret

Special_YellowEndSafariGame:
	xor a
	ld [wSafariBallsRemaining], a
	ld [wSafariTimeRemaining], a
	ld [wSafariTimeRemaining + 1], a
	ld hl, wStatusFlags2
	res STATUSFLAGS2_SAFARI_GAME_F, [hl]
	ret

; Count one step of the Safari Game. Returns carry if the game-over script
; was started (CountStep then ends the step like a Repel running out).
YellowSafariStep::
	ld hl, wStatusFlags2
	bit STATUSFLAGS2_SAFARI_GAME_F, [hl]
	jr z, .no
	ld hl, wSafariTimeRemaining
	ld a, [hli]
	ld h, [hl]
	ld l, a
	or h
	jr z, .game_over
	dec hl
	ld a, l
	ld [wSafariTimeRemaining], a
	ld a, h
	ld [wSafariTimeRemaining + 1], a
	or l
	jr z, .game_over
.no
	and a
	ret

.game_over
	ld a, BANK(YellowSafariGameOverScript)
	ld hl, YellowSafariGameOverScript
	call CallScript
	scf
	ret

YellowSafariAfterBattleScript::
	readmem wSafariBallsRemaining
	iffalsefwd YellowSafariGameOverScript
	end

YellowSafariGameOverScript:
	opentext
	playsound SFX_ELEVATOR_END
	waitsfx
	readmem wSafariBallsRemaining
	iffalsefwd .no_balls
	writetext .TimesUpText
.no_balls
	writetext .GameOverText
	waitbutton
	closetext
	special Special_YellowEndSafariGame
	setevent EVENT_SAFARI_GAME_OVER
	setmapscene SAFARI_ZONE_GATE, 1 ; SCENE_SAFARIZONEGATE_LEAVING
	warpfacing DOWN, SAFARI_ZONE_GATE, 4, 0
	end

.TimesUpText:
	text "PA: Ding-dong!"

	para "Time's up!"
	prompt

.GameOverText:
	text "PA: Your Safari"
	line "Game is over!"
	done
