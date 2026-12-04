; yellow-import: generated sha1 9d3a7936171f5d1ded4fd4842dbe589aa386bbeb (edit freely; any edit keeps --apply from overwriting it)
; TODO(yellow): scripted — 7 item(s); see utils/yellow/README.md
FuchsiaCity_MapScriptHeader:
	def_scene_scripts

	def_callbacks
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

FuchsiaCityFlyPoint:
	setflag ENGINE_FLYPOINT_FUCHSIA
	endcallback

FuchsiaCityChanseySignScript:
; TODO(yellow): scripted in Yellow (FuchsiaCityChanseySignText): text .Text; call DisplayPokedex; text _FuchsiaCityChanseySignText
	jumptext FuchsiaCityChanseySignText

FuchsiaCityVoltorbSignScript:
; TODO(yellow): scripted in Yellow (FuchsiaCityVoltorbSignText): text .Text; call DisplayPokedex; text _FuchsiaCityVoltorbSignText
	jumptext FuchsiaCityVoltorbSignText

FuchsiaCityKangaskhanSignScript:
; TODO(yellow): scripted in Yellow (FuchsiaCityKangaskhanSignText): text .Text; call DisplayPokedex; text _FuchsiaCityKangaskhanSignText
	jumptext FuchsiaCityKangaskhanSignText

FuchsiaCitySlowpokeSignScript:
; TODO(yellow): scripted in Yellow (FuchsiaCitySlowpokeSignText): text .Text; call DisplayPokedex; text _FuchsiaCitySlowpokeSignText
	jumptext FuchsiaCitySlowpokeSignText

FuchsiaCityLaprasSignScript:
; TODO(yellow): scripted in Yellow (FuchsiaCityLaprasSignText): text .Text; call DisplayPokedex; text _FuchsiaCityLaprasSignText
	jumptext FuchsiaCityLaprasSignText

FuchsiaCityFossilSignScript:
; TODO(yellow): scripted in Yellow (FuchsiaCityFossilSignText): checks EVENT_GOT_DOME_FOSSIL; checks EVENT_GOT_HELIX_FOSSIL; text .UndeterminedText; text .OmanyteText; text .KabutoText; call DisplayPokedex; text _FuchsiaCityFossilSignOmanyteText; text _FuchsiaCityFossilSignKabutoTex…
	jumptext FuchsiaCityFossilSignOmanyteText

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
	prompt

FuchsiaCityVoltorbSignText:
	text "Name: Voltorb"

	para "The very image of"
	line "a # Ball."
	prompt

FuchsiaCityKangaskhanSignText:
	text "Name: Kangaskhan"

	para "A maternal #mon"
	line "that raises its"
	cont "young in a pouch"
	cont "on its belly."
	prompt

FuchsiaCitySlowpokeSignText:
	text "Name: Slowpoke"

	para "Friendly and very"
	line "slow moving."
	prompt

FuchsiaCityLaprasSignText:
	text "Name: Lapras"

	para "A.K.A. the king"
	line "of the seas."
	prompt

FuchsiaCityFossilSignOmanyteText:
	text "Name: Omanyte"

	para "A #mon that"
	line "was resurrected"
	cont "from a fossil."
	prompt

FuchsiaCityFossilSignKabutoText:
	text "Name: Kabuto"

	para "A #mon that"
	line "was resurrected"
	cont "from a fossil."
	prompt

FuchsiaCityFossilSignUndeterminedText:
	text "..."
	done
