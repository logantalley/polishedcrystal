; Yellow's gym leader: texts \6PreText, \6WinText, \6BadgeText, \6PostText,
; \6TMText (if \7) and \6Won (the win's extra events, ending in `end`).
; Once beaten, \8 (if given) runs instead of \6PostText.
MACRO gym_leader
;\1 class, \2 id, \3 beaten event, \4 badge, \5 TM, \6 label prefix, \7 has TM text[, \8 script]
	faceplayer
	checkevent \3
	IF _NARG > 7
		iftruefwd \8
	ELSE
		iftrue_jumptext \6PostText
	ENDC
	showtext \6PreText
	winlosstext \6WinText, 0
	loadtrainer \1, \2
	startbattle
	reloadmapafterbattle
	setevent \3
	scall \6Won
	opentext
	givebadge \4, KANTO_REGION
	writetext \6BadgeText
	promptbutton
	verbosegivetmhm \5
	IF \7
		writetext \6TMText
		waitendtext
	ELSE
		endtext
	ENDC
ENDM

; Yellow's gym statue: the leader, plus <PLAYER> among the winners once beaten.
MACRO gym_statue
;\1 class, \2 id, \3 beaten event
	gettrainername \1, \2, STRING_BUFFER_4
	checkevent \3
	iftruefwd .beaten\@
	jumpstd gymstatue1
.beaten\@
	jumpstd gymstatue2
ENDM

; Yellow's static Pokémon: battle text, then a wild battle; gone unless the player lost.
MACRO static_mon
;\1 species, \2 level, \3 beaten event, \4 battle text
	showtext \4
	cry \1
	loadwildmon \1, \2
	startbattle
	reloadmapafterbattle
	setevent \3
	disappear LAST_TALKED
	end
ENDM
