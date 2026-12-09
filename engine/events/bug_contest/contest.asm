ContestReturnMons:
; Restore the party count from backup.
	ld a, [wBugContestBackupPartyCount]
	ld [wPartyCount], a
	ret

BugCatchingContestBattleScript::
	loadvar VAR_BATTLETYPE, BATTLETYPE_CONTEST
	randomwildmon
	startbattle
	reloadmapafterbattle
	readmem wParkBallsRemaining
	iffalsefwd .OutOfBalls
	end

.OutOfBalls:
	playsound SFX_ELEVATOR_END
	opentext
	farwritetext _BugCatchingContestIsOverText
	waitbutton
	sjumpfwd BugCatchingContestReturnToGateScript

BugCatchingContestOverScript::
	playsound SFX_ELEVATOR_END
	opentext
	farwritetext _BugCatchingContestTimeUpText
	waitbutton

BugCatchingContestReturnToGateScript:
	closetext
	jumpstd bugcontestresultswarp

Script_AbortBugContest:
	checkflag ENGINE_BUG_CONTEST_TIMER
	iffalsefwd .finish
	clearflag ENGINE_BUG_CONTEST_TIMER
	setflag ENGINE_DAILY_BUG_CONTEST
	special ContestReturnMons
.finish
	end

INCLUDE "data/events/bug_contest_winners.asm"
