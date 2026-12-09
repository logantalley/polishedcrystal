OaksLab_MapScriptHeader:
	def_scene_scripts
	scene_script DoNothingScript, SCENE_OAKSLAB_NOOP
	scene_script OaksLabOakEntersScene, SCENE_OAKSLAB_OAK_ENTERS
	scene_script DoNothingScript, SCENE_OAKSLAB_CANT_LEAVE
	scene_script DoNothingScript, SCENE_OAKSLAB_RIVAL_BATTLE

	def_callbacks

INCLUDE "data/maps/yellow_warps/OaksLab.asm"

	def_coord_events
for x, 4, 6 ; the exit gap in row 6
	coord_event x, 6, SCENE_OAKSLAB_CANT_LEAVE, OaksLabDontGoAwayScript
	coord_event x, 6, SCENE_OAKSLAB_RIVAL_BATTLE, OaksLabRivalBattleScript
endr

	def_bg_events

	def_object_events
	object_event 4, 3, SPRITE_BLUE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, OaksLabRivalScript, EVENT_HIDE_OAKS_LAB_RIVAL
	object_event 7, 3, SPRITE_BALL_CUT_TREE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, OaksLabEeveeBallScript, EVENT_HIDE_STARTER_BALL_1
	object_event 5, 2, SPRITE_OAK, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, OaksLabOakScript, EVENT_HIDE_OAKS_LAB_OAK_1
	object_event 2, 1, SPRITE_BOOK_PAPER_POKEDEX, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptext, OaksLabPokedexText, EVENT_HIDE_POKEDEX_1
	object_event 3, 1, SPRITE_BOOK_PAPER_POKEDEX, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptext, OaksLabPokedexText, EVENT_HIDE_POKEDEX_2
	object_event 5, 10, SPRITE_OAK, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, OaksLabOak2Text, EVENT_HIDE_OAKS_LAB_OAK_2
	object_event 1, 9, SPRITE_LASS, SPRITEMOVEDATA_WALK_UP_DOWN, 2, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, OaksLabGirlText, -1
	object_event 2, 10, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, OaksLabScientistText, -1
	object_event 8, 10, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, OaksLabScientistText, -1

	object_const_def
	const OAKSLAB_RIVAL
	const OAKSLAB_EEVEE_POKE_BALL
	const OAKSLAB_OAK1
	const OAKSLAB_POKEDEX1
	const OAKSLAB_POKEDEX2
	const OAKSLAB_OAK2

OaksLabOakEntersScene:
	sdefer .Script
	end

.Script:
	appear OAKSLAB_OAK2
	applymovement OAKSLAB_OAK2, OaksLabOakEntersMovement
	disappear OAKSLAB_OAK2
	appear OAKSLAB_OAK1
	turnobject OAKSLAB_RIVAL, DOWN
	applymovement PLAYER, OaksLabPlayerEntersMovement
	setevent EVENT_FOLLOWED_OAK_INTO_LAB
	setevent EVENT_FOLLOWED_OAK_INTO_LAB_2
	setevent EVENT_OAK_ASKED_TO_CHOOSE_MON
	turnobject OAKSLAB_RIVAL, UP
	playmapmusic
	showtext OaksLabRivalFedUpWithWaitingText
	showtext OaksLabOakChooseMonText
	showtext OaksLabRivalWhatAboutMeText
	showtext OaksLabOakBePatientText
	setscene SCENE_OAKSLAB_CANT_LEAVE
	end

OaksLabDontGoAwayScript:
	turnobject OAKSLAB_OAK1, DOWN
	turnobject OAKSLAB_RIVAL, DOWN
	showtext OaksLabOakDontGoAwayYetText
	applyonemovement PLAYER, step_up
	end

; The ball sits on a table: the player can only face it from (7, 4).
OaksLabEeveeBallScript:
	checkevent EVENT_OAK_ASKED_TO_CHOOSE_MON
	iffalse_jumptext OaksLabThatsAPokeBallText
	showemote EMOTE_SHOCK, OAKSLAB_RIVAL, 15
	applymovement PLAYER, OaksLabPlayerSteppedAsideMovement
	applymovement OAKSLAB_RIVAL, OaksLabRivalTakesBallMovement
	disappear OAKSLAB_EEVEE_POKE_BALL
	turnobject OAKSLAB_RIVAL, UP
	opentext
	writetext OaksLabRivalTakesText1
	promptbutton
	writetext OaksLabRivalTakesText2
	promptbutton
	writetext OaksLabRivalTakesText3
	promptbutton
	writetext OaksLabRivalTakesText4
	promptbutton
	writetext OaksLabRivalTakesText5
	waitbutton
	closetext
	applymovement PLAYER, OaksLabPlayerWalksToOakMovement
	opentext
	writetext OaksLabOakGivesText
	promptbutton
	writetext OaksLabReceivedPikachuText
	playsound SFX_CAUGHT_MON
	waitsfx
	promptbutton
	closetext
	givepoke PIKACHU, 5
	setevent EVENT_GOT_STARTER
	setscene SCENE_OAKSLAB_RIVAL_BATTLE
	end

