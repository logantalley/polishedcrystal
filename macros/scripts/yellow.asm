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

; Yellow's static Pokémon: battle text (with its cry if \5 is CRY), then a wild battle;
; gone unless the player lost.
MACRO static_mon
;\1 species, \2 level, \3 beaten event, \4 battle text[, \5 CRY]
	opentext
	writetext \4
	IF _NARG > 4
		ASSERT !STRCMP("\5", "CRY")
		cry \1
		pause 15
	ENDC
	waitbutton
	closetext
	loadwildmon \1, \2
	startbattle
	readvar VAR_BATTLERESULT
	ifequalfwd LOSE, .lost\@
	disappear LAST_TALKED
	setevent \3
.lost\@
	reloadmapafterbattle
	end
ENDM

; Yellow's gift Pokémon ball: shown and asked about (unless \3 is 0), given,
; then gone; \4+ are set once given.
MACRO gift_mon
;\1 species, \2 level, \3 yes/no question or 0[, \4+ events]
	IF STRCMP("\3", "0")
		setmonval \1
		special SpecialSeenMon
		reanchormap
		pokepic \1
		cry \1
		waitbutton
		closepokepic
		opentext
		writetext \3
		yesorno
		iffalse_endtext
	ELSE
		opentext
	ENDC
	givepoke \1, \2
	iffalse_jumpopenedtext .full\@
	REPT _NARG - 3
		setevent \4
		SHIFT
	ENDR
	closetext
	disappear LAST_TALKED
	end
.full\@
	text_far _YellowBoxFullText
	text_end
ENDM

; Yellow's sleeping Snorlax: blocks the way until the Poké Flute wakes it for a
; wild battle; then gone (with \5 unless caught) unless the player lost.
MACRO snorlax
;\1 level, \2 beaten event, \3 asleep text, \4 woke up text, \5 calmed down text
	checkkeyitem POKE_FLUTE
	iffalse_jumptext \3
	opentext
	writetext .flute\@
	playsound SFX_POKEFLUTE
	waitsfx
	writetext \4
	waitbutton
	closetext
	loadwildmon SNORLAX, \1
	startbattle
	readvar VAR_BATTLERESULT
	ifequalfwd LOSE, .lost\@
	disappear LAST_TALKED
	setevent \2
.lost\@
	reloadmapafterbattle
	readmem wBattleResult
	ifless 1 << BATTLERESULT_CAUGHT_POKEMON_F, .calmed\@
	end
.calmed\@
	jumptext \5
.flute\@
	text_far _YellowPlayedFluteText
	text_end
ENDM

; Yellow's item gift NPC: offer (a yes/no question if \7), the item, then \6
; (unless 0); \5 once given, i.e. \1 is set (or, if \1 is 0, \3 is owned).
MACRO gift_item
;\1 got event or 0, \2 kind (item, keyitem or tmhm), \3 item, \4 offer text,
;\5 after text, \6 explanation or 0[, \7 refused text]
	faceplayer
	IF STRCMP("\1", "0")
		checkevent \1
	ELSE
		checkkeyitem \3
	ENDC
	iftrue_jumptext \5
	opentext
	writetext \4
	IF _NARG > 6
		yesorno
		iffalse_jumpopenedtext \7
	ELSE
		promptbutton
	ENDC
	IF STRCMP("\2", "item")
		verbosegive\2 \3
	ELSE
		verbosegiveitem \3, iffalse_endtext
	ENDC
	IF STRCMP("\1", "0")
		setevent \1
	ENDC
	IF STRCMP("\6", "0")
		writetext \6
		waitendtext
	ELSE
		endtext
	ENDC
ENDM

; MAPCALLBACK_OBJECTS: re-hide Jessie & James (\1, \2) after a lost battle.
MACRO hide_jessie_james
	disappear \1
	disappear \2
	endcallback
ENDM

