CeladonCity_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/CeladonCity.asm"

	def_coord_events

	def_bg_events
	bg_event 27, 15, BGEVENT_JUMPTEXT, .Todo ; TEXT_CELADONCITY_TRAINER_TIPS1
	bg_event 19, 15, BGEVENT_JUMPTEXT, .SignText ; TEXT_CELADONCITY_SIGN
	bg_event 42,  9, BGEVENT_JUMPTEXT, .Todo ; TEXT_CELADONCITY_POKECENTER_SIGN
	bg_event 13, 29, BGEVENT_JUMPTEXT, .GymSignText ; TEXT_CELADONCITY_GYM_SIGN
	bg_event 21,  9, BGEVENT_JUMPTEXT, .MansionSignText ; TEXT_CELADONCITY_MANSION_SIGN
	bg_event 12, 13, BGEVENT_JUMPTEXT, .DeptstoreSignText ; TEXT_CELADONCITY_DEPTSTORE_SIGN
	bg_event 39, 21, BGEVENT_JUMPTEXT, .TrainerTips2Text ; TEXT_CELADONCITY_TRAINER_TIPS2
	bg_event 33, 21, BGEVENT_JUMPTEXT, .PrizeexchangeSignText ; TEXT_CELADONCITY_PRIZEEXCHANGE_SIGN
	bg_event 27, 21, BGEVENT_JUMPTEXT, .GamecornerSignText ; TEXT_CELADONCITY_GAMECORNER_SIGN

	def_object_events
	object_event 8, 17, SPRITE_TWIN, SPRITEMOVEDATA_WANDER, 2, 2, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .LittleGirlText, -1 ; TEXT_CELADONCITY_LITTLE_GIRL
	object_event 11, 28, SPRITE_GRAMPS, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Gramps1Text, -1 ; TEXT_CELADONCITY_GRAMPS1
	object_event 14, 19, SPRITE_LASS, SPRITEMOVEDATA_WALK_UP_DOWN, 2, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .GirlText, -1 ; TEXT_CELADONCITY_GIRL
	object_event 25, 22, SPRITE_GRAMPS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Gramps2Text, -1 ; TEXT_CELADONCITY_GRAMPS2
	object_event 22, 16, SPRITE_GRAMPS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_CELADONCITY_GRAMPS3
	object_event 32, 12, SPRITE_FISHER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .FisherText, -1 ; TEXT_CELADONCITY_FISHER
	pokemon_event 30, 12, NIDORINO, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_PURPLE, .Todo, -1 ; TEXT_CELADONCITY_POLIWRATH
	object_event 32, 29, SPRITE_ROCKET, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 2, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Rocket1Text, -1 ; TEXT_CELADONCITY_ROCKET1
	object_event 42, 14, SPRITE_ROCKET, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 2, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Rocket2Text, -1 ; TEXT_CELADONCITY_ROCKET2
	cuttree_event 47, 20, -1
	cuttree_event 35, 32, -1

.LittleGirlText:
	text "I got my KOFFING"
	line "from my friend!"
	para "We get along now,"
	line "because I was"
	cont "very nice to it!"
	done

.Gramps1Text:
	text "Heheh! This GYM"
	line "is great! It's"
	cont "full of women!"
	done

.GirlText:
	text "The GAME CORNER"
	line "is bad for our"
	cont "city's image!"
	done

.Gramps2Text:
	text "Moan! I blew it"
	line "all at the slots!"
	para "I knew I should"
	line "have cashed in my"
	cont "coins for prizes!"
	done

.Todo:
	text "TODO"
	done

.FisherText:
	text "This is my trusted"
	line "pal, POLIWRATH!"
	para "It evolved from"
	line "POLIWHIRL when I"
	cont "used WATER STONE!"
	done

.Rocket1Text:
	text "What are you"
	line "staring at?"
	done

.Rocket2Text:
	text "Keep out of TEAM"
	line "ROCKET's way!"
	done

.SignText:
	text "CELADON CITY"
	line "The City of"
	cont "Rainbow Dreams"
	done

.GymSignText:
	text "CELADON CITY"
	line "POKéMON GYM"
	cont "LEADER: ERIKA"
	para "The Nature-Loving"
	line "Princess!"
	done

.MansionSignText:
	text "CELADON MANSION"
	done

.DeptstoreSignText:
	text "Find what you"
	line "need at CELADON"
	cont "DEPT. STORE!"
	done

.TrainerTips2Text:
	text "TRAINER TIPS"
	para "GUARD SPEC."
	line "protects POKéMON"
	cont "against SPECIAL"
	cont "attacks such as"
	cont "fire and water!"
	para "Get your items at"
	line "CELADON DEPT."
	cont "STORE!"
	done

.PrizeexchangeSignText:
	text "Coins exchanged"
	line "for prizes!"
	cont "PRIZE EXCHANGE"
	done

.GamecornerSignText:
	text "ROCKET GAME CORNER"
	line "The playground"
	cont "for grownups!"
	done
