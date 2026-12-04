LavenderTown_MapScriptHeader:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_NEWMAP, LavenderTownFlyPoint

	def_warp_events
	warp_event  3,  5, LAVENDER_POKECENTER, 1
	warp_event 14,  5, POKEMON_TOWER_1F, 1
	warp_event  7,  9, MR_FUJIS_HOUSE, 1
	warp_event 15, 13, LAVENDER_MART, 1
	warp_event  3, 13, LAVENDER_CUBONE_HOUSE, 1
	warp_event  7, 13, NAME_RATERS_HOUSE, 1

	def_coord_events

	def_bg_events
	bg_event 11,  9, BGEVENT_JUMPTEXT, LavenderTownSignText
	bg_event  9,  3, BGEVENT_JUMPTEXT, LavenderTownSilphScopeSignText
	bg_event 16, 13, BGEVENT_JUMPSTD, martsign
	bg_event  4,  5, BGEVENT_JUMPSTD, pokecentersign
	bg_event  5,  9, BGEVENT_JUMPTEXT, LavenderTownPokemonHouseSignText
	bg_event 17,  7, BGEVENT_JUMPTEXT, LavenderTownPokemonTowerSignText

	def_object_events
	object_event 15,  9, SPRITE_TWIN, SPRITEMOVEDATA_WANDER, 1, 1, -1, 0, OBJECTTYPE_SCRIPT, 0, LavenderTownLittleGirlScript, -1
	object_event  9, 10, SPRITE_ACE_TRAINER_M, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, LavenderTownCooltrainerMText, -1
	object_event  8,  7, SPRITE_SUPER_NERD, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 1, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, LavenderTownSuperNerdText, -1

	object_const_def
	const LAVENDERTOWN_LITTLE_GIRL
	const LAVENDERTOWN_COOLTRAINER_M
	const LAVENDERTOWN_SUPER_NERD

LavenderTownFlyPoint:
	setflag ENGINE_FLYPOINT_LAVENDER
	endcallback

LavenderTownLittleGirlScript:
	faceplayer
	opentext
	writetext LavenderTownLittleGirlDoYouBelieveInGhostsText
	yesorno
	iffalse_jumpopenedtext LavenderTownLittleGirlHaHaGuessNotText
	jumpopenedtext LavenderTownLittleGirlSoThereAreBelieversText

LavenderTownLittleGirlDoYouBelieveInGhostsText:
	text "Do you believe in"
	line "GHOSTs?"
	done

LavenderTownCooltrainerMText:
	text "This town is known"
	line "as the grave site"
	cont "of #mon."

	para "Memorial services"
	line "are held in"
	cont "#mon Tower."
	done

LavenderTownSuperNerdText:
	text "GHOSTs appeared"
	line "in #mon Tower."

	para "I think they're"
	line "the spirits of"
	cont "#mon that the"
	cont "ROCKETs killed."
	done

LavenderTownSignText:
	text "Lavender Town"
	line "The Noble Purple"
	cont "Town"
	done

LavenderTownSilphScopeSignText:
	text "New Silph Scope!"

	para "Make the Invisible"
	line "Plain to See!"

	para "Silph Co."
	done

LavenderTownPokemonHouseSignText:
	text "Lavender Volunteer"
	line "#mon House"
	done

LavenderTownPokemonTowerSignText:
	text "May the Souls of"
	line "#mon Rest Easy"
	cont "#mon Tower"
	done

LavenderTownLittleGirlSoThereAreBelieversText:
	text "Really? So there"
	line "are believers..."
	done

LavenderTownLittleGirlHaHaGuessNotText:
	text "Hahaha, I guess"
	line "not."

	para "That white hand"
	line "on your shoulder,"
	cont "it's not real."
	done