; Yellow's Jessie & James, from coord events until beaten (then scene \<11>):
; they appear, walk to the player, face them, battle, then leave.
MACRO jessie_james
;\1 Jessie, \2 James, \3 beaten event, \4 GRUNTM party, \5 walk direction (or 0: \6, \7 are
;movements), \6 Jessie steps, \7 James steps, \8 Jessie facing, \9 James facing,
;\<10> texts prefix (\<10>Text1-4: hail, taunt, beaten, leave), \<11> done scene[, \<12> player facing]
	playmusic MUSIC_JESSIE_JAMES_ENCOUNTER
	appear \1
	appear \2
	showtext \<10>Text1
	IF _NARG > 11
		turnobject PLAYER, \<12>
	ELSE
		turnobject PLAYER, UP
	ENDC
	showemote EMOTE_SHOCK, PLAYER, 15
	IF STRCMP("\5", "0")
		applymovement \1, .jessie\@
	ELSE
		applymovement \1, \6
	ENDC
	turnobject \1, \8
	IF STRCMP("\5", "0")
		applymovement \2, .james\@
	ELSE
		applymovement \2, \7
	ENDC
	turnobject \2, \9
	showtext \<10>Text2
	winlosstext \<10>Text3, 0
	loadtrainer GRUNTM, \4
	startbattle
	reloadmapafterbattle
	turnobject \1, \8 ; the reload resets facings
	turnobject \2, \9
	playmusic MUSIC_JESSIE_JAMES_ENCOUNTER
	showtext \<10>Text4
	special Special_FadeBlackQuickly
	special Special_ReloadSpritesNoPalettes
	disappear \1
	disappear \2
	pause 15
	special Special_FadeInQuickly
	playmapmusic
	setevent \3
	setscene \<11>
	end
	IF STRCMP("\5", "0")
.jessie\@
		REPT \6
			big_step_\5
		ENDR
		step_end
.james\@
		REPT \7
			big_step_\5
		ENDR
		step_end
	ENDC
ENDM

; Silph Co's Card Key doors (\1 unlocked event, \2 x, \3 y, \4 block), paired by the importer:
; card_key_lock in a MAPCALLBACK_TILES shuts a locked door; card_key_door (BGEVENT_IFNOTSET) opens it.
MACRO card_key_lock
	checkevent \1
	iftruefwd .open\@
	changeblock \2, \3, \4
.open\@
ENDM

MACRO card_key_door
	dw \1
	checkkeyitem CARD_KEY
	iftruefwd .open\@
	farjumptext _YellowCardKeyFailText
.open\@
	opentext
	farwritetext _YellowCardKeyText
	waitbutton
	closetext
	changeblock \2, \3, \4
	refreshmap
	playsound SFX_ENTER_DOOR
	setevent \1
	end
ENDM

; \1 (setevent or clearevent) on each consecutive flag from \2 to \3.
MACRO event_range
	FOR _EV, \2, \3 + 1
		\1 _EV
	ENDR
	PURGE _EV
ENDM

; loadtrainer \1, Yellow's party for his Eevee's evolution (wRivalStarter): \2 for Jolteon,
; \2 + 1 Flareon, \2 + 2 Vaporeon. A lab win makes Flareon, then Jolteon after Route 22's
; first win; a lab loss makes Vaporeon.
MACRO load_rival
	checkevent EVENT_LOST_TO_RIVAL_IN_OAKS_LAB
	iftruefwd .vaporeon\@
	checkevent EVENT_BEAT_ROUTE22_RIVAL_1ST_BATTLE
	iftruefwd .jolteon\@
	loadtrainer \1, \2 + 1
	sjumpfwd .done\@
.vaporeon\@
	loadtrainer \1, \2 + 2
	sjumpfwd .done\@
.jolteon\@
	loadtrainer \1, \2
.done\@
ENDM

; Cinnabar Gym: gate \1 (event) at block (\2, \3) shows block \4 until unlocked.
MACRO cinnabar_gate
	changeblock \2 * 2, \3 * 2, \4
	checkevent \1
	iffalsefwd .locked\@
	changeblock \2 * 2, \3 * 2, $0e
.locked\@
ENDM

