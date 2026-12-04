; yellow-import: generated sha1 8560dc7ab9a1d0dedce061d7c297139d92db5ddc (edit freely; any edit keeps --apply from overwriting it)
; TODO(yellow): scripted — 3 item(s); see utils/yellow/README.md
PokemonTower2F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  3,  9, POKEMON_TOWER_3F, 1
	warp_event 18,  9, POKEMON_TOWER_1F, 3

	def_coord_events

	def_bg_events

	def_object_events
	object_event 14,  5, SPRITE_BLUE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, PokemonTower2FRivalWhatBringsYouHereText, EVENT_TOGGLE_POKEMON_TOWER_2F_RIVAL
	object_event  3,  7, SPRITE_HEX_MANIAC, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, PokemonTower2FChannelerText, -1

	object_const_def
	const POKEMONTOWER2F_RIVAL
	const POKEMONTOWER2F_CHANNELER

PokemonTower2FRivalWhatBringsYouHereText:
	text "<RIVAL>: Hey,"
	line "<PLAYER>! What"
	cont "brings you here?"
	cont "Your #mon"
	cont "don't look dead!"

	para "I can at least"
	line "make them faint!"
	cont "Let's go, pal!"
	done

PokemonTower2FChannelerText:
	text "Even we could not"
	line "identify the"
	cont "wayward GHOSTs!"

	para "A Silph Scope"
	line "might be able to"
	cont "unmask them."
	done

PokemonTower2FRivalDefeatedText:
	text "What?"
	line "You stinker!"

	para "I took it easy on"
	line "you too!"
	prompt

PokemonTower2FRivalVictoryText:
	text "<RIVAL>: Well,"
	line "look at all your"
	cont "wimpy #mon!"

	para "Toughen them up a"
	line "bit more!"
	prompt

PokemonTower2FRivalHowsYourDexText:
	text "How's your #Dex"
	line "coming, pal?"
	cont "I just caught a"
	cont "Cubone!"

	para "I can't find the"
	line "grown-up Marowak"
	cont "yet!"

	para "I doubt there are"
	line "any left! Well, I"
	cont "better get going!"
	cont "I've got a lot to"
	cont "accomplish, pal!"

	para "Smell ya later!"
	done
