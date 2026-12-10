Route22_MapScriptHeader:
	def_scene_scripts
	scene_script DoNothingScript, SCENE_ROUTE22_NOOP
	scene_script DoNothingScript, SCENE_ROUTE22_RIVAL1
	scene_script DoNothingScript, SCENE_ROUTE22_RIVAL2

	def_callbacks

INCLUDE "data/maps/yellow_warps/Route22.asm"

	def_coord_events
	coord_event 29,  4, SCENE_ROUTE22_RIVAL1, Route22RivalAboveScript
	coord_event 29,  5, SCENE_ROUTE22_RIVAL1, Route22RivalLeftScript
	coord_event 29,  4, SCENE_ROUTE22_RIVAL2, Route22Rival2AboveScript
	coord_event 29,  5, SCENE_ROUTE22_RIVAL2, Route22Rival2LeftScript

	def_bg_events
	bg_event  7, 11, BGEVENT_JUMPTEXT, Route22PokemonLeagueSignText

	def_object_events
	object_event 25, 5, SPRITE_BLUE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, Route22Rival1Script, EVENT_HIDE_ROUTE_22_RIVAL_1
	object_event 25, 5, SPRITE_BLUE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, Route22Rival2Text, EVENT_HIDE_ROUTE_22_RIVAL_2

	object_const_def
	const ROUTE22_RIVAL1
	const ROUTE22_RIVAL2

; The rival walks right from (25,5) to meet the player at (29,4) or (29,5).
Route22RivalAboveScript:
	scall Route22RivalNoticesScript
	applymovement ROUTE22_RIVAL1, Route22RivalApproachBelowMovement
	turnobject ROUTE22_RIVAL1, UP
	turnobject PLAYER, DOWN
	scall Route22Rival1BattleScript
	applymovement ROUTE22_RIVAL1, Route22RivalExitFromBelowMovement
	sjumpfwd Route22Rival1ExitScript

Route22RivalLeftScript:
	scall Route22RivalNoticesScript
	applymovement ROUTE22_RIVAL1, Route22RivalApproachLeftMovement
	turnobject ROUTE22_RIVAL1, RIGHT
	turnobject PLAYER, LEFT
	scall Route22Rival1BattleScript
	applymovement ROUTE22_RIVAL1, Route22RivalExitFromLeftMovement
	; fallthrough

Route22Rival1ExitScript:
	disappear ROUTE22_RIVAL1
	clearevent EVENT_1ST_ROUTE22_RIVAL_BATTLE
	clearevent EVENT_ROUTE22_RIVAL_WANTS_BATTLE
	setscene SCENE_ROUTE22_NOOP
	playmapmusic
	end

Route22RivalNoticesScript:
	showemote EMOTE_SHOCK, ROUTE22_RIVAL1, 15
	playmusic MUSIC_RIVAL_ENCOUNTER
	end

Route22Rival1BattleScript:
	showtext Route22RivalBeforeBattleText1
	winlosstext Route22Rival1DefeatedText, Route22Rival1VictoryText
	loadtrainer RIVAL0, 2
	startbattle
	dontrestartmapmusic
	reloadmapafterbattle
	setevent EVENT_BEAT_ROUTE22_RIVAL_1ST_BATTLE
	playmusic MUSIC_RIVAL_AFTER
	showtext Route22RivalAfterBattleText1
	end

Route22Rival1Script:
	checkevent EVENT_BEAT_ROUTE22_RIVAL_1ST_BATTLE
	iftrue_jumptextfaceplayer Route22RivalAfterBattleText1
	jumptextfaceplayer Route22RivalBeforeBattleText1

; The second battle, after Giovanni: the same approach, then he walks back left.
Route22Rival2AboveScript:
	scall Route22Rival2NoticesScript
	applymovement ROUTE22_RIVAL2, Route22RivalApproachBelowMovement
	turnobject ROUTE22_RIVAL2, UP
	turnobject PLAYER, DOWN
	scall Route22Rival2BattleScript
	applymovement ROUTE22_RIVAL2, Route22Rival2ExitFromBelowMovement
	sjumpfwd Route22Rival2ExitScript

