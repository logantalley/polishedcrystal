PokemonTower6F_MapScriptHeader:
	def_scene_scripts
	scene_const SCENE_POKEMONTOWER6F_MAROWAK
	scene_const SCENE_POKEMONTOWER6F_NOOP

	def_callbacks
	callback MAPCALLBACK_NEWMAP, PokemonTower6FMarowakCallback

	def_warp_events
	warp_event 18,  9, POKEMON_TOWER_5F, 2
	warp_event  9, 16, POKEMON_TOWER_7F, 1

	def_coord_events
	coord_event 10, 16, SCENE_POKEMONTOWER6F_MAROWAK, PokemonTower6FMarowakScript

	def_bg_events

	def_object_events
	object_event 12, 10, SPRITE_HEX_MANIAC, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerPokemonTower6FChanneler1, -1
	object_event  9,  5, SPRITE_HEX_MANIAC, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerPokemonTower6FChanneler2, -1
	object_event 16,  5, SPRITE_HEX_MANIAC, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, GenericTrainerPokemonTower6FChanneler3, -1
	itemball_event  6,  8, RARE_CANDY, 1, EVENT_POKEMON_TOWER_6F_RARE_CANDY
	itemball_event 14, 14, X_ACCURACY, 1, EVENT_POKEMON_TOWER_6F_X_ACCURACY

	object_const_def
	const POKEMONTOWER6F_CHANNELER1
	const POKEMONTOWER6F_CHANNELER2
	const POKEMONTOWER6F_CHANNELER3
	const POKEMONTOWER6F_RARE_CANDY
	const POKEMONTOWER6F_X_ACCURACY

GenericTrainerPokemonTower6FChanneler1:
	generictrainer CHANNELER, CHANNELER_GRACE, EVENT_BEAT_POKEMONTOWER_6_TRAINER_0, .SeenText, .BeatenText

	text "I feel anemic and"
	line "weak..."
	done

.SeenText:
	text "Give...me..."
	line "blood..."
	done

.BeatenText:
	text "Groan!"
	done

GenericTrainerPokemonTower6FChanneler2:
	generictrainer CHANNELER, HAZEL, EVENT_BEAT_POKEMONTOWER_6_TRAINER_1, .SeenText, .BeatenText

	text "Hair didn't fall"
	line "out! It was an"
	cont "evil spirit!"
	done

.SeenText:
	text "Urff... Kwaah!"
	done

.BeatenText:
	text "Some-"
	line "thing fell out!"
	done

GenericTrainerPokemonTower6FChanneler3:
	generictrainer CHANNELER, IRENE, EVENT_BEAT_POKEMONTOWER_6_TRAINER_2, .SeenText, .BeatenText

	text "What's going on"
	line "here?"
	done

.SeenText:
	text "Ke..ke...ke..."
	line "ke..ke...ke!!"
	done

.BeatenText:
	text "Keee!"
	done

PokemonTower6FMarowakCallback:
	checkevent EVENT_BEAT_GHOST_MAROWAK
	iffalsefwd .done
	setscene SCENE_POKEMONTOWER6F_NOOP
.done
	endcallback

PokemonTower6FMarowakScript:
	showtext PokemonTower6FBeGoneText
	; Yellow's RESTLESS_SOUL: a Marowak that stays an unidentified Ghost
	; without the Silph Scope (PC's BATTLETYPE_GHOST reveals it with one)
	loadvar VAR_BATTLETYPE, BATTLETYPE_GHOST
	loadwildmon MAROWAK, 30
	startbattle
	special CheckBattleCaughtResult
	iftruefwd .departed
	reloadmapafterbattle
	readvar VAR_BATTLERESULT
	ifequalfwd WIN, .departed_reloaded
	; ran away: Yellow pushes the player back off the stairs' path
	applyonemovement PLAYER, step_right
	end

.departed
	reloadmapafterbattle
.departed_reloaded
	setevent EVENT_BEAT_GHOST_MAROWAK
	setscene SCENE_POKEMONTOWER6F_NOOP
	opentext
	writetext PokemonTower6FGhostWasCubonesMotherText
	cry MAROWAK
	waitsfx
	pause 30
	writetext PokemonTower6FSoulWasCalmedText
	waitendtext

PokemonTower6FGhostWasCubonesMotherText:
	text "The Ghost was the"
	line "restless soul of"
	cont "Cubone's mother!"
	done

PokemonTower6FSoulWasCalmedText:
	text "The mother's soul"
	line "was calmed."

	para "It departed to"
	line "the afterlife!"
	done

PokemonTower6FBeGoneText:
	text "Be gone..."
	line "Intruders..."
	done
