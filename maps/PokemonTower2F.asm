PokemonTower2F_MapScriptHeader:
	def_scene_scripts
	scene_const SCENE_POKEMONTOWER2F_RIVAL
	scene_const SCENE_POKEMONTOWER2F_NOOP

	def_callbacks
	callback MAPCALLBACK_NEWMAP, PokemonTower2FRivalCallback

	def_warp_events
	warp_event  3,  9, POKEMON_TOWER_3F, 1
	warp_event 18,  9, POKEMON_TOWER_1F, 3

	def_coord_events
	coord_event 15,  5, SCENE_POKEMONTOWER2F_RIVAL, PokemonTower2FRivalOnLeftScript
	coord_event 14,  6, SCENE_POKEMONTOWER2F_RIVAL, PokemonTower2FRivalAboveScript

	def_bg_events

	def_object_events
	object_event 14,  5, SPRITE_BLUE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, PokemonTower2FRivalTalkScript, EVENT_TOGGLE_POKEMON_TOWER_2F_RIVAL
	object_event  3,  7, SPRITE_HEX_MANIAC, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, PokemonTower2FChannelerText, -1

	object_const_def
	const POKEMONTOWER2F_RIVAL
	const POKEMONTOWER2F_CHANNELER

PokemonTower2FRivalCallback:
	checkevent EVENT_BEAT_POKEMON_TOWER_RIVAL
	iffalsefwd .done
	setscene SCENE_POKEMONTOWER2F_NOOP
.done
	endcallback

PokemonTower2FRivalTalkScript:
	checkevent EVENT_BEAT_POKEMON_TOWER_RIVAL
	iftrue_jumptextfaceplayer PokemonTower2FRivalHowsYourDexText
	faceplayer
	sjumpfwd PokemonTower2FRivalBattleScript

PokemonTower2FRivalOnLeftScript:
	setevent EVENT_POKEMON_TOWER_RIVAL_ON_LEFT
	turnobject PLAYER, LEFT
	turnobject POKEMONTOWER2F_RIVAL, RIGHT
	sjumpfwd PokemonTower2FRivalBattleScript

PokemonTower2FRivalAboveScript:
	clearevent EVENT_POKEMON_TOWER_RIVAL_ON_LEFT
	turnobject PLAYER, UP
	turnobject POKEMONTOWER2F_RIVAL, DOWN
PokemonTower2FRivalBattleScript:
	playmusic MUSIC_LOOK_RIVAL_RBY
	showtext PokemonTower2FRivalWhatBringsYouHereText
	winlosstext PokemonTower2FRivalDefeatedText, PokemonTower2FRivalVictoryText
	; Yellow: trainer number 1 + wRivalStarter
	readmem wRivalStarter
	ifequalfwd 2, .flareon
	ifequalfwd 3, .vaporeon
	loadtrainer BLUE_RIVAL2, RIVAL2_TOWER_JOLTEON
	sjumpfwd .battle
.flareon
	loadtrainer BLUE_RIVAL2, RIVAL2_TOWER_FLAREON
	sjumpfwd .battle
.vaporeon
	loadtrainer BLUE_RIVAL2, RIVAL2_TOWER_VAPOREON
.battle
	startbattle
	dontrestartmapmusic
	reloadmapafterbattle
	setevent EVENT_BEAT_POKEMON_TOWER_RIVAL
	setscene SCENE_POKEMONTOWER2F_NOOP
	showtext PokemonTower2FRivalHowsYourDexText
	playmusic MUSIC_LOOK_RIVAL_ALT_START_RBY
	checkevent EVENT_POKEMON_TOWER_RIVAL_ON_LEFT
	iftruefwd .rival_on_left
	; Yellow moves the following Pikachu out of the way here
	special PikachuFollowerHide
	applymovement POKEMONTOWER2F_RIVAL, PokemonTower2FRivalRightThenDownMovement
	sjumpfwd .exited
.rival_on_left
	applymovement POKEMONTOWER2F_RIVAL, PokemonTower2FRivalDownThenRightMovement
.exited
	disappear POKEMONTOWER2F_RIVAL
	playmapmusic
	end

PokemonTower2FRivalRightThenDownMovement:
	step_right
	step_down
	step_down
	step_right
	step_down
	step_down
	step_right
	step_right
	step_end

PokemonTower2FRivalDownThenRightMovement:
	step_down
	step_down
	step_right
	step_right
	step_right
	step_right
	step_down
	step_down
	step_end

PokemonTower2FRivalWhatBringsYouHereText:
	text "<RIVAL>: Hey,"
	line "<PLAYER>! What"
	cont "brings you here?"
	cont "Your #mon"
	cont "don't look dead!"

	para "I can at least"
	line "make them faint!"
	cont "Let's go, pal!"
	done

PokemonTower2FChannelerText:
	text "Even we could not"
	line "identify the"
	cont "wayward GHOSTs!"

	para "A Silph Scope"
	line "might be able to"
	cont "unmask them."
	done

PokemonTower2FRivalDefeatedText:
	text "What?"
	line "You stinker!"

	para "I took it easy on"
	line "you too!"
	done

PokemonTower2FRivalVictoryText:
	text "<RIVAL>: Well,"
	line "look at all your"
	cont "wimpy #mon!"

	para "Toughen them up a"
	line "bit more!"
	done

PokemonTower2FRivalHowsYourDexText:
	text "How's your #Dex"
	line "coming, pal?"
	cont "I just caught a"
	cont "Cubone!"

	para "I can't find the"
	line "grown-up Marowak"
	cont "yet!"

	para "I doubt there are"
	line "any left! Well, I"
	cont "better get going!"
	cont "I've got a lot to"
	cont "accomplish, pal!"

	para "Smell ya later!"
	done
