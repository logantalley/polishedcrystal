FuchsiaCity_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/FuchsiaCity.asm"

	def_coord_events

	def_bg_events
	bg_event 15, 23, BGEVENT_JUMPTEXT, .Sign1Text ; TEXT_FUCHSIACITY_SIGN1
	bg_event 25, 15, BGEVENT_JUMPTEXT, .Sign2Text ; TEXT_FUCHSIACITY_SIGN2
	bg_event 17,  5, BGEVENT_JUMPTEXT, .SafariGameSignText ; TEXT_FUCHSIACITY_SAFARI_GAME_SIGN
	bg_event  6, 13, BGEVENT_JUMPSTD, martsign ; TEXT_FUCHSIACITY_MART_SIGN
	bg_event 20, 27, BGEVENT_JUMPSTD, pokecentersign ; TEXT_FUCHSIACITY_POKECENTER_SIGN
	bg_event 27, 29, BGEVENT_JUMPTEXT, .WardensHomeSignText ; TEXT_FUCHSIACITY_WARDENS_HOME_SIGN
	bg_event 21, 15, BGEVENT_JUMPTEXT, .SafariZoneSignText ; TEXT_FUCHSIACITY_SAFARI_ZONE_SIGN
	bg_event  5, 29, BGEVENT_JUMPTEXT, .GymSignText ; TEXT_FUCHSIACITY_GYM_SIGN
	bg_event 33,  7, BGEVENT_READ, .ChanseySignScript ; TEXT_FUCHSIACITY_CHANSEY_SIGN
	bg_event 27,  7, BGEVENT_READ, .VoltorbSignScript ; TEXT_FUCHSIACITY_VOLTORB_SIGN
	bg_event 13,  7, BGEVENT_READ, .KangaskhanSignScript ; TEXT_FUCHSIACITY_KANGASKHAN_SIGN
	bg_event 31, 13, BGEVENT_READ, .SlowpokeSignScript ; TEXT_FUCHSIACITY_SLOWPOKE_SIGN
	bg_event 13, 15, BGEVENT_READ, .LaprasSignScript ; TEXT_FUCHSIACITY_LAPRAS_SIGN
	bg_event  7,  7, BGEVENT_READ, .FossilSignScript ; TEXT_FUCHSIACITY_FOSSIL_SIGN

	def_object_events
	object_event 10, 12, SPRITE_YOUNGSTER, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 2, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Youngster1Text, -1 ; TEXT_FUCHSIACITY_YOUNGSTER1
	object_event 28, 17, SPRITE_GRAMPS, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 2, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .GamblerText, -1 ; TEXT_FUCHSIACITY_GAMBLER
	object_event 30, 14, SPRITE_FISHER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .ErikText, -1 ; TEXT_FUCHSIACITY_ERIK
	object_event 24, 8, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Youngster2Text, -1 ; TEXT_FUCHSIACITY_YOUNGSTER2
	pokemon_event 31, 5, CHANSEY, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_PINK, .ChanseyText, -1 ; TEXT_FUCHSIACITY_CHANSEY
	object_event 25, 6, SPRITE_BALL_CUT_TREE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, PAL_NPC_ENV_RED, OBJECTTYPE_COMMAND, jumptextfaceplayer, .VoltorbText, -1 ; TEXT_FUCHSIACITY_VOLTORB
	pokemon_event 12, 6, NIDORINO, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_PURPLE, .KangaskhanText, -1 ; TEXT_FUCHSIACITY_KANGASKHAN
	pokemon_event 30, 12, NIDORINO, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_PURPLE, .SlowpokeText, -1 ; TEXT_FUCHSIACITY_SLOWPOKE
	pokemon_event 8, 17, SEEL, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_WHITE, .LaprasText, -1 ; TEXT_FUCHSIACITY_LAPRAS
	object_event 6, 5, SPRITE_ICE_BOULDER_FOSSILS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .FossilText, -1 ; TEXT_FUCHSIACITY_FOSSIL
	cuttree_event 22, 7, -1
	cuttree_event 16, 11, -1
	cuttree_event 26, 13, -1
	cuttree_event 18, 19, -1

.Youngster1Text:
	text "Did you try the"
	line "SAFARI GAME? Some"
	cont "POKéMON can only"
	cont "be caught there."
	done

.GamblerText:
	text "SAFARI ZONE has a"
	line "zoo in front of"
	cont "the entrance."
	para "Out back is the"
	line "SAFARI GAME for"
	cont "catching POKéMON."
	done

.ErikText:
	text "ERIK: Where's"
	line "SARA? I said I'd"
	cont "meet her here."
	done

.Youngster2Text:
	text "That item ball in"
	line "there is really a"
	cont "POKéMON."
	done

.ChanseyText:
	text "!"
	done

.VoltorbText:
	text "!"
	done

.KangaskhanText:
	text "!"
	done

.SlowpokeText:
	text "!"
	done

.LaprasText:
	text "!"
	done

.FossilText:
	text "!"
	done

.Sign1Text:
	text "FUCHSIA CITY"
	line "Behold! It's"
	cont "Passion Pink!"
	done

.Sign2Text:
	text "FUCHSIA CITY"
	line "Behold! It's"
	cont "Passion Pink!"
	done

.SafariGameSignText:
	text "SAFARI GAME"
	line "POKéMON-U-CATCH!"
	done

.WardensHomeSignText:
	text "SAFARI ZONE"
	line "WARDEN's HOME"
	done

.SafariZoneSignText:
	text "POKéMON PARADISE"
	line "SAFARI ZONE"
	done

.GymSignText:
	text "FUCHSIA CITY"
	line "POKéMON GYM"
	cont "LEADER: KOGA"
	para "The Poisonous"
	line "Ninja Master!"
	done

.ChanseySignScript:
	dex_sign CHANSEY, .ChanseySignText

.ChanseySignText:
	text "Name: CHANSEY"
	para "Catching one is"
	line "all up to chance."
	done

.VoltorbSignScript:
	dex_sign VOLTORB, .VoltorbSignText

.VoltorbSignText:
	text "Name: VOLTORB"
	para "The very image of"
	line "a POKé BALL."
	done

.KangaskhanSignScript:
	dex_sign KANGASKHAN, .KangaskhanSignText

.KangaskhanSignText:
	text "Name: KANGASKHAN"
	para "A maternal POKéMON"
	line "that raises its"
	cont "young in a pouch"
	cont "on its belly."
	done

.SlowpokeSignScript:
	dex_sign SLOWPOKE, .SlowpokeSignText

.SlowpokeSignText:
	text "Name: SLOWPOKE"
	para "Friendly and very"
	line "slow moving."
	done

.LaprasSignScript:
	dex_sign LAPRAS, .LaprasSignText

.LaprasSignText:
	text "Name: LAPRAS"
	para "A.K.A. the king"
	line "of the seas."
	done

.FossilSignScript:
	checkevent EVENT_GOT_DOME_FOSSIL
	iftruefwd .Omanyte
	checkevent EVENT_GOT_HELIX_FOSSIL
	iffalse_jumptext .FossilUndeterminedText
	dex_sign KABUTO, .KabutoText
.Omanyte:
	dex_sign OMANYTE, .OmanyteText

.FossilUndeterminedText:
	text "..."
	done

.OmanyteText:
	text "Name: OMANYTE"

	para "A POKéMON that"
	line "was resurrected"
	cont "from a fossil."
	done

.KabutoText:
	text "Name: KABUTO"

	para "A POKéMON that"
	line "was resurrected"
	cont "from a fossil."
	done
