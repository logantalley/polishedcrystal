Route22_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  8,  5, ROUTE_22_GATE, 1

	def_coord_events
	coord_event 29,  4, SCENE_ROUTE22_DEFAULT, Route22RivalBattleUpperScript
	coord_event 29,  5, SCENE_ROUTE22_DEFAULT, Route22RivalBattleLowerScript

	def_bg_events
	bg_event  7, 11, BGEVENT_JUMPTEXT, Route22PokemonLeagueSignText

	def_object_events
	object_event 25,  5, SPRITE_BLUE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, Route22RivalBeforeBattleText1, EVENT_TOGGLE_ROUTE_22_RIVAL_1
	object_event 25,  5, SPRITE_BLUE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, Route22RivalBeforeBattleText2, EVENT_TOGGLE_ROUTE_22_RIVAL_2

	object_const_def
	const ROUTE22_RIVAL1
	const ROUTE22_RIVAL2

; Player at (29,4): Blue walks 4 right and stands below you.
; Player at (29,5): Blue walks 3 right and stands to your left.
Route22RivalBattleUpperScript:
	checkevent EVENT_ROUTE22_RIVAL_WANTS_BATTLE
	iffalsefwd Route22NoBattleScript
	checkevent EVENT_1ST_ROUTE22_RIVAL_BATTLE
	iftruefwd .first
	checkevent EVENT_2ND_ROUTE22_RIVAL_BATTLE
	iftruefwd Route22SecondRivalUpperScript
	end

.first
	turnobject PLAYER, LEFT
	showemote EMOTE_SHOCK, ROUTE22_RIVAL1, 15
	playmusic MUSIC_LOOK_RIVAL_RBY
	applymovement ROUTE22_RIVAL1, Route22RivalWalks4RightMovement
	turnobject ROUTE22_RIVAL1, UP
	turnobject PLAYER, DOWN
	scall Route22FirstRivalBattleScript
	applymovement ROUTE22_RIVAL1, Route22Rival1ExitUpperMovement
	sjumpfwd Route22FirstRivalExitScript

Route22RivalBattleLowerScript:
	checkevent EVENT_ROUTE22_RIVAL_WANTS_BATTLE
	iffalsefwd Route22NoBattleScript
	checkevent EVENT_1ST_ROUTE22_RIVAL_BATTLE
	iftruefwd Route22FirstRivalLowerScript
	checkevent EVENT_2ND_ROUTE22_RIVAL_BATTLE
	iftruefwd Route22SecondRivalLowerScript
Route22NoBattleScript:
	end

Route22FirstRivalLowerScript:
	turnobject PLAYER, LEFT
	showemote EMOTE_SHOCK, ROUTE22_RIVAL1, 15
	playmusic MUSIC_LOOK_RIVAL_RBY
	applymovement ROUTE22_RIVAL1, Route22RivalWalks3RightMovement
	turnobject ROUTE22_RIVAL1, RIGHT
	turnobject PLAYER, LEFT
	scall Route22FirstRivalBattleScript
	applymovement ROUTE22_RIVAL1, Route22Rival1ExitLowerMovement
Route22FirstRivalExitScript:
	disappear ROUTE22_RIVAL1
	clearevent EVENT_1ST_ROUTE22_RIVAL_BATTLE
	clearevent EVENT_ROUTE22_RIVAL_WANTS_BATTLE
	playmapmusic
	end

Route22FirstRivalBattleScript:
	showtext Route22RivalBeforeBattleText1
	winlosstext Route22Rival1DefeatedText, Route22Rival1VictoryText
	setlasttalked ROUTE22_RIVAL1
	loadtrainer BLUE_RIVAL1, RIVAL1_ROUTE_22
	startbattle
	dontrestartmapmusic
	reloadmapafterbattle
	; won (a loss whites out). Yellow: Flareon becomes Jolteon if you beat him here
	readmem wRivalStarter
	ifnotequal RIVAL_STARTER_FLAREON, .keep_starter
	loadmem wRivalStarter, RIVAL_STARTER_JOLTEON
.keep_starter
	setevent EVENT_BEAT_ROUTE22_RIVAL_1ST_BATTLE
	showtext Route22RivalAfterBattleText1
	playmusic MUSIC_LOOK_RIVAL_ALT_START_RBY
	end

Route22SecondRivalUpperScript:
	turnobject PLAYER, LEFT
	showemote EMOTE_SHOCK, ROUTE22_RIVAL2, 15
	playmusic MUSIC_LOOK_RIVAL_ALT_TEMPO_RBY
	applymovement ROUTE22_RIVAL2, Route22RivalWalks4RightMovement
	turnobject ROUTE22_RIVAL2, UP
	turnobject PLAYER, DOWN
	scall Route22SecondRivalBattleScript
	applymovement ROUTE22_RIVAL2, Route22Rival2ExitUpperMovement
	sjumpfwd Route22SecondRivalExitScript