; Quiz \1 (intro \2, answer \3 YES/NO) opens gate \1; a wrong answer sends
; trainer \4 along \5 to battle at \7, the player turning \6 (and Pikachu
; dodging him). Needs the map's .Gates, .Quiz\1Text, .QuizCorrectText and
; .QuizIncorrectText.
MACRO cinnabar_quiz
	opentext
	writetext \2
	promptbutton
	writetext .Quiz\1Text
	yesorno
	if !STRCMP("\3", "YES")
		iffalsefwd .wrong\@
	else
		iftruefwd .wrong\@
	endc
	playsound SFX_ITEM
	writetext .QuizCorrectText
	waitsfx
	waitbutton
	checkevent EVENT_CINNABAR_GYM_GATE\1_UNLOCKED
	iftruefwd .done\@
	setevent EVENT_CINNABAR_GYM_GATE\1_UNLOCKED
	playsound SFX_ENTER_DOOR
	waitsfx
	closetext
	scall .Gates
	refreshmap
	end
.done\@
	closetext
	end
.wrong\@
	playsound SFX_WRONG
	writetext .QuizIncorrectText
	waitbutton
	closetext
	checkevent EVENT_BEAT_CINNABAR_GYM_TRAINER_\1
	iffalsefwd .send\@
	end
.send\@
	pikadodge \6
	applymovement \4, \5
	turnobject PLAYER, \6
	sjump \7
ENDM

; Talk to a Cinnabar trainer (beaten event \1, gate \2 or 0, text prefix \3):
; before its gate opens he only chats; falls into cinnabar_nerd_battle.
MACRO cinnabar_nerd
	faceplayer
	checkevent \1
	iftrue_jumptext \3AfterText
	if \2
		checkevent \2
		iffalse_jumptext \3GateText
	endc
ENDM

; Battle \1 \2 (beaten event \3, text prefix \5); winning opens gate \4 (0: none).
; Like cinnabar_quiz, it needs the map's .Gates.
MACRO cinnabar_nerd_battle
	opentext
	writetext \5SeenText
	waitbutton
	closetext
	winlosstext \5BeatenText, 0
	loadtrainer \1, \2
	startbattle
	reloadmapafterbattle
	setevent \3
	if \4
		checkevent \4
		iftruefwd .done\@
		setevent \4
		pause 30
		playsound SFX_ENTER_DOOR
		waitsfx
		scall .Gates
		refreshmap
.done\@
	endc
	end
ENDM

; Pokémon Mansion's secret switch: toggles EVENT_MANSION_SWITCH_ON and redraws the map's .SwitchBlocks.
MACRO mansion_switch
	opentext
	farwritetext _YellowMansionSwitchText
	yesorno
	iffalsefwd .no\@
	farwritetext _YellowMansionSwitchPressedText
	waitbutton
	playsound SFX_ENTER_DOOR
	waitsfx
	closetext
	checkevent EVENT_MANSION_SWITCH_ON
	iftruefwd .off\@
	setevent EVENT_MANSION_SWITCH_ON
	sjumpfwd .redraw\@
.off\@
	clearevent EVENT_MANSION_SWITCH_ON
.redraw\@
	scall .SwitchBlocks
	refreshmap
	end
.no\@
	farwritetext _YellowMansionSwitchNotPressedText
	waitendtext
ENDM

; Elite Four battle, after the caller's faceplayer: \1 \2 (beaten event \3,
; text prefix \4); winning opens the exit, changing block (\5, \6) to \7.
MACRO elite4_battle
	checkevent \3
	iftrue_jumptext \4AfterText
	showtext \4SeenText
	winlosstext \4BeatenText, 0
	loadtrainer \1, \2
	startbattle
	reloadmapafterbattle
	setevent \3
	if _NARG > 4
		changeblock \5, \6, \7
		refreshmap
	endc
	jumptext \4AfterText
ENDM

; The player walks \2 steps \1 (on entering an Elite Four room), then the scene becomes \3.
MACRO elite4_walk_in
	sdefer .walk\@
	end
.walk\@
	applymovement PLAYER, .steps\@
	setscene \3
	end
