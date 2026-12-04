; yellow-import: generated sha1 48be09e47ddcd2d846adf8fe67ab39c9a52aa818 (edit freely; any edit keeps --apply from overwriting it)
; TODO(yellow): scripted — 2 item(s); see utils/yellow/README.md
PokemonTower7F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  9, 16, POKEMON_TOWER_6F, 2

	def_coord_events

	def_bg_events

	def_object_events
	object_event 10,  8, SPRITE_JESSIE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, PokemonTower7FJessieJamesText, EVENT_TOGGLE_POKEMON_TOWER_7F_JESSIE
	object_event 11,  8, SPRITE_JAMES, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, PokemonTower7FJessieJamesText, EVENT_TOGGLE_POKEMON_TOWER_7F_JAMES
	object_event 10,  3, SPRITE_ELDER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, PokemonTower7FMrFujiRescueText, EVENT_TOGGLE_POKEMON_TOWER_7F_MR_FUJI

	object_const_def
	const POKEMONTOWER7F_JESSIE
	const POKEMONTOWER7F_JAMES
	const POKEMONTOWER7F_MR_FUJI

PokemonTower7FJessieJamesText:
	text_end

PokemonTower7FMrFujiRescueText:
	text "Mr.Fuji: Heh? You"
	line "came to save me?"

	para "Thank you. But, I"
	line "came here of my"
	cont "own free will."

	para "I came to calm"
	line "the soul of"
	cont "Cubone's mother."

	para "I think Marowak's"
	line "spirit has gone"
	cont "to the afterlife."

	para "I must thank you"
	line "for your kind"
	cont "concern!"

	para "Follow me to my"
	line "home, #mon"
	cont "House at the foot"
	cont "of this tower."
	done

PokemonTowerJessieJamesText1:
	text "Stop right there!@"
	text_end

PokemonTowerJessieJamesText2:
	text "Grampa here wanted"
	line "to complain, so"
	cont "we're setting him"
	cont "straight."

	para "So render yourself"
	line "invisible, or"
	cont "prepare to fight!"
	done

PokemonTowerJessieJamesText3:
	text "You"
	line "will regret this!"
	prompt

PokemonTowerJessieJamesText4:
	text "Looks like Team"
	line "Rocket's blasting"
	cont "off again!@"
	text_end
