PokemonMansion3F_MapScriptHeader:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_TILES, PokemonMansion3FSwitchCallback

	def_warp_events
	warp_event  7, 10, POKEMON_MANSION_2F, 2
	warp_event  6,  1, POKEMON_MANSION_2F, 4
	warp_event 25, 14, POKEMON_MANSION_2F, 3
	warp_event 16, 14, POKEMON_MANSION_1F, 9 ; Yellow hole
	warp_event 17, 14, POKEMON_MANSION_1F, 9 ; Yellow hole
	warp_event 19, 14, POKEMON_MANSION_2F, 5 ; Yellow hole

	def_coord_events

	def_bg_events
	bg_event  1,  9, BGEVENT_ITEM + MAX_REVIVE, EVENT_POKEMON_MANSION_3F_HIDDEN_MAX_REVIVE
	bg_event 10,  5, BGEVENT_UP, PokemonMansion3FSwitchScript

	def_object_events
	object_event  5, 11, SPRITE_SUPER_NERD, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 0, GenericTrainerPokemonMansion3FSuperNerd, -1
	object_event 20, 11, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, GenericTrainerPokemonMansion3FScientist, -1
	itemball_event  1, 16, MAX_POTION, 1, EVENT_POKEMON_MANSION_3F_MAX_POTION
	itemball_event 25,  5, IRON, 1, EVENT_POKEMON_MANSION_3F_IRON
	object_event  6, 12, SPRITE_BOOK_PAPER_POKEDEX, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptext, PokemonMansion3FDiaryText, -1

	object_const_def
	const POKEMONMANSION3F_SUPER_NERD
	const POKEMONMANSION3F_SCIENTIST
	const POKEMONMANSION3F_MAX_POTION
	const POKEMONMANSION3F_IRON
	const POKEMONMANSION3F_DIARY

PokemonMansion3FSwitchCallback:
	scall PokemonMansion3FSwitchBlocks
	endcallback

PokemonMansion3FSwitchScript:
	farscall PokemonMansionSwitchScript
	iffalsefwd .done
	scall PokemonMansion3FSwitchBlocks
	refreshmap
.done
	end

PokemonMansion3FSwitchBlocks:
	checkevent EVENT_MANSION_SWITCH_ON
	iftruefwd .on
	changeblock 14, 4, $0e
	changeblock 14, 10, $5f
	end

.on
	changeblock 14, 4, $5f
	changeblock 14, 10, $0e
	end


GenericTrainerPokemonMansion3FSuperNerd:
	generictrainer BURGLAR, BURGLAR_JAY, EVENT_BEAT_MANSION_3_TRAINER_0, .SeenText, .BeatenText

	text "I wonder where"
	line "my partner went."
	done

.SeenText:
	text "This place is"
	line "like, huge!"
	done

.BeatenText:
	text "Ayah!"
	done

GenericTrainerPokemonMansion3FScientist:
	generictrainer SCIENTIST, SCIENTIST_TROY, EVENT_BEAT_MANSION_3_TRAINER_1, .SeenText, .BeatenText

	text "So, you're stuck?"
	line "Try jumping off"
	cont "over there!"
	done

.SeenText:
	text "My mentor once"
	line "lived here."
	done

.BeatenText:
	text "Whew!"
	line "Overwhelming!"
	done

PokemonMansion3FDiaryText:
	text "Diary: Feb. 6"
	line "Mew gave birth."

	para "We named the"
	line "newborn Mewtwo."
	done
