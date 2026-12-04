; yellow-import: generated sha1 eeaebbea0ae62de6c2ff6c7e40c06e2108d9b07c (edit freely; any edit keeps --apply from overwriting it)
PokemonTower4F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  3,  9, POKEMON_TOWER_5F, 1
	warp_event 18,  9, POKEMON_TOWER_3F, 2

	def_coord_events

	def_bg_events

	def_object_events
	object_event  5, 10, SPRITE_HEX_MANIAC, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, GenericTrainerPokemonTower4FChanneler1, -1
	object_event 15,  7, SPRITE_HEX_MANIAC, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, GenericTrainerPokemonTower4FChanneler2, -1
	object_event 14, 12, SPRITE_HEX_MANIAC, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, GenericTrainerPokemonTower4FChanneler3, -1
	itemball_event 12, 10, ELIXIR, 1, EVENT_POKEMON_TOWER_4F_ELIXIR
	itemball_event  9, 10, AWAKENING, 1, EVENT_POKEMON_TOWER_4F_AWAKENING
	itemball_event 12, 16, HP_UP, 1, EVENT_POKEMON_TOWER_4F_HP_UP

	object_const_def
	const POKEMONTOWER4F_CHANNELER1
	const POKEMONTOWER4F_CHANNELER2
	const POKEMONTOWER4F_CHANNELER3
	const POKEMONTOWER4F_ELIXER
	const POKEMONTOWER4F_AWAKENING
	const POKEMONTOWER4F_HP_UP

GenericTrainerPokemonTower4FChanneler1:
	generictrainer CHANNELER, CHANNELER_TARA, EVENT_BEAT_POKEMONTOWER_4_TRAINER_0, .SeenText, .BeatenText

	text "I must have been"
	line "dreaming..."
	done

.SeenText:
	text "Ghost! No!"
	line "Kwaaah!"
	done

.BeatenText:
	text "Where"
	line "is the Ghost?"
	done

GenericTrainerPokemonTower4FChanneler2:
	generictrainer CHANNELER, UMA, EVENT_BEAT_POKEMONTOWER_4_TRAINER_1, .SeenText, .BeatenText

	text "We can't crack"
	line "the identity of"
	cont "the GHOSTs."
	done

.SeenText:
	text "Be cursed with"
	line "me! Kwaaah!"
	done

.BeatenText:
	text "What!"
	done

GenericTrainerPokemonTower4FChanneler3:
	generictrainer CHANNELER, WILLA, EVENT_BEAT_POKEMONTOWER_4_TRAINER_2, .SeenText, .BeatenText

	text "May the departed"
	line "souls of #mon"
	cont "rest in peace..."
	done

.SeenText:
	text "Huhuhu..."
	line "Beat me not!"
	done

.BeatenText:
	text "Huh?"
	line "Who? What?"
	done
