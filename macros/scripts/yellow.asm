; Yellow's gym leader, with texts \7PreText, \7WinText, \7BadgeText, \7TMText,
; \7PostText and \7Won (the win's extra events, ending in `end`).
MACRO gym_leader
;\1 class, \2 id, \3 beaten event, \4 badge, \5 TM, \6 got-TM event, \7 label prefix
	faceplayer
	checkevent \3
	iftruefwd .beaten\@
	showtext \7PreText
	winlosstext \7WinText, 0
	loadtrainer \1, \2
	startbattle
	reloadmapafterbattle
	setevent \3
	scall \7Won
	opentext
	givebadge \4, KANTO_REGION
	writetext \7BadgeText
	promptbutton
	sjumpfwd .tm\@

.beaten\@
	checkevent \6
	iftrue_jumptext \7PostText
	opentext
.tm\@
	verbosegivetmhm \5
	setevent \6
	writetext \7TMText
	waitendtext
ENDM