Route22SecondRivalLowerScript:
	turnobject PLAYER, LEFT
	showemote EMOTE_SHOCK, ROUTE22_RIVAL2, 15
	playmusic MUSIC_LOOK_RIVAL_ALT_TEMPO_RBY
	applymovement ROUTE22_RIVAL2, Route22RivalWalks3RightMovement
	turnobject ROUTE22_RIVAL2, RIGHT
	turnobject PLAYER, LEFT
	scall Route22SecondRivalBattleScript
	applymovement ROUTE22_RIVAL2, Route22Rival2ExitLowerMovement
Route22SecondRivalExitScript:
	disappear ROUTE22_RIVAL2
	clearevent EVENT_2ND_ROUTE22_RIVAL_BATTLE
	clearevent EVENT_ROUTE22_RIVAL_WANTS_BATTLE
	setscene SCENE_ROUTE22_NOOP
	playmapmusic
	end

Route22SecondRivalBattleScript:
	showtext Route22RivalBeforeBattleText2
	winlosstext Route22Rival2DefeatedText, Route22Rival2VictoryText
	setlasttalked ROUTE22_RIVAL2
	special YellowGetRivalStarter
	ifequalfwd RIVAL_STARTER_FLAREON, .flareon
	ifequalfwd RIVAL_STARTER_VAPOREON, .vaporeon
	loadtrainer BLUE_RIVAL2, RIVAL2_ROUTE22_JOLTEON
	sjumpfwd .battle
.flareon
	loadtrainer BLUE_RIVAL2, RIVAL2_ROUTE22_FLAREON
	sjumpfwd .battle
.vaporeon
	loadtrainer BLUE_RIVAL2, RIVAL2_ROUTE22_VAPOREON
.battle
	startbattle
	dontrestartmapmusic
	reloadmapafterbattle
	setevent EVENT_BEAT_ROUTE22_RIVAL_2ND_BATTLE
	showtext Route22RivalAfterBattleText2
	playmusic MUSIC_LOOK_RIVAL_ALT_START_TEMPO_RBY
	end

Route22RivalWalks4RightMovement:
	step_right
Route22RivalWalks3RightMovement:
	step_right
	step_right
	step_right
	step_end

Route22Rival1ExitUpperMovement:
	step_right
	step_right
	step_down
	step_down
	step_down
	step_down
	step_down
	step_end

Route22Rival1ExitLowerMovement:
	step_up
	step_right
	step_right
	step_right
	step_down
	step_down
	step_down
	step_down
	step_down
	step_down
	step_end

Route22Rival2ExitUpperMovement:
	step_left
Route22Rival2ExitLowerMovement:
	step_left
	step_left
	step_left
	step_end

Route22PokemonLeagueSignText:
	text "#mon League"
	line "Front Gate"
	done

Route22Rival1DefeatedText:
	text "Awww!"
	line "You just lucked"
	cont "out!"
	done

Route22Rival1VictoryText:
	text "<RIVAL>: What?"
	line "Why do I have 2"
	cont "#mon?"

	para "You should catch"
	cont "some more too!"
	done

Route22Rival2DefeatedText:
	text "What!?"

	para "I was just"
	line "careless!"
	done

Route22Rival2VictoryText:
	text "<RIVAL>: Hahaha!"
	line "<PLAYER>! That's"
	cont "your best? You're"
	cont "nowhere near as"
	cont "good as me, pal!"

	para "Go train some"
	line "more! You loser!"
	done

Route22RivalBeforeBattleText1:
	text "<RIVAL>: Hey!"
	line "<PLAYER>!"

	para "You're going to"
	line "#mon League?"

	para "Forget it! You"
	line "probably don't"
	cont "have any BADGEs!"

	para "The guard won't"
	line "let you through!"

	para "By the way, did"
	line "your #mon"
	cont "get any stronger?"
	done

Route22RivalAfterBattleText1:
	text "I heard #mon"
	line "League has many"
	cont "tough trainers!"

	para "I have to figure"
	line "out how to get"
	cont "past them!"

	para "You should quit"
	line "dawdling and get"
	cont "a move on!"
	done

Route22RivalBeforeBattleText2:
	text "<RIVAL>: What?"
	line "<PLAYER>! What a"
	cont "surprise to see"
	cont "you here!"

	para "So you're going to"
	line "#mon League?"

	para "You collected all"
	line "the BADGEs too?"
	cont "That's cool!"

	para "Then I'll whip"
	line "you, <PLAYER>, as"
	cont "a warmup for"
	cont "#mon League!"

	para "Come on!"
	done

Route22RivalAfterBattleText2:
	text "That loosened me"
	line "up! I'm ready for"
	cont "#mon League!"

	para "<PLAYER>, you need"
	line "more practice!"

	para "But hey, you know"
	line "that! I'm out of"
	cont "here. Smell ya!"
	done
