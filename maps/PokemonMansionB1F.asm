PokemonMansionB1F_MapScriptHeader:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_TILES, PokemonMansionB1FSwitchCallback

	def_warp_events
	warp_event 23, 22, POKEMON_MANSION_1F, 6

	def_coord_events

	def_bg_events
	bg_event  1,  9, BGEVENT_ITEM + RARE_CANDY, EVENT_POKEMON_MANSION_B1F_HIDDEN_RARE_CANDY
	bg_event 20,  3, BGEVENT_UP, PokemonMansionB1FSwitchScript
	bg_event 18, 25, BGEVENT_UP, PokemonMansionB1FSwitchScript

	def_object_events
	object_event 16, 23, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 0, GenericTrainerPokemonMansionB1FBurglar, -1
	object_event 27, 11, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerPokemonMansionB1FScientist, -1
	itemball_event 10,  2, RARE_CANDY, 1, EVENT_POKEMON_MANSION_B1F_RARE_CANDY
	itemball_event  1, 22, FULL_RESTORE, 1, EVENT_POKEMON_MANSION_B1F_FULL_RESTORE
	tmhmball_event 19, 25, TM_BLIZZARD, EVENT_POKEMON_MANSION_B1F_TM_BLIZZARD
	tmhmball_event  5,  4, TM_SOLAR_BEAM, EVENT_POKEMON_MANSION_B1F_TM_SOLAR_BEAM
	object_event 16, 20, SPRITE_BOOK_PAPER_POKEDEX, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptext, PokemonMansionB1FDiaryText, -1
	keyitemball_event  5, 13, SECRET_KEY, EVENT_POKEMON_MANSION_B1F_SECRET_KEY

	object_const_def
	const POKEMONMANSIONB1F_BURGLAR
	const POKEMONMANSIONB1F_SCIENTIST
	const POKEMONMANSIONB1F_RARE_CANDY
	const POKEMONMANSIONB1F_FULL_RESTORE
	const POKEMONMANSIONB1F_TM_BLIZZARD
	const POKEMONMANSIONB1F_TM_SOLARBEAM
	const POKEMONMANSIONB1F_DIARY
	const POKEMONMANSIONB1F_SECRET_KEY

PokemonMansionB1FSwitchCallback:
	scall PokemonMansionB1FSwitchBlocks
	endcallback

PokemonMansionB1FSwitchScript:
	farscall PokemonMansionSwitchScript
	iffalsefwd .done
	scall PokemonMansionB1FSwitchBlocks
	refreshmap
.done
	end

PokemonMansionB1FSwitchBlocks:
	checkevent EVENT_MANSION_SWITCH_ON
	iftruefwd .on
	changeblock 26, 16, $0e
	changeblock 12, 22, $0e
	changeblock 8, 6, $5f
	changeblock 16, 16, $54
	end

.on
	changeblock 26, 16, $2d
	changeblock 12, 22, $5f
	changeblock 8, 6, $0e
	changeblock 16, 16, $0e
	end


GenericTrainerPokemonMansionB1FBurglar:
	generictrainer BURGLAR, BURGLAR_KEN, EVENT_BEAT_MANSION_4_TRAINER_0, .SeenText, .BeatenText

	text "You can find stuff"
	line "lying around."
	done

.SeenText:
	text "Uh-oh. Where am"
	line "I now?"
	done

.BeatenText:
	text "Awooh!"
	done

GenericTrainerPokemonMansionB1FScientist:
	generictrainer SCIENTIST, BRAYDON, EVENT_BEAT_MANSION_4_TRAINER_1, .SeenText, .BeatenText

	text "I like it here!"
	line "It's conducive to"
	cont "my studies!"
	done

.SeenText:
	text "This place is"
	line "ideal for a lab."
	done

.BeatenText:
	text "What"
	line "was that for?"
	done

PokemonMansionB1FDiaryText:
	text "Diary, Sept. 1"
	line "Mewtwo is far too"
	cont "powerful."

	para "We have failed to"
	line "curb its vicious"
	cont "tendencies..."
	done