.steps\@
	rept \2
		step_\1
	endr
	step_end
ENDM

; Elevator floor menu: \1 floor, \2 warp, \3 map for each floor.
MACRO yellow_elevator
	opentext
	elevator .floors\@
	closetext
	iffalse DoNothingScript
	pause 5
	playsound SFX_ELEVATOR
	earthquake 60
	waitsfx
	end
.floors\@
	db _NARG / 3
	rept _NARG / 3
		elevfloor \1, \2, \3
		shift 3
	endr
	db -1
ENDM

; Prize vendor: opens with the coin case check, then loops on prize_menu.
MACRO prize_vendor
	opentext
	checkkeyitem COIN_CASE
	iffalse_jumpopenedtext PrizeRequireCoinCaseText
	writetext PrizeExchangeText
.loop
ENDM

; Menu of three prizes (\1 name, \2 coins each); choices go to .p1-.p3.
MACRO prize_menu
	writetext PrizeWhichText
	special Special_DisplayCoinCaseBalance
	loadmenu .menu\@
	verticalmenu
	closewindow
	ifequalfwd 1, .p1
	ifequalfwd 2, .p2
	ifequalfwd 3, .p3
	jumpopenedtext PrizeOhFineThenText
.menu\@
	db MENU_BACKUP_TILES
	menu_coords 0, 2, 17, 11
	dw .data\@
	db 1 ; default option
.data\@
	db $80 ; flags
	db 4 ; items
	db STRFMT("%-10s %4d@", \1, \2)
	db STRFMT("%-10s %4d@", \3, \4)
	db STRFMT("%-10s %4d@", \5, \6)
	db "Cancel@"
ENDM

; Prize confirmation: \1 name getter args; falls through on yes.
MACRO prize_confirm
	ifequalfwd HAVE_LESS, .need_more\@
	\1 \2, STRING_BUFFER_3
	writetext PrizeSoYouWantText
	yesorno
	iffalse_jumpopenedtext PrizeOhFineThenText
	sjumpfwd .yes\@
.need_more\@
	jumpopenedtext PrizeNeedMoreCoinsText
.yes\@
ENDM

; Pokémon prize: \1 species at level \2 for \3 coins.
MACRO prize_mon
	checkcoins \3
	prize_confirm getmonname, \1
	givepoke \1, \2
	iffalse_jumpopenedtext PrizeNoRoomText
	setmonval \1
	special Special_GameCornerPrizeMonCheckDex
	takecoins \3
	waitsfx
	playsound SFX_TRANSACTION
	sjump .loop
ENDM

; TM prize: \1 for \2 coins, once.
MACRO prize_tm
	checktmhm \1
	iftrue_jumpopenedtext PrizeAlreadyHaveText
	checkcoins \2
	prize_confirm gettmhmname, \1
	takecoins \2
	waitsfx
	playsound SFX_TRANSACTION
	givetmhm \1
	sjump .loop
ENDM

; Hidden coins (a BGEVENT_IFNOTSET script): \2 coins once, by flag \1, with a Coin Case.
MACRO hidden_coins
	dw \1
	checkkeyitem COIN_CASE
	iffalse DoNothingScript
	givecoins \2
	setevent \1
	opentext
	writetext .found\@
	playsound SFX_ITEM
	waitsfx
	waitendtext
.found\@
	text "<PLAYER> found"
	line "\2 coins!"
	done
ENDM

; Coins given once (event \1, \2 coins) with a Coin Case: texts \3 offer,
; \4 coin case full, \5 afterwards; needs the map's .OopsForgotCoinCaseText.
MACRO coin_gift
	faceplayer
	opentext
	checkevent \1
	iftrue_jumpopenedtext \5
	writetext \3
	promptbutton
	checkkeyitem COIN_CASE
	iffalse_jumpopenedtext .OopsForgotCoinCaseText
	checkcoins MAX_COINS - \2
	ifequalfwd HAVE_MORE, .full\@
	givecoins \2
	setevent \1
	writetext .received\@
	playsound SFX_ITEM
	waitsfx
	waitendtext
