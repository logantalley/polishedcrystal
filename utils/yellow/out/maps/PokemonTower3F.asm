; yellow-import: generated sha1 44cf95dfa657403773d0ce8f8523ffdfb8e9320f (edit freely; any edit keeps --apply from overwriting it)
PokemonTower3F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  3,  9, POKEMON_TOWER_2F, 1
	warp_event 18,  9, POKEMON_TOWER_4F, 2

	def_coord_events

	def_bg_events

	def_object_events
	object_event 12,  3, SPRITE_HEX_MANIAC, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, GenericTrainerPokemonTower3FChanneler1, -1
	object_event  9,  8, SPRITE_HEX_MANIAC, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerPokemonTower3FChanneler2, -1
	object_event 10, 13, SPRITE_HEX_MANIAC, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, GenericTrainerPokemonTower3FChanneler3, -1
	itemball_event 12,  1, ESCAPE_ROPE, 1, EVENT_POKEMON_TOWER_3F_ESCAPE_ROPE

	object_const_def
	const POKEMONTOWER3F_CHANNELER1
	const POKEMONTOWER3F_CHANNELER2
	const POKEMONTOWER3F_CHANNELER3
	const POKEMONTOWER3F_ESCAPE_ROPE

GenericTrainerPokemonTower3FChanneler1:
	generictrainer CHANNELER, CHANNELER_ORA, EVENT_BEAT_POKEMONTOWER_3_TRAINER_0, .SeenText, .BeatenText

	text "The GHOSTs can be"
	line "identified by the"
	cont "Silph Scope."
	done

.SeenText:
	text "Urrg...Awaa..."
	line "Huhu...graa.."
	done

.BeatenText:
	text "Hwa!"
	line "I'm saved!"
	done

GenericTrainerPokemonTower3FChanneler2:
	generictrainer CHANNELER, CHANNELER_PIA, EVENT_BEAT_POKEMONTOWER_3_TRAINER_1, .SeenText, .BeatenText

	text "Sorry! I was"
	line "possessed!"
	done

.SeenText:
	text "Kekeke...."
	line "Kwaaah!"
	done

.BeatenText:
	text "Hmm?"
	line "What am I doing?"
	done

GenericTrainerPokemonTower3FChanneler3:
	generictrainer CHANNELER, SKY, EVENT_BEAT_POKEMONTOWER_3_TRAINER_2, .SeenText, .BeatenText

	text "My friends were"
	line "possessed too!"
	done

.SeenText:
	text "Be gone!"
	line "Evil spirit!"
	done

.BeatenText:
	text "Whew!"
	line "The spirit left!"
	done
