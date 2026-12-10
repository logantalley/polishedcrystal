SSAnne2F_MapScriptHeader:
	def_scene_scripts
	scene_script DoNothingScript, SCENE_SSANNE2F_RIVAL
	scene_script DoNothingScript, SCENE_SSANNE2F_NOOP

	def_callbacks

INCLUDE "data/maps/yellow_warps/SSAnne2F.asm"

	def_coord_events
	coord_event 36,  8, SCENE_SSANNE2F_RIVAL, .RivalAboveScript
	coord_event 37,  8, SCENE_SSANNE2F_RIVAL, .RivalLeftScript

	def_bg_events

	def_object_events
	object_event 3, 7, SPRITE_WAITRESS, SPRITEMOVEDATA_WALK_UP_DOWN, 2, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .WaiterText, -1 ; TEXT_SSANNE2F_WAITER
	object_event 36, 4, SPRITE_BLUE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .RivalCutMasterText, EVENT_HIDE_SS_ANNE_2F_RIVAL

	object_const_def
	const_skip
	const SSANNE2F_RIVAL

; The rival comes out of the captain's room to the player at (36,8) or (37,8).
.RivalAboveScript:
	scall .RivalAppears
	applymovement SSANNE2F_RIVAL, .Down3
	turnobject PLAYER, UP
	scall .RivalBattle
	applymovement SSANNE2F_RIVAL, .AroundPlayer
	sjumpfwd .RivalLeaves

.RivalLeftScript:
	scall .RivalAppears
	applymovement SSANNE2F_RIVAL, .Down4
	turnobject SSANNE2F_RIVAL, RIGHT
	turnobject PLAYER, LEFT
	scall .RivalBattle
	turnobject SSANNE2F_RIVAL, DOWN
	applymovement SSANNE2F_RIVAL, .Down4
.RivalLeaves:
	disappear SSANNE2F_RIVAL
	setscene SCENE_SSANNE2F_NOOP
	playmapmusic
	end

.RivalAppears:
	playmusic MUSIC_RIVAL_ENCOUNTER
	appear SSANNE2F_RIVAL
	end

.RivalBattle:
	showtext .RivalText
	winlosstext .RivalDefeatedText, .RivalVictoryText
	loadtrainer RIVAL1, 1
	startbattle
	dontrestartmapmusic
	reloadmapafterbattle
	playmusic MUSIC_RIVAL_AFTER
	showtext .RivalCutMasterText
	end

.AroundPlayer:
	step_right
	step_down
.Down4:
	step_down
.Down3:
	step_down
	step_down
	step_down
	step_end

.RivalText:
	text "<RIVAL>: Bonjour!"
	line "<PLAYER>!"

	para "Imagine seeing"
	line "you here!"

	para "<PLAYER>, were you"
	line "really invited?"

	para "So how's your"
	line "POKéDEX coming?"

	para "I already caught"
	line "40 kinds, pal!"

	para "Different kinds"
	line "are everywhere!"

	para "Crawl around in"
	line "grassy areas!"
	done

.RivalDefeatedText:
	text "Humph!"

	para "At least you're"
	line "raising your"
	cont "POKéMON!"
	done

.RivalCutMasterText:
	text "<RIVAL>: I heard"
	line "there was a CUT"
	cont "master on board."

	para "But, he was just a"
	line "seasick, old man!"

	para "But, CUT itself is"
	line "really useful!"

	para "You should go see"
	line "him! Smell ya!"
	done

.RivalVictoryText:
	text "<PLAYER>! What are"
	line "you, seasick?"

	para "You should shape"
	line "up, pal!"
	done

.WaiterText:
	text "This ship, she is"
	line "a luxury liner"
	cont "for trainers!"
	para "At every port, we"
	line "hold parties with"
	cont "invited trainers!"
	done
