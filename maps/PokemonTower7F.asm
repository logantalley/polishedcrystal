PokemonTower7F_MapScriptHeader:
	def_scene_scripts
	scene_const SCENE_POKEMONTOWER7F_JESSIE_JAMES
	scene_const SCENE_POKEMONTOWER7F_NOOP

	def_callbacks
	callback MAPCALLBACK_NEWMAP, PokemonTower7FCallback

	def_warp_events
	warp_event  9, 16, POKEMON_TOWER_6F, 2

	def_coord_events
	coord_event 10, 12, SCENE_POKEMONTOWER7F_JESSIE_JAMES, PokemonTower7FJessieJamesRightScript
	coord_event 11, 12, SCENE_POKEMONTOWER7F_JESSIE_JAMES, PokemonTower7FJessieJamesLeftScript

	def_bg_events

	def_object_events
	object_event 10,  8, SPRITE_JESSIE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, PokemonTower7FJessieJamesText, EVENT_TOGGLE_POKEMON_TOWER_7F_JESSIE
	object_event 11,  8, SPRITE_JAMES, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, PokemonTower7FJessieJamesText, EVENT_TOGGLE_POKEMON_TOWER_7F_JAMES
	object_event 10,  3, SPRITE_ELDER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, PokemonTower7FMrFujiScript, EVENT_TOGGLE_POKEMON_TOWER_7F_MR_FUJI

	object_const_def
	const POKEMONTOWER7F_JESSIE
	const POKEMONTOWER7F_JAMES
	const POKEMONTOWER7F_MR_FUJI

PokemonTower7FJessieJamesText:
	text_end

PokemonTower7FCallback:
	checkevent EVENT_BEAT_POKEMONTOWER_7_JESSIE_JAMES
	iffalsefwd .done
	setscene SCENE_POKEMONTOWER7F_NOOP
.done
	endcallback

; player at x=10: Jessie stops above the player, James to the right
PokemonTower7FJessieJamesRightScript:
	clearevent EVENT_POKEMONTOWER_7_JESSIE_JAMES_ON_LEFT
	sjumpfwd PokemonTower7FJessieJamesScript

; player at x=11: Jessie stops to the left, James above
PokemonTower7FJessieJamesLeftScript:
	setevent EVENT_POKEMONTOWER_7_JESSIE_JAMES_ON_LEFT
PokemonTower7FJessieJamesScript:
	playmusic MUSIC_JESSIE_JAMES_ENCOUNTER
	appear POKEMONTOWER7F_JESSIE
	appear POKEMONTOWER7F_JAMES
	opentext
	writetext PokemonTowerJessieJamesText1
	pause 10
	closetext
	turnobject PLAYER, UP
	showemote EMOTE_SHOCK, PLAYER, 20
	checkevent EVENT_POKEMONTOWER_7_JESSIE_JAMES_ON_LEFT
	iftruefwd .on_left
	applymovement POKEMONTOWER7F_JESSIE, PokemonTower7FJessieJamesThreeStepsMovement
	turnobject POKEMONTOWER7F_JESSIE, DOWN
	applymovement POKEMONTOWER7F_JAMES, PokemonTower7FJessieJamesFourStepsMovement
	turnobject POKEMONTOWER7F_JAMES, LEFT
	sjumpfwd .battle
.on_left
	applymovement POKEMONTOWER7F_JESSIE, PokemonTower7FJessieJamesFourStepsMovement
	turnobject POKEMONTOWER7F_JESSIE, RIGHT
	applymovement POKEMONTOWER7F_JAMES, PokemonTower7FJessieJamesThreeStepsMovement
	turnobject POKEMONTOWER7F_JAMES, DOWN
.battle
	showtext PokemonTowerJessieJamesText2
	winlosstext PokemonTowerJessieJamesText3, 0
	loadtrainer JESSIE_JAMES, JESSIE_JAMES_TOWER
	startbattle
	dontrestartmapmusic
	reloadmapafterbattle
	turnobject POKEMONTOWER7F_JESSIE, DOWN
	turnobject POKEMONTOWER7F_JAMES, DOWN
	playmusic MUSIC_JESSIE_JAMES_ENCOUNTER
	opentext
	writetext PokemonTowerJessieJamesText4
	pause 64
	closetext
	special FadeOutPalettes
	disappear POKEMONTOWER7F_JESSIE
	disappear POKEMONTOWER7F_JAMES
	pause 3
	special FadeInPalettes
	setevent EVENT_BEAT_POKEMONTOWER_7_JESSIE_JAMES
	setscene SCENE_POKEMONTOWER7F_NOOP
	playmapmusic
	end

PokemonTower7FJessieJamesFourStepsMovement:
	fast_step_down
PokemonTower7FJessieJamesThreeStepsMovement:
	fast_step_down
	fast_step_down
	fast_step_down
	step_end

PokemonTower7FMrFujiScript:
	faceplayer
	showtext PokemonTower7FMrFujiRescueText
	setevent EVENT_RESCUED_MR_FUJI
	setevent EVENT_RESCUED_MR_FUJI_2
	clearevent EVENT_TOGGLE_MR_FUJIS_HOUSE_MR_FUJI
	setevent EVENT_TOGGLE_SAFFRON_CITY_E
	; Yellow also shows TOGGLE_SAFFRON_CITY_F (not in Yellow's toggle table)
	setevent EVENT_TOGGLE_POKEMON_TOWER_7F_MR_FUJI
	special FadeOutPalettes
	warpfacing UP, MR_FUJIS_HOUSE, 2, 7
	end

PokemonTower7FMrFujiRescueText:
	text "Mr.Fuji: Heh? You"
	line "came to save me?"

	para "Thank you. But, I"
	line "came here of my"
	cont "own free will."

	para "I came to calm"
	line "the soul of"
	cont "Cubone's mother."

	para "I think Marowak's"
	line "spirit has gone"
	cont "to the afterlife."

	para "I must thank you"
	line "for your kind"
	cont "concern!"

	para "Follow me to my"
	line "home, #mon"
	cont "House at the foot"
	cont "of this tower."
	done

PokemonTowerJessieJamesText1:
	text "Stop right there!"
	done

PokemonTowerJessieJamesText2:
	text "Grampa here wanted"
	line "to complain, so"
	cont "we're setting him"
	cont "straight."

	para "So render yourself"
	line "invisible, or"
	cont "prepare to fight!"
	done

PokemonTowerJessieJamesText3:
	text "You"
	line "will regret this!"
	done

PokemonTowerJessieJamesText4:
	text "Looks like Team"
	line "Rocket's blasting"
	cont "off again!"
	done
