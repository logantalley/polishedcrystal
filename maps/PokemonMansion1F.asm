PokemonMansion1F_MapScriptHeader:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_TILES, PokemonMansion1FSwitchCallback

	def_warp_events
	warp_event  4, 27, CINNABAR_ISLAND, 1
	warp_event  5, 27, CINNABAR_ISLAND, 1
	warp_event  6, 27, CINNABAR_ISLAND, 1
	warp_event  7, 27, CINNABAR_ISLAND, 1
	warp_event  5, 10, POKEMON_MANSION_2F, 1
	warp_event 21, 23, POKEMON_MANSION_B1F, 1
	warp_event 26, 27, CINNABAR_ISLAND, 1
	warp_event 27, 27, CINNABAR_ISLAND, 1
	warp_event 16, 14, POKEMON_MANSION_3F, 4 ; landing from the 3F holes

	def_coord_events

	def_bg_events
	bg_event  8, 16, BGEVENT_ITEM + MOON_STONE, EVENT_POKEMON_MANSION_1F_HIDDEN_MOON_STONE
	bg_event  2,  5, BGEVENT_UP, PokemonMansion1FSwitchScript

	def_object_events
	object_event 17, 17, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerPokemonMansion1FScientist, -1
	itemball_event 14,  3, ESCAPE_ROPE, 1, EVENT_POKEMON_MANSION_1F_ESCAPE_ROPE
	itemball_event 18, 21, CARBOS, 1, EVENT_POKEMON_MANSION_1F_CARBOS

	object_const_def
	const POKEMONMANSION1F_SCIENTIST
	const POKEMONMANSION1F_ESCAPE_ROPE
	const POKEMONMANSION1F_CARBOS

PokemonMansion1FSwitchCallback:
	scall PokemonMansion1FSwitchBlocks
	endcallback

PokemonMansion1FSwitchScript:
	farscall PokemonMansionSwitchScript
	iffalsefwd .done
	scall PokemonMansion1FSwitchBlocks
	refreshmap
.done
	end

PokemonMansion1FSwitchBlocks:
	checkevent EVENT_MANSION_SWITCH_ON
	iftruefwd .on
	changeblock 24, 12, $0e
	changeblock 16, 6, $2d
	changeblock 20, 16, $2d
	changeblock 26, 26, $2d
	end

.on
	changeblock 24, 12, $2d
	changeblock 16, 6, $0e
	changeblock 20, 16, $0e
	changeblock 26, 26, $0e
	end


GenericTrainerPokemonMansion1FScientist:
	generictrainer SCIENTIST, SCIENTIST_KYLE, EVENT_BEAT_MANSION_1_TRAINER_0, .SeenText, .BeatenText

	text "A key? I don't"
	line "know what you're"
	cont "talking about."
	done

.SeenText:
	text "Who are you? There"
	line "shouldn't be"
	cont "anyone here."
	done

.BeatenText:
	text "Ouch!"
	done
