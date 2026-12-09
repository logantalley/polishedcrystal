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
	clearflag ENGINE_BUG_CONTEST_TIMER ; no contest in Kanto, so no party was set aside
.finish
	end

INCLUDE "data/events/bug_contest_winners.asm"