Route22Rival2LeftScript:
	scall Route22Rival2NoticesScript
	applymovement ROUTE22_RIVAL2, Route22RivalApproachLeftMovement
	turnobject ROUTE22_RIVAL2, RIGHT
	turnobject PLAYER, LEFT
	scall Route22Rival2BattleScript
	applymovement ROUTE22_RIVAL2, Route22Rival2ExitFromLeftMovement
	; fallthrough

Route22Rival2ExitScript:
	disappear ROUTE22_RIVAL2
	clearevent EVENT_2ND_ROUTE22_RIVAL_BATTLE
	clearevent EVENT_ROUTE22_RIVAL_WANTS_BATTLE
	setscene SCENE_ROUTE22_NOOP
	playmapmusic
	end

Route22Rival2NoticesScript:
	showemote EMOTE_SHOCK, ROUTE22_RIVAL2, 15
	playmusic MUSIC_RIVAL_ENCOUNTER
	end

Route22Rival2BattleScript:
	showtext Route22Rival2Text
	winlosstext Route22Rival2DefeatedText, Route22Rival2VictoryText
	load_rival RIVAL1, 8
	startbattle
	dontrestartmapmusic
	reloadmapafterbattle
	setevent EVENT_BEAT_ROUTE22_RIVAL_2ND_BATTLE
	playmusic MUSIC_RIVAL_AFTER
	showtext Route22Rival2AfterBattleText
	end

Route22Rival2ExitFromBelowMovement:
	step_left
Route22Rival2ExitFromLeftMovement:
	step_left
	step_left
	step_left
	step_end

Route22RivalApproachBelowMovement:
	step_right
Route22RivalApproachLeftMovement:
	step_right
	step_right
	step_right
	step_end

Route22RivalExitFromLeftMovement:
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

Route22RivalExitFromBelowMovement:
	step_right
	step_right
	step_down
	step_down
	step_down
	step_down
	step_down
	step_end


Route22RivalBeforeBattleText1:
	text "<RIVAL>: Hey!"
	line "<PLAYER>!"
	para "You're going to"
	line "POKéMON LEAGUE?"
	para "Forget it! You"
	line "probably don't"
	cont "have any BADGEs!"
	para "The guard won't"
	line "let you through!"
	para "By the way, did"
	line "your POKéMON"
	cont "get any stronger?"
	done

Route22RivalAfterBattleText1:
	text "I heard POKéMON"
	line "LEAGUE has many"
	cont "tough trainers!"
	para "I have to figure"
	line "out how to get"
	cont "past them!"
	para "You should quit"
	line "dawdling and get"
	cont "a move on!"
	done

Route22Rival1DefeatedText:
	text "Awww!"
	line "You just lucked"
	cont "out!"
	done

Route22Rival1VictoryText:
	text "<RIVAL>: What?"
	line "Why do I have 2"
	cont "POKéMON?"
	para "You should catch"
	cont "some more too!"
	done

Route22Rival2Text:
	text "<RIVAL>: What?"
	line "<PLAYER>! What a"
	cont "surprise to see"
	cont "you here!"

	para "So you're going to"
	line "POKéMON LEAGUE?"

	para "You collected all"
	line "the BADGEs too?"
	cont "That's cool!"

	para "Then I'll whip"
	line "you, <PLAYER>, as"
	cont "a warmup for"
	cont "POKéMON LEAGUE!"

	para "Come on!"
	done

Route22Rival2DefeatedText:
	text "What!?"

	para "I was just"
	line "careless!"
	done

Route22Rival2AfterBattleText:
	text "That loosened me"
	line "up! I'm ready for"
	cont "POKéMON LEAGUE!"

	para "<PLAYER>, you need"
	line "more practice!"

	para "But hey, you know"
	line "that! I'm out of"
	cont "here. Smell ya!"
	done

Route22PokemonLeagueSignText:
	text "POKéMON LEAGUE"
	line "Front Gate"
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