.full\@
	jumpopenedtext \4
.received\@
	text "<PLAYER> received"
	line "\2 coins!"
	done
ENDM

; Saffron gate guard: .GuardScript (talk) and .GuardStopsScript (coord events,
; the player turning \1) take Yellow's first drink, else send the player \2.
MACRO saffron_guard
.GuardStopsScript:
	checkevent EVENT_GAVE_SAFFRON_GUARDS_DRINK
	iftrue DoNothingScript
	turnobject PLAYER, \1
	sjumpfwd .drink\@
.GuardScript:
	faceplayer
	checkevent EVENT_GAVE_SAFFRON_GUARDS_DRINK
	iffalsefwd .drink\@
	farjumptext _SaffronGateGuardThanksText
.drink\@
	takeitem FRESH_WATER
	iftruefwd .give\@
	takeitem SODA_POP
	iftruefwd .give\@
	takeitem LEMONADE
	iftruefwd .give\@
	opentext
	farwritetext _SaffronGateGuardThirstyText
	waitbutton
	closetext
	applyonemovement PLAYER, \2
	end
.give\@
	setevent EVENT_GAVE_SAFFRON_GUARDS_DRINK
	opentext
	farwritetext _SaffronGateGuardParchedText
	playsound SFX_KEY_ITEM
	waitsfx
	promptbutton
	farwritetext _SaffronGateGuardGoOnThroughText
	waitendtext
ENDM

; Celadon roof girl: drink \1 (if in the bag) for TM \3, once by event \2.
; Needs the map's .ImThirstyText, .ImNotThirstyText and .YayText.
MACRO roof_drink
	checkitem \1
	iffalse_jumpopenedtext .ImThirstyText
	checkevent \2
	iftrue_jumpopenedtext .ImNotThirstyText
	takeitem \1
	getitemname \1, STRING_BUFFER_3
	writetext .YayText
	verbosegivetmhm \3
	setevent \2
	endtext
ENDM

; Route 23 guard \1: .Guard\1Script (talk) and .Guard\1Stops (coord events)
; let the player by with badge \3 (named \4), once marked by event \2.
MACRO badge_guard
.Guard\1Script:
	faceplayer
	sjumpfwd .check\@
.Guard\1Stops:
	checkevent \2
	iftrue DoNothingScript
.check\@
	opentext
	writetext .only\@
	checkflag \3
	iftruefwd .pass\@
	writetext .not_yet\@
	playsound SFX_WRONG
	waitsfx
	waitbutton
	closetext
	applyonemovement PLAYER, step_down
	end
.pass\@
	writetext .that_is\@
	playsound SFX_ITEM
	waitsfx
	promptbutton
	setevent \2
	writetext .go_ahead\@
	waitendtext
.only\@
	text "You can pass here"
	line "only if you have"
	cont "the \4!"
	prompt
.not_yet\@
	text "You don't have the"
	line "\4 yet!"

	para "You have to have"
	line "it to get to"
	cont "POKéMON LEAGUE!"
	done
.that_is\@
	text "Oh! That is the"
	line "\4!"
	done
.go_ahead\@
	text "OK then! Please,"
	line "go right ahead!"
	done
ENDM

; Victory Road boulder switch \1 (event): press block \2,\3 to \4, open block \5,\6 to \7.
MACRO switch_blocks
	changeblock \2, \3, \4
	changeblock \5, \6, \7
ENDM

; The map's TILES callback body for switch \1 (switch_blocks args).
MACRO switch_tiles
	checkevent \1
	iffalsefwd .off\@
	switch_blocks \#
.off\@
ENDM

; The stonetable script for switch \1 (switch_blocks args).
MACRO switch_pressed
	setevent \1
	switch_blocks \#
	refreshmap
	callasm RefreshBoulderCollision
	end
ENDM

; A boulder falling down a hole: hide boulder \1, set down-hole event \2, show the floor below's \3.
MACRO boulder_hole
	disappear \1
	setevent \2
	clearevent \3
	pause 30
	playsound SFX_STRENGTH
	earthquake 80
	end