OaksLabRivalBattleScript:
	turnobject PLAYER, UP
	turnobject OAKSLAB_RIVAL, DOWN
	playmusic MUSIC_RIVAL_ENCOUNTER
	showtext OaksLabRivalIllTakeYouOnText
	readvar VAR_XCOORD
	ifequalfwd 4, .left
	applymovement OAKSLAB_RIVAL, OaksLabRivalToRightGapMovement
	sjumpfwd .battle
.left
	applymovement OAKSLAB_RIVAL, OaksLabRivalToLeftGapMovement
.battle
	winlosstext OaksLabRivalWrongPokemonText, OaksLabRivalAmIGreatText
	setlasttalked OAKSLAB_RIVAL
	loadtrainer RIVAL0, 1
	loadvar VAR_BATTLETYPE, BATTLETYPE_CANLOSE
	startbattle
	dontrestartmapmusic
	reloadmap
	special HealParty
	setevent EVENT_BATTLED_RIVAL_IN_OAKS_LAB
	playmusic MUSIC_RIVAL_AFTER
	showtext OaksLabRivalSmellYouLaterText
	readvar VAR_XCOORD
	ifequalfwd 4, .right
	applyonemovement OAKSLAB_RIVAL, step_left
	sjumpfwd .exit
.right
	applyonemovement OAKSLAB_RIVAL, step_right
.exit
	applymovement OAKSLAB_RIVAL, OaksLabRivalExitMovement
	disappear OAKSLAB_RIVAL
	special RestartMapMusic
	turnobject PLAYER, UP
	showtext OaksLabPikachuDislikesPokeBallsText1 ; M5: Pikachu pops out to follow
	showtext OaksLabPikachuDislikesPokeBallsText2
	setscene SCENE_OAKSLAB_NOOP
	end

OaksLabRivalScript:
	checkevent EVENT_FOLLOWED_OAK_INTO_LAB_2
	iffalse_jumptextfaceplayer OaksLabRivalGrampsIsntAroundText
	checkevent EVENT_GOT_STARTER
	iffalse_jumptextfaceplayer OaksLabRivalIllGetABetterPokemonText
	jumptextfaceplayer OaksLabRivalMyPokemonLooksStrongerText

; M4b part 2: Oak's Parcel, Pokédex and Poké Balls.
OaksLabOakScript:
	checkevent EVENT_BATTLED_RIVAL_IN_OAKS_LAB
	iftrue_jumptextfaceplayer OaksLabOakYouShouldTalkToItText
	checkevent EVENT_GOT_STARTER
	iftrue_jumptextfaceplayer OaksLabOakYourPokemonCanFightText
	jumptextfaceplayer OaksLabOakGoAheadItsYoursText

OaksLabOakEntersMovement:
	step_up
	step_up
	step_up
	step_end

OaksLabPlayerEntersMovement:
rept 8
	step_up
endr
	step_end

OaksLabPlayerSteppedAsideMovement:
	step_right
	step_right
	turn_head_left
	step_end

OaksLabRivalTakesBallMovement:
	step_down
	big_step_right
	big_step_right
	big_step_right
	step_end

OaksLabPlayerWalksToOakMovement: ; from (9, 4) to below Oak at (5, 3)
	step_left
	step_down
	step_left
	step_left
	step_left
	step_up
	step_up
	step_end

OaksLabRivalToLeftGapMovement: ; from (7, 4) to above the player at (4, 6)
	step_down
	step_left
	step_left
	step_left
	step_end

OaksLabRivalToRightGapMovement:
	step_down
	step_left
	step_left
	step_end

OaksLabRivalExitMovement: ; through the other column of the gap
	step_down
rept 5
	big_step_down
endr
	step_end

OaksLabRivalGrampsIsntAroundText:
	text "<RIVAL>: Yo"
	line "<PLAYER>! Gramps"
	cont "isn't around!"
	para "I ran here 'cos"
	line "he said he had a"
	cont "POKéMON for me."
	done

OaksLabRivalIllGetABetterPokemonText:
	text "<RIVAL>: Humph!"
	line "I'll get a better"
	cont "POKéMON than you!"
	done

OaksLabRivalMyPokemonLooksStrongerText:
	text "<RIVAL>: Heh, my"
	line "POKéMON looks a"
	cont "lot stronger."
	done

