PokemonMansion2F_MapScriptHeader:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_TILES, PokemonMansion2FSwitchCallback

	def_warp_events
	warp_event  5, 10, POKEMON_MANSION_1F, 5
	warp_event  7, 10, POKEMON_MANSION_3F, 1
	warp_event 25, 14, POKEMON_MANSION_3F, 3
	warp_event  6,  1, POKEMON_MANSION_3F, 2
	warp_event 18, 14, POKEMON_MANSION_3F, 6 ; landing from the 3F hole

	def_coord_events

	def_bg_events
	bg_event  2, 11, BGEVENT_UP, PokemonMansion2FSwitchScript

	def_object_events
	object_event  3, 17, SPRITE_SUPER_NERD, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 0, GenericTrainerPokemonMansion2FSuperNerd, -1
	itemball_event 28,  7, CALCIUM, 1, EVENT_POKEMON_MANSION_2F_CALCIUM
	object_event 18,  2, SPRITE_BOOK_PAPER_POKEDEX, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptext, PokemonMansion2FDiary1Text, -1
	object_event  3, 22, SPRITE_BOOK_PAPER_POKEDEX, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptext, PokemonMansion2FDiary2Text, -1

	object_const_def
	const POKEMONMANSION2F_SUPER_NERD
	const POKEMONMANSION2F_CALCIUM
	const POKEMONMANSION2F_DIARY1
	const POKEMONMANSION2F_DIARY2

PokemonMansion2FSwitchCallback:
	scall PokemonMansion2FSwitchBlocks
	endcallback

PokemonMansion2FSwitchScript:
	farscall PokemonMansionSwitchScript
	iffalsefwd .done
	scall PokemonMansion2FSwitchBlocks
	refreshmap
.done
	end

PokemonMansion2FSwitchBlocks:
	checkevent EVENT_MANSION_SWITCH_ON
	iftruefwd .on
	changeblock 8, 4, $0e
	changeblock 18, 8, $54
	changeblock 6, 22, $5f
	end

.on
	changeblock 8, 4, $5f
	changeblock 18, 8, $0e
	changeblock 6, 22, $0e
	end


GenericTrainerPokemonMansion2FSuperNerd:
	generictrainer BURGLAR, BURGLAR_IVAN, EVENT_BEAT_MANSION_2_TRAINER_0, .SeenText, .BeatenText

	text "Switches open and"
	line "close alternating"
	cont "sets of doors!"
	done

.SeenText:
	text "I can't get out!"
	line "This old place is"
	cont "one big puzzle!"
	done

.BeatenText:
	text "Oh no!"
	line "My bag of loot!"
	done

PokemonMansion2FDiary1Text:
	text "Diary: July 5"
	line "Guyana,"
	cont "South America"

	para "A new #mon was"
	line "discovered deep"
	cont "in the jungle."
	done

PokemonMansion2FDiary2Text:
	text "Diary: July 10"
	line "We christened the"
	cont "newly discovered"
	cont "#mon, Mew."
	done