ENDM

; Oak's aide: \3 (given by \2) once by event \5 for \1 kinds caught; \4 names it.
; Needs the map's .AfterText, shown after the gift.
MACRO oaks_aide
	faceplayer
	opentext
	checkevent \5
	iftruefwd .after\@
	setval \1
	getnum STRING_BUFFER_4
	getstring .name\@, STRING_BUFFER_3
	farwritetext _OaksAideHiText
	yesorno
	iffalsefwd .no\@
	setval16 \1
	special CountCaught
	iffalsefwd .uhoh\@
	farwritetext _OaksAideHereYouGoText
	\2 \3
	iffalse_endtext
	setevent \5
.after\@
	writetext .AfterText
	waitendtext
.no\@
	farwritetext _OaksAideComeBackText
	waitendtext
.uhoh\@
	farwritetext _OaksAideUhOhText
	waitendtext
.name\@
	db \4, "@"
ENDM

; A sign showing text \2, then species \1's Pokédex entry (Yellow's DisplayPokedex).
MACRO dex_sign
	opentext
	writetext \2
	waitbutton
	closetext
	setmonval \1
	special SpecialShowDexEntry
	end
ENDM

; An NPC offering species \2 at level \3 once (event \1): ask \4, then thanks \5,
; refused \6, or \7 once given.
MACRO offer_mon
	faceplayer
	checkevent \1
	iftrue_jumptext \7
	opentext
	writetext \4
	yesorno
	iffalse_jumpopenedtext \6
	givepoke \2, \3
	iffalsefwd .full\@
	setevent \1
	jumpopenedtext \5
.full\@
	jumpthisopenedtext
	text_far _YellowBoxFullText
	text_end
ENDM

; Cycling Road guard: .GuardScript (talk) and .GuardStops (coord events) walk a
; player without a Bicycle up to row \1, then one step right.
; Needs .NoBikeText, .BikeText and .WaitText.
MACRO bike_guard
.GuardScript:
	checkkeyitem BICYCLE
	iftrue_jumptextfaceplayer .BikeText
	jumptextfaceplayer .NoBikeText
.GuardStops:
	checkkeyitem BICYCLE
	iftrue DoNothingScript
	showtext .WaitText
.up\@
	readvar VAR_YCOORD
	ifequalfwd \1, .stop\@
	applyonemovement PLAYER, step_up
	sjump .up\@
.stop\@
	showtext .NoBikeText
	applyonemovement PLAYER, step_right
	end
ENDM

; \2 steps \1; \3 (e.g. fast) picks the speed.
MACRO steps
rept \2
	IF _NARG > 2
		\3_step_\1
	ELSE
		step_\1
	ENDC
endr
ENDM

; Seafoam's fast current. hScriptVar = TRUE once boulders \1 and \2 dam it.
MACRO checkdammed
	checkevent \1
	iffalsefwd .open\@
	checkevent \2
.open\@
ENDM

; Arrival scenes: each new map runs .Arrive once, deferred until the player is
; in place. Needs a scene_var (data/maps/scenes.asm).
MACRO arrive_scenes
	def_scene_scripts
	scene_script .ArriveScene, SCENE_\1_ARRIVE
	scene_const SCENE_\1_NOOP

	def_callbacks
	callback MAPCALLBACK_NEWMAP, .ResetArrive
ENDM

; arrive_scenes' scripts, among the map's scripts.
MACRO arrive_scripts
.ResetArrive:
	setscene SCENE_\1_ARRIVE
	endcallback

.ArriveScene:
	setscene SCENE_\1_NOOP
	sdefer .Arrive
	end
ENDM

; Leave by the water exit at the player's (20|21, 17) for \1's.
MACRO seafoam_exit
	readmem wXCoord
	ifequalfwd 21, .x21\@
	warp \1, 20, 17
	end
.x21\@
	warp \1, 21, 17
	end
ENDM

