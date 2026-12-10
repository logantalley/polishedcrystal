LavenderTown_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/LavenderTown.asm"

	def_coord_events

	def_bg_events
	bg_event 11,  9, BGEVENT_JUMPTEXT, .SignText ; TEXT_LAVENDERTOWN_SIGN
	bg_event  9,  3, BGEVENT_JUMPTEXT, .SilphScopeSignText ; TEXT_LAVENDERTOWN_SILPH_SCOPE_SIGN
	bg_event 16, 13, BGEVENT_JUMPSTD, martsign ; TEXT_LAVENDERTOWN_MART_SIGN
	bg_event  4,  5, BGEVENT_JUMPSTD, pokecentersign ; TEXT_LAVENDERTOWN_POKECENTER_SIGN
	bg_event  5,  9, BGEVENT_JUMPTEXT, .PokemonHouseSignText ; TEXT_LAVENDERTOWN_POKEMON_HOUSE_SIGN
	bg_event 17,  7, BGEVENT_JUMPTEXT, .PokemonTowerSignText ; TEXT_LAVENDERTOWN_POKEMON_TOWER_SIGN

	def_object_events
	object_event 15, 9, SPRITE_TWIN, SPRITEMOVEDATA_WANDER, 2, 2, -1, 0, OBJECTTYPE_SCRIPT, 0, .LittleGirlScript, -1 ; TEXT_LAVENDERTOWN_LITTLE_GIRL
	object_event 9, 10, SPRITE_ACE_TRAINER_M, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .CooltrainerMText, -1 ; TEXT_LAVENDERTOWN_COOLTRAINER_M
	object_event 8, 7, SPRITE_SUPER_NERD, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 2, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .SuperNerdText, -1 ; TEXT_LAVENDERTOWN_SUPER_NERD

.LittleGirlScript:
	faceplayer
	opentext
	writetext .GhostsText
	yesorno
	iffalse_jumpopenedtext .GuessNotText
	jumpthisopenedtext

	text "Really? So there"
	line "are believers..."
	done

.GhostsText:
	text "Do you believe in"
	line "GHOSTs?"
	done

.GuessNotText:
	text "Hahaha, I guess"
	line "not."

	para "That white hand"
	line "on your shoulder,"
	cont "it's not real."
	done

.CooltrainerMText:
	text "This town is known"
	line "as the grave site"
	cont "of POKéMON."
	para "Memorial services"
	line "are held in"
	cont "POKéMON TOWER."
	done

.SuperNerdText:
	text "GHOSTs appeared"
	line "in POKéMON TOWER."
	para "I think they're"
	line "the spirits of"
	cont "POKéMON that the"
	cont "ROCKETs killed."
	done

.SignText:
	text "LAVENDER TOWN"
	line "The Noble Purple"
	cont "Town"
	done

.SilphScopeSignText:
	text "New SILPH SCOPE!"
	para "Make the Invisible"
	line "Plain to See!"
	para "SILPH CO."
	done

.PokemonHouseSignText:
	text "LAVENDER VOLUNTEER"
	line "POKéMON HOUSE"
	done

.PokemonTowerSignText:
	text "May the Souls of"
	line "POKéMON Rest Easy"
	cont "POKéMON TOWER"
	done
