; yellow-import: generated sha1 04418e15dbbefb15b9bdf2d20b2042f4e05fd17e (edit freely; any edit keeps --apply from overwriting it)
; TODO(yellow): scripted — 2 item(s); see utils/yellow/README.md
SilphCo5F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event 24,  0, SILPH_CO_6F, 2
	warp_event 26,  0, SILPH_CO_4F, 2
	warp_event 20,  0, SILPH_CO_ELEVATOR, 1
	warp_event 27,  3, SILPH_CO_7F, 6
	warp_event  9, 15, SILPH_CO_9F, 5
	warp_event 11,  5, SILPH_CO_3F, 5
	warp_event  3, 15, SILPH_CO_3F, 6

	def_coord_events

	def_bg_events
	bg_event 12,  3, BGEVENT_ITEM + ELIXIR, EVENT_SILPH_CO_5F_HIDDEN_ELIXIR

	def_object_events
	object_event 13,  9, SPRITE_SILPH_EMPLOYEE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, SilphCo5FSilphWorkerMThatsYouRightText, -1
	object_event  8, 16, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 1, GenericTrainerSilphCo5FRocket1, EVENT_TOGGLE_SILPH_CO_5F_1
	object_event  8,  3, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, GenericTrainerSilphCo5FScientist, EVENT_TOGGLE_SILPH_CO_5F_2
	object_event 18, 10, SPRITE_ROCKER, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, GenericTrainerSilphCo5FRocker, EVENT_TOGGLE_SILPH_CO_5F_3
	object_event 28,  4, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerSilphCo5FRocket2, EVENT_TOGGLE_SILPH_CO_5F_4
	tmhmball_event  2, 13, TM_FACADE, EVENT_SILPH_CO_5F_TM_FACADE
	itemball_event  4,  6, PROTEIN, 1, EVENT_SILPH_CO_5F_PROTEIN
	keyitemball_event 21, 16, CARD_KEY, EVENT_SILPH_CO_5F_CARD_KEY
	object_event 22, 12, SPRITE_BOOK_PAPER_POKEDEX, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptext, SilphCo5FPokemonReport1Text, -1
	object_event 25, 10, SPRITE_BOOK_PAPER_POKEDEX, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptext, SilphCo5FPokemonReport2Text, -1
	object_event 24,  6, SPRITE_BOOK_PAPER_POKEDEX, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptext, SilphCo5FPokemonReport3Text, -1

	object_const_def
	const SILPHCO5F_SILPH_WORKER_M
	const SILPHCO5F_ROCKET1
	const SILPHCO5F_SCIENTIST
	const SILPHCO5F_ROCKER
	const SILPHCO5F_ROCKET2
	const SILPHCO5F_TM_TAKE_DOWN
	const SILPHCO5F_PROTEIN
	const SILPHCO5F_CARD_KEY
	const SILPHCO5F_POKEMON_REPORT1
	const SILPHCO5F_POKEMON_REPORT2
	const SILPHCO5F_POKEMON_REPORT3

; yellow: SilphCo5F_Script also calls: SilphCo5FGateCallbackScript

GenericTrainerSilphCo5FRocket1:
	generictrainer GRUNTM, MARCO, EVENT_BEAT_SILPH_CO_5F_TRAINER_0, .SeenText, .BeatenText

	text "It's not smart"
	line "to pick a fight"
	cont "with Team Rocket!"
	done

.SeenText:
	text "I heard a kid was"
	line "wandering around."
	done

.BeatenText:
	text "Boom!"
	done

GenericTrainerSilphCo5FScientist:
	generictrainer SCIENTIST, SCIENTIST_MAX, EVENT_BEAT_SILPH_CO_5F_TRAINER_1, .SeenText, .BeatenText

	text "We worked on the"
	line "ultimate #"
	cont "Ball which would"
	cont "catch anything!"
	done

.SeenText:
	text "We study #"
	line "Ball technology"
	cont "on this floor!"
	done

.BeatenText:
	text "Dang!"
	line "Blast it!"
	done

GenericTrainerSilphCo5FRocker:
	generictrainer JUGGLER, DAVE, EVENT_BEAT_SILPH_CO_5F_TRAINER_2, .SeenText, .BeatenText

	text "You're only on 5F."
	line "It's a long way"
	cont "to my Boss!"
	done

.SeenText:
	text "Whaaat? There"
	line "shouldn't be any"
	cont "children here!"
	done

.BeatenText:
	text "Oh"
	line "goodness!"
	done

GenericTrainerSilphCo5FRocket2:
	generictrainer GRUNTM, MILO, EVENT_BEAT_SILPH_CO_5F_TRAINER_3, .SeenText, .BeatenText

	text "Which reminds me."

	para "Koffing evolves"
	line "into Weezing!"
	done

.SeenText:
	text "Show Team Rocket"
	line "a little respect!"
	done

.BeatenText:
	text "Cough..."
	line "Cough..."
	done

SilphCo5FSilphWorkerMThatsYouRightText:
	text "Team Rocket is"
	line "in an uproar over"
	cont "some intruder."
	cont "That's you right?"
	done

SilphCo5FPokemonReport1Text:
	text "It's a #mon"
	line "Report!"

	para "#mon Lab"
	line "created Porygon,"
	cont "the first virtual"
	cont "reality #mon."
	done

SilphCo5FPokemonReport2Text:
	text "It's a #mon"
	line "Report!"

	para "Over 160 #mon"
	line "techniques have"
	cont "been confirmed."
	done

SilphCo5FPokemonReport3Text:
	text "It's a #mon"
	line "Report!"

	para "4 #mon evolve"
	line "only when traded"
	cont "by link-cable."
	done

SilphCo5FSilphWorkerMYoureOurHeroText:
	text "Team Rocket took"
	line "off! You're our"
	cont "hero! Thank you!"
	done