; hScriptVar = the starter Pikachu's happiness (1+; 0 if it isn't in the party, alive).
MACRO getpikahappy
	callasm GetPikachuHappiness
ENDM

; hScriptVar nonzero if the starter Pikachu is in the party, alive.
MACRO checkpikastarter
	getpikahappy
ENDM


; Fan Club rivals: each fan's boast sets \2; one that finds \1 (the other's
; boast) set clears it and outdoes it with \4 instead of \3. After the
; voucher has left the club, \5 instead.
MACRO fan_boast
	faceplayer
	checkevent EVENT_LEFT_FANCLUB_AFTER_BIKE_VOUCHER
	iftrue_jumptext \5
	checkevent \1
	iftruefwd .better\@
	setevent \2
	jumptext \3
.better\@
	clearevent \1
	jumptext \4
ENDM

; TRUE once 150 species are owned (Yellow's complete dex, Mew excepted).
MACRO checkdexdone
	setval16 150
	special CountCaught
ENDM

; Yes/no NPC: question \1, then \2 for yes or \3 for no.
MACRO ask
	faceplayer
	opentext
	writetext \1
	yesorno
	iftrue_jumpopenedtext \2
	jumpopenedtext \3
ENDM

; Pikachu's cutscene moves (no-ops when it isn't out). pikamove must be
; followed by a move back, pikastay, pikarefollow or pikarejoin.
MACRO pikamove
	applymovement FOLLOWER_PIKACHU, \1
ENDM

; A following Pikachu on the player's side \1 gets out of an NPC's way, as in
; Yellow, and follows on: by moves \2, ending next to the player, or else
; around to the next side (RIGHT and DOWN swap, as do UP and LEFT).
MACRO pikadodge
	getpikaside
	ifnotequal \1, .done\@
	if _NARG > 1
		pikamove \2
	else
		pikamove .moves\@
	endc
	pikarefollow
	if _NARG == 1
		sjumpfwd .done\@
.moves\@
		pikadodge_moves \1
	endc
.done\@
ENDM

MACRO pikadodge_moves
	if !STRCMP("\1", "RIGHT")
		step_down
		step_left
		turn_head_right
	elif !STRCMP("\1", "DOWN")
		step_right
		step_up
		turn_head_down
	elif !STRCMP("\1", "UP")
		step_left
		step_down
		turn_head_right ; at Bill, as in Yellow
	elif !STRCMP("\1", "LEFT")
		step_up
		step_right
		turn_head_left
	else
		fail "pikadodge: no side \1"
	endc
	step_end
ENDM

; hScriptVar = TRUE if Pikachu is out and has no status.
MACRO checkpikawell
	callasm CheckPikachuWell
ENDM

; hScriptVar = TRUE if Pikachu is out but stays put (pikastay).
MACRO checkpikastaying
	callasm CheckPikachuStaying
ENDM

; Pikachu follows again from the player's tile or one next to it.
MACRO pikarefollow
	callasm PikachuRefollow
ENDM

; hScriptVar = the player's side Pikachu stands on (DOWN/UP/LEFT/RIGHT) or -1.
MACRO getpikaside
	callasm GetPikachuSide
ENDM

MACRO pikastay
	callasm PikachuStay
ENDM

; Vermilion Dock: the S.S. Anne's 4x2 blocks from block column \1 (columns
; past 12 skipped), dock edge and open water behind it. Pauses only while
; the change is in view (block columns 5-9).
MACRO ship_at
	changeblock (\1) * 2 - 2, 2, $01
	changeblock (\1) * 2 - 2, 4, $0d
	ship_column \1, 0, $04, $08
	ship_column \1, 1, $05, $09
	ship_column \1, 2, $18, $0a
	ship_column \1, 3, $07, $0b
	refreshmap
	IF \1 <= 10
		pause 24
	ENDC
ENDM

MACRO ship_column ; ship at \1, column \2 of it: top block \3, bottom \4
	IF \1 + \2 < 13
		changeblock (\1 + \2) * 2, 2, \3
		changeblock (\1 + \2) * 2, 4, \4
	ENDC
ENDM
