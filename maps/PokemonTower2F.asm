PokemonTower2F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/PokemonTower2F.asm"

	def_coord_events
	coord_event 15,  5, SCENE_ALWAYS, .RivalRightScript
	coord_event 14,  6, SCENE_ALWAYS, .RivalBelowScript

	def_bg_events

	def_object_events
	object_event 14, 5, SPRITE_BLUE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, .RivalScript, EVENT_HIDE_POKEMON_TOWER_2F_RIVAL
	object_event 3, 7, SPRITE_HEX_MANIAC, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .ChannelerText, -1 ; TEXT_POKEMONTOWER2F_CHANNELER

	object_const_def
	const POKEMONTOWER2F_RIVAL

; The rival stops the player at (15,5) beside him or (14,6) below him.
.RivalRightScript:
	checkevent EVENT_BEAT_POKEMON_TOWER_RIVAL
	iftruefwd .done
	turnobject POKEMONTOWER2F_RIVAL, RIGHT
	turnobject PLAYER, LEFT
	sjumpfwd .RivalBattle

.RivalBelowScript:
	checkevent EVENT_BEAT_POKEMON_TOWER_RIVAL
	iftruefwd .done
	turnobject POKEMONTOWER2F_RIVAL, DOWN
	turnobject PLAYER, UP
	sjumpfwd .RivalBattle

.RivalScript:
	faceplayer
.RivalBattle:
	playmusic MUSIC_RIVAL_ENCOUNTER
	showtext .RivalWhatBringsYouHereText
	winlosstext .RivalDefeatedText, .RivalVictoryText
	load_rival RIVAL1, 2
	startbattle
	dontrestartmapmusic
	reloadmapafterbattle
	setevent EVENT_BEAT_POKEMON_TOWER_RIVAL
	playmusic MUSIC_RIVAL_AFTER
	showtext .RivalHowsYourDexText
	readvar VAR_XCOORD
	ifequalfwd 15, .rival_left
	pikadodge RIGHT ; from his path
	applymovement POKEMONTOWER2F_RIVAL, .RightThenDown
	sjumpfwd .gone
.rival_left
	applymovement POKEMONTOWER2F_RIVAL, .DownThenRight
.gone
	disappear POKEMONTOWER2F_RIVAL
	playmapmusic
.done
	end

.RightThenDown:
	step_right
	step_down
	step_down
	step_right
	step_down
	step_down
	step_right
	step_right
	step_end

.DownThenRight:
	step_down
	step_down
	step_right
	step_right
	step_right
	step_right
	step_down
	step_down
	step_end

.RivalWhatBringsYouHereText:
	text "<RIVAL>: Hey,"
	line "<PLAYER>! What"
	cont "brings you here?"
	cont "Your POKéMON"
	cont "don't look dead!"

	para "I can at least"
	line "make them faint!"
	cont "Let's go, pal!"
	done

.RivalDefeatedText:
	text "What?"
	line "You stinker!"

	para "I took it easy on"
	line "you too!"
	done

.RivalHowsYourDexText:
	text "How's your POKéDEX"
	line "coming, pal?"
	cont "I just caught a"
	cont "CUBONE!"

	para "I can't find the"
	line "grown-up MAROWAK"
	cont "yet!"

	para "I doubt there are"
	line "any left! Well, I"
	cont "better get going!"
	cont "I've got a lot to"
	cont "accomplish, pal!"

	para "Smell ya later!"
	done

.ChannelerText:
	text "Even we could not"
	line "identify the"
	cont "wayward GHOSTs!"
	para "A SILPH SCOPE"
	line "might be able to"
	cont "unmask them."
	done

.RivalVictoryText:
	text "<RIVAL>: Well,"
	line "look at all your"
	cont "wimpy POKéMON!"

	para "Toughen them up a"
	line "bit more!"
	done
