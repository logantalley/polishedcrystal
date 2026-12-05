FuchsiaCity_MapScriptHeader:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_TILES, FuchsiaCityCutTreeCallback
	callback MAPCALLBACK_NEWMAP, FuchsiaCityFlyPoint

	def_warp_events
	warp_event  5, 13, FUCHSIA_MART, 1
	warp_event 11, 27, FUCHSIA_BILLS_GRANDPAS_HOUSE, 1
	warp_event 19, 27, FUCHSIA_POKECENTER, 1
	warp_event 27, 27, WARDENS_HOUSE, 1
	warp_event 18,  3, SAFARI_ZONE_GATE, 1
	warp_event  5, 27, FUCHSIA_GYM, 1
	warp_event 22, 13, FUCHSIA_MEETING_ROOM, 1
	warp_event 31, 27, FUCHSIA_GOOD_ROD_HOUSE, 2
	warp_event 31, 24, FUCHSIA_GOOD_ROD_HOUSE, 1

	def_coord_events

	def_bg_events
	bg_event 15, 23, BGEVENT_JUMPTEXT, FuchsiaCitySignText
	bg_event 25, 15, BGEVENT_JUMPTEXT, FuchsiaCitySignText
	bg_event 17,  5, BGEVENT_JUMPTEXT, FuchsiaCitySafariGameSignText
	bg_event  6, 13, BGEVENT_JUMPSTD, martsign
	bg_event 20, 27, BGEVENT_JUMPSTD, pokecentersign
	bg_event 27, 29, BGEVENT_JUMPTEXT, FuchsiaCityWardensHomeSignText
	bg_event 21, 15, BGEVENT_JUMPTEXT, FuchsiaCitySafariZoneSignText
	bg_event  5, 29, BGEVENT_JUMPTEXT, FuchsiaCityGymSignText
	bg_event 33,  7, BGEVENT_READ, FuchsiaCityChanseySignScript
	bg_event 27,  7, BGEVENT_READ, FuchsiaCityVoltorbSignScript
	bg_event 13,  7, BGEVENT_READ, FuchsiaCityKangaskhanSignScript
	bg_event 31, 13, BGEVENT_READ, FuchsiaCitySlowpokeSignScript
	bg_event 13, 15, BGEVENT_READ, FuchsiaCityLaprasSignScript
	bg_event  7,  7, BGEVENT_READ, FuchsiaCityFossilSignScript

	def_object_events
	object_event 10, 12, SPRITE_YOUNGSTER, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 1, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, FuchsiaCityYoungster1Text, -1
	object_event 28, 17, SPRITE_GENTLEMAN, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 1, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, FuchsiaCityGamblerText, -1
	object_event 30, 14, SPRITE_FISHER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, FuchsiaCityErikText, -1
	object_event 24,  8, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, FuchsiaCityYoungster2Text, -1
	pokemon_event 31,  5, CHANSEY, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_PINK, FuchsiaCityPokemonText, -1
	object_event 25,  6, SPRITE_BALL_CUT_TREE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, PAL_NPC_ENV_RED, OBJECTTYPE_COMMAND, jumptext, FuchsiaCityPokemonText, -1
	pokemon_event 12,  6, KANGASKHAN, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_BROWN, FuchsiaCityPokemonText, -1
	pokemon_event 30, 12, SLOWPOKE, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_PINK, FuchsiaCityPokemonText, -1
	pokemon_event  8, 17, LAPRAS, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_BLUE, FuchsiaCityPokemonText, -1
	object_event  6,  5, SPRITE_ICE_BOULDER_FOSSILS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptext, FuchsiaCityPokemonText, -1
	cuttree_event 22,  7, -1
	cuttree_event 16, 11, -1
	cuttree_event 26, 13, -1
	cuttree_event 18, 19, -1

	object_const_def
	const FUCHSIACITY_YOUNGSTER1
	const FUCHSIACITY_GAMBLER
	const FUCHSIACITY_ERIK
	const FUCHSIACITY_YOUNGSTER2
	const FUCHSIACITY_CHANSEY
	const FUCHSIACITY_VOLTORB
	const FUCHSIACITY_KANGASKHAN
	const FUCHSIACITY_SLOWPOKE
	const FUCHSIACITY_LAPRAS
	const FUCHSIACITY_FOSSIL
	const FUCHSIACITY_CUT_TREE1
	const FUCHSIACITY_CUT_TREE2
	const FUCHSIACITY_CUT_TREE3
	const FUCHSIACITY_CUT_TREE4

