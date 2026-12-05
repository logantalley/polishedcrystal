PokemonTower5F_MapScriptHeader:
	def_scene_scripts
	scene_const SCENE_POKEMONTOWER5F_DEFAULT
	scene_const SCENE_POKEMONTOWER5F_IN_PURIFIED_ZONE

	def_callbacks

	def_warp_events
	warp_event  3,  9, POKEMON_TOWER_4F, 1
	warp_event 18,  9, POKEMON_TOWER_6F, 1

	def_coord_events
	coord_event 10,  8, SCENE_POKEMONTOWER5F_DEFAULT, PokemonTower5FPurifiedZoneScript
	coord_event 11,  8, SCENE_POKEMONTOWER5F_DEFAULT, PokemonTower5FPurifiedZoneScript
	coord_event 10,  9, SCENE_POKEMONTOWER5F_DEFAULT, PokemonTower5FPurifiedZoneScript
	coord_event 11,  9, SCENE_POKEMONTOWER5F_DEFAULT, PokemonTower5FPurifiedZoneScript
	coord_event  9,  7, SCENE_POKEMONTOWER5F_IN_PURIFIED_ZONE, PokemonTower5FLeftPurifiedZoneScript
	coord_event 10,  7, SCENE_POKEMONTOWER5F_IN_PURIFIED_ZONE, PokemonTower5FLeftPurifiedZoneScript
	coord_event 11,  7, SCENE_POKEMONTOWER5F_IN_PURIFIED_ZONE, PokemonTower5FLeftPurifiedZoneScript
	coord_event 12,  7, SCENE_POKEMONTOWER5F_IN_PURIFIED_ZONE, PokemonTower5FLeftPurifiedZoneScript
	coord_event  9,  8, SCENE_POKEMONTOWER5F_IN_PURIFIED_ZONE, PokemonTower5FLeftPurifiedZoneScript
	coord_event 12,  8, SCENE_POKEMONTOWER5F_IN_PURIFIED_ZONE, PokemonTower5FLeftPurifiedZoneScript
	coord_event  9,  9, SCENE_POKEMONTOWER5F_IN_PURIFIED_ZONE, PokemonTower5FLeftPurifiedZoneScript
	coord_event 12,  9, SCENE_POKEMONTOWER5F_IN_PURIFIED_ZONE, PokemonTower5FLeftPurifiedZoneScript
	coord_event  9, 10, SCENE_POKEMONTOWER5F_IN_PURIFIED_ZONE, PokemonTower5FLeftPurifiedZoneScript
	coord_event 10, 10, SCENE_POKEMONTOWER5F_IN_PURIFIED_ZONE, PokemonTower5FLeftPurifiedZoneScript
	coord_event 11, 10, SCENE_POKEMONTOWER5F_IN_PURIFIED_ZONE, PokemonTower5FLeftPurifiedZoneScript
	coord_event 12, 10, SCENE_POKEMONTOWER5F_IN_PURIFIED_ZONE, PokemonTower5FLeftPurifiedZoneScript

	def_bg_events
	bg_event  4, 12, BGEVENT_ITEM + ELIXIR, EVENT_POKEMON_TOWER_5F_HIDDEN_ELIXIR

	def_object_events
	object_event 12,  8, SPRITE_HEX_MANIAC, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, PokemonTower5FChanneler1Text, -1
	object_event 17,  7, SPRITE_HEX_MANIAC, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, GenericTrainerPokemonTower5FChanneler2, -1
	object_event 14,  3, SPRITE_HEX_MANIAC, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerPokemonTower5FChanneler3, -1
	object_event  6, 10, SPRITE_HEX_MANIAC, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, GenericTrainerPokemonTower5FChanneler4, -1
	object_event  9, 16, SPRITE_HEX_MANIAC, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, GenericTrainerPokemonTower5FChanneler5, -1
	itemball_event  6, 14, NUGGET, 1, EVENT_POKEMON_TOWER_5F_NUGGET

	object_const_def
	const POKEMONTOWER5F_CHANNELER1
	const POKEMONTOWER5F_CHANNELER2
	const POKEMONTOWER5F_CHANNELER3
	const POKEMONTOWER5F_CHANNELER4
	const POKEMONTOWER5F_CHANNELER5
	const POKEMONTOWER5F_NUGGET

GenericTrainerPokemonTower5FChanneler2:
	generictrainer CHANNELER, BONNIE, EVENT_BEAT_POKEMONTOWER_5_TRAINER_0, .SeenText, .BeatenText

	text "I was under"
	line "possession!"
	done

.SeenText:
	text "Give...me..."
	line "your...soul..."
	done

.BeatenText:
	text "Gasp!"
	done

GenericTrainerPokemonTower5FChanneler3:
	generictrainer CHANNELER, DAISY, EVENT_BEAT_POKEMONTOWER_5_TRAINER_1, .SeenText, .BeatenText

	text "I was possessed!"
	done

.SeenText:
	text "You...shall..."
	line "join...us..."
	done

.BeatenText:
	text "What"
	line "a nightmare!"
	done

GenericTrainerPokemonTower5FChanneler4:
	generictrainer CHANNELER, ELSA, EVENT_BEAT_POKEMONTOWER_5_TRAINER_2, .SeenText, .BeatenText

	text "I regained my"
	line "senses!"
	done

.SeenText:
	text "Zombies!"
	done

.BeatenText:
	text "Ha?"
	done

GenericTrainerPokemonTower5FChanneler5:
	generictrainer CHANNELER, FLORA, EVENT_BEAT_POKEMONTOWER_5_TRAINER_3, .SeenText, .BeatenText

	text "I fell to evil"
	line "spirits despite"
	cont "my training!"
	done

.SeenText:
	text "Urgah..."
	line "Urff...."
	done

.BeatenText:
	text "Whoo!"
	done

PokemonTower5FChanneler1Text:
	text "Come, child! I"
	line "sealed this space"
	cont "with white magic!"

	para "You can rest here!"
	done

PokemonTower5FPurifiedZoneScript:
	; Yellow also blocks trainer battles while inside the zone
	setscene SCENE_POKEMONTOWER5F_IN_PURIFIED_ZONE
	special HealParty
	special FadeOutPalettes
	special FadeInPalettes
	jumpthistext

PokemonTower5FPurifiedZoneText:
	text "Entered purified,"
	line "protected zone!"

	para "<PLAYER>'s #mon"
	line "are fully healed!"
	done

PokemonTower5FLeftPurifiedZoneScript:
	setscene SCENE_POKEMONTOWER5F_DEFAULT
	end
