; yellow-import: generated sha1 43d3f24201f984f66923d1a3f9e7697463aa163c (edit freely; any edit keeps --apply from overwriting it)
; TODO(yellow): scripted — 1 item(s); see utils/yellow/README.md
PokemonMansion2F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  5, 10, POKEMON_MANSION_1F, 5
	warp_event  7, 10, POKEMON_MANSION_3F, 1
	warp_event 25, 14, POKEMON_MANSION_3F, 3
	warp_event  6,  1, POKEMON_MANSION_3F, 2

	def_coord_events

	def_bg_events
	bg_event  2, 11, BGEVENT_READ, PokemonMansion2FHiddenMansion2Script_SwitchesScript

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

; yellow: PokemonMansion2F_Script also calls: Mansion2CheckReplaceSwitchDoorBlocks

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

PokemonMansion2FHiddenMansion2Script_SwitchesScript:
; TODO(yellow): hidden event Mansion2Script_Switches, SPRITE_FACING_UP
	end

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

PokemonMansion2FSwitchText:
	text "A secret switch!"

	para "Press it?"
	done

PokemonMansion2FSwitchPressedText:
	text "Who wouldn't?"
	prompt

PokemonMansion2FSwitchNotPressedText:
	text "Not quite yet!"
	done