OaksLabThatsAPokeBallText:
	text "That's a POKé"
	line "BALL. There's a"
	cont "POKéMON inside!"
	done

OaksLabOakGoAheadItsYoursText:
	text "OAK: Go ahead,"
	line "it's yours!"
	done

OaksLabOakYourPokemonCanFightText:
	text "OAK: If a wild"
	line "POKéMON appears,"
	cont "your POKéMON can"
	cont "fight against it!"
	para "Afterward, go on"
	line "to the next town."
	done

OaksLabOakYouShouldTalkToItText:
	text "OAK: You should"
	line "talk to it and"
	cont "see how it feels."
	done

OaksLabPokedexText:
	text "It's encyclopedia-"
	line "like, but the"
	cont "pages are blank!"
	done

OaksLabOak2Text:
	text "?"
	done

OaksLabGirlText:
	text "PROF.OAK is the"
	line "authority on"
	cont "POKéMON!"
	para "Many POKéMON"
	line "trainers hold him"
	cont "in high regard!"
	done

OaksLabScientistText:
	text "I study POKéMON as"
	line "PROF.OAK's AIDE."
	done

OaksLabRivalFedUpWithWaitingText:
	text "<RIVAL>: Gramps!"
	line "I'm fed up with"
	cont "waiting!"
	done

OaksLabOakChooseMonText:
	text "OAK: Hmm? <RIVAL>?"
	line "Why are you here"
	cont "already?"
	para "I said for you to"
	line "come by later..."
	para "Ah, whatever!"
	line "Just wait there."
	para "Look, <PLAYER>! Do"
	line "you see that ball"
	cont "on the table?"
	para "It's called a POKé"
	line "BALL. It holds a"
	cont "POKéMON inside."
	para "You may have it!"
	line "Go on, take it!"
	done

OaksLabRivalWhatAboutMeText:
	text "<RIVAL>: Hey!"
	line "Gramps! What"
	cont "about me?"
	done

OaksLabOakBePatientText:
	text "OAK: Be patient,"
	line "<RIVAL>, I'll give"
	cont "you one later."
	done

OaksLabOakDontGoAwayYetText:
	text "OAK: Hey! Don't go"
	line "away yet!"
	done

OaksLabRivalTakesText1:
	text "<RIVAL>: No way!"
	line "<PLAYER>, I want"
	cont "this POKéMON!"
	done

OaksLabRivalTakesText2:
	text "<RIVAL> snatched"
	line "the POKéMON!"
	done

OaksLabRivalTakesText3:
	text "OAK: <RIVAL>! What"
	line "are you doing?"
	done

OaksLabRivalTakesText4:
	text "<RIVAL>: Gramps, I"
	line "want this one!"
	done

OaksLabRivalTakesText5:
	text "OAK: But, I... Oh,"
	line "all right then."
	cont "That POKéMON is"
	cont "yours."
	para "I was going to"
	line "give you one"
	cont "anyway..."
	para "<PLAYER>, come over"
	line "here."
	done

OaksLabOakGivesText:
	text "OAK: <PLAYER>, this"
	line "is the POKéMON I"
	cont "caught earlier."
	para "You can have it."
	line "I caught it in"
	cont "the wild and it's"
	cont "not tame yet."
	done

OaksLabReceivedPikachuText:
	text "<PLAYER> received"
	line "a PIKACHU!"
	done

OaksLabRivalIllTakeYouOnText:
	text "<RIVAL>: Wait"
	line "<PLAYER>!"
	cont "Let's check out"
	cont "our POKéMON!"
	para "Come on, I'll take"
	line "you on!"
	done

OaksLabRivalWrongPokemonText:
	text "WHAT?"
	line "Unbelievable!"
	cont "I picked the"
	cont "wrong POKéMON!"
	done

OaksLabRivalAmIGreatText:
	text "<RIVAL>: Yeah! Am"
	line "I great or what?"
	done

OaksLabRivalSmellYouLaterText:
	text "<RIVAL>: Okay!"
	line "I'll make my"
	cont "POKéMON fight to"
	cont "toughen it up!"
	para "<PLAYER>! Gramps!"
	line "Smell you later!"
	done

OaksLabPikachuDislikesPokeBallsText1:
	text "OAK: What?"
	done

OaksLabPikachuDislikesPokeBallsText2:
	text "OAK: Would you"
	line "look at that!"
	para "It's odd, but it"
	line "appears that your"
	cont "PIKACHU dislikes"
	cont "POKé BALLs."
	para "You should just"
	line "keep it with you."
	para "That should make"
	line "it happy!"
	para "You can talk to it"
	line "and see how it"
	cont "feels about you."
	done