FuchsiaCityFlyPoint:
	setflag ENGINE_FLYPOINT_FUCHSIA
	endcallback

FuchsiaCityChanseySignScript:
	showtext FuchsiaCityChanseySignText
	setmonval CHANSEY
	special Special_YellowShowDexEntry
	end

FuchsiaCityVoltorbSignScript:
	showtext FuchsiaCityVoltorbSignText
	setmonval VOLTORB
	special Special_YellowShowDexEntry
	end

FuchsiaCityKangaskhanSignScript:
	showtext FuchsiaCityKangaskhanSignText
	setmonval KANGASKHAN
	special Special_YellowShowDexEntry
	end

FuchsiaCitySlowpokeSignScript:
	showtext FuchsiaCitySlowpokeSignText
	setmonval SLOWPOKE
	special Special_YellowShowDexEntry
	end

FuchsiaCityLaprasSignScript:
	showtext FuchsiaCityLaprasSignText
	setmonval LAPRAS
	special Special_YellowShowDexEntry
	end

FuchsiaCityFossilSignScript:
	checkevent EVENT_GOT_DOME_FOSSIL
	iftruefwd .Omanyte
	checkevent EVENT_GOT_HELIX_FOSSIL
	iftruefwd .Kabuto
	jumptext FuchsiaCityFossilSignUndeterminedText

.Omanyte:
	showtext FuchsiaCityFossilSignOmanyteText
	setmonval OMANYTE
	special Special_YellowShowDexEntry
	end

.Kabuto:
	showtext FuchsiaCityFossilSignKabutoText
	setmonval KABUTO
	special Special_YellowShowDexEntry
	end

FuchsiaCityYoungster1Text:
	text "Did you try the"
	line "Safari Game? Some"
	cont "#mon can only"
	cont "be caught there."
	done

FuchsiaCityGamblerText:
	text "Safari Zone has a"
	line "zoo in front of"
	cont "the entrance."

	para "Out back is the"
	line "Safari Game for"
	cont "catching #mon."
	done

FuchsiaCityErikText:
	text "Erik: Where's"
	line "Sara? I said I'd"
	cont "meet her here."
	done

FuchsiaCityYoungster2Text:
	text "That item ball in"
	line "there is really a"
	cont "#mon."
	done

FuchsiaCityPokemonText:
	text "!"
	done

FuchsiaCitySignText:
	text "Fuchsia City"
	line "Behold! It's"
	cont "Passion Pink!"
	done

FuchsiaCitySafariGameSignText:
	text "Safari Game"
	line "#mon-U-Catch!"
	done

FuchsiaCityWardensHomeSignText:
	text "Safari Zone"
	line "Warden's Home"
	done

FuchsiaCitySafariZoneSignText:
	text "#mon Paradise"
	line "Safari Zone"
	done

FuchsiaCityGymSignText:
	text "Fuchsia City"
	line "#mon Gym"
	cont "Leader: Koga"

	para "The Poisonous"
	line "Ninja Master!"
	done

FuchsiaCityChanseySignText:
	text "Name: Chansey"

	para "Catching one is"
	line "all up to chance."
	done

FuchsiaCityVoltorbSignText:
	text "Name: Voltorb"

	para "The very image of"
	line "a # Ball."
	done

FuchsiaCityKangaskhanSignText:
	text "Name: Kangaskhan"

	para "A maternal #mon"
	line "that raises its"
	cont "young in a pouch"
	cont "on its belly."
	done

FuchsiaCitySlowpokeSignText:
	text "Name: Slowpoke"

	para "Friendly and very"
	line "slow moving."
	done

FuchsiaCityLaprasSignText:
	text "Name: Lapras"

	para "A.K.A. the king"
	line "of the seas."
	done

FuchsiaCityFossilSignOmanyteText:
	text "Name: Omanyte"

	para "A #mon that"
	line "was resurrected"
	cont "from a fossil."
	done

FuchsiaCityFossilSignKabutoText:
	text "Name: Kabuto"

	para "A #mon that"
	line "was resurrected"
	cont "from a fossil."
	done

FuchsiaCityFossilSignUndeterminedText:
	text "..."
	done

FuchsiaCityCutTreeCallback:
	; Yellow swaps the cut tree's block; PC puts a cut tree object on the cut block
	changeblock 22,  6, $6e
	changeblock 16, 10, $6e
	changeblock 26, 12, $6e
	changeblock 18, 18, $6e
	endcallback
