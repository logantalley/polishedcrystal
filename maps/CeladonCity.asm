CeladonCity_MapScriptHeader:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_TILES, CeladonCityCutTreeCallback
	callback MAPCALLBACK_NEWMAP, CeladonCityFlyPoint

	def_warp_events
	warp_event  8, 13, CELADON_MART_1F, 1
	warp_event 10, 13, CELADON_MART_1F, 3
	warp_event 24,  9, CELADON_MANSION_1F, 1
	warp_event 24,  3, CELADON_MANSION_1F, 3
	warp_event 25,  3, CELADON_MANSION_1F, 3
	warp_event 41,  9, CELADON_POKECENTER, 1
	warp_event 12, 27, CELADON_GYM, 1
	warp_event 28, 19, GAME_CORNER, 1
	warp_event 39, 19, CELADON_MART_5F, 1
	warp_event 33, 19, GAME_CORNER_PRIZE_ROOM, 1
	warp_event 31, 27, CELADON_DINER, 1
	warp_event 35, 27, CELADON_CHIEF_HOUSE, 1
	warp_event 43, 27, CELADON_HOTEL, 1

	def_coord_events

	def_bg_events
	bg_event 27, 15, BGEVENT_JUMPTEXT, CeladonCityTrainerTips1Text
	bg_event 19, 15, BGEVENT_JUMPTEXT, CeladonCitySignText
	bg_event 42,  9, BGEVENT_JUMPSTD, pokecentersign
	bg_event 13, 29, BGEVENT_JUMPTEXT, CeladonCityGymSignText
	bg_event 21,  9, BGEVENT_JUMPTEXT, CeladonCityMansionSignText
	bg_event 12, 13, BGEVENT_JUMPTEXT, CeladonCityDeptStoreSignText
	bg_event 39, 21, BGEVENT_JUMPTEXT, CeladonCityTrainerTips2Text
	bg_event 33, 21, BGEVENT_JUMPTEXT, CeladonCityPrizeExchangeSignText
	bg_event 27, 21, BGEVENT_JUMPTEXT, CeladonCityGameCornerSignText
	bg_event 48, 15, BGEVENT_ITEM + PP_UP, EVENT_CELADON_CITY_HIDDEN_PP_UP

	def_object_events
	object_event  8, 17, SPRITE_TWIN, SPRITEMOVEDATA_WANDER, 1, 1, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, CeladonCityLittleGirlText, -1
	object_event 11, 28, SPRITE_GRAMPS, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, CeladonCityGramps1Text, -1
	object_event 14, 19, SPRITE_LASS, SPRITEMOVEDATA_WALK_UP_DOWN, 1, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, CeladonCityGirlText, -1
	object_event 25, 22, SPRITE_GRAMPS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, CeladonCityGramps2Text, -1
	object_event 22, 16, SPRITE_GRAMPS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, CeladonCityGramps3Script, -1
	object_event 32, 12, SPRITE_FISHER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, CeladonCityFisherText, -1
	pokemon_event 30, 12, POLIWRATH, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_RED, CeladonCityPoliwrathText, -1
	object_event 32, 29, SPRITE_ROCKET, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 1, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, CeladonCityRocket1Text, -1
	object_event 42, 14, SPRITE_ROCKET, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 1, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, CeladonCityRocket2Text, -1
	cuttree_event 47, 20, -1
	cuttree_event 35, 32, -1

	object_const_def
	const CELADONCITY_LITTLE_GIRL
	const CELADONCITY_GRAMPS1
	const CELADONCITY_GIRL
	const CELADONCITY_GRAMPS2
	const CELADONCITY_GRAMPS3
	const CELADONCITY_FISHER
	const CELADONCITY_POLIWRATH
	const CELADONCITY_ROCKET1
	const CELADONCITY_ROCKET2
	const CELADONCITY_CUT_TREE1
	const CELADONCITY_CUT_TREE2

CeladonCityFlyPoint:
	setflag ENGINE_FLYPOINT_CELADON
	endcallback

CeladonCityLittleGirlText:
	text "I got my Koffing"
	line "from my friend!"

	para "We get along now,"
	line "because I was"
	cont "very nice to it!"
	done

CeladonCityGramps1Text:
	text "Heheh! This Gym"
	line "is great! It's"
	cont "full of women!"
	done

CeladonCityGirlText:
	text "The Game Corner"
	line "is bad for our"
	cont "city's image!"
	done

CeladonCityGramps2Text:
	text "Moan! I blew it"
	line "all at the slots!"

	para "I knew I should"
	line "have cashed in my"
	cont "coins for prizes!"
	done

CeladonCityGramps3Script:
	faceplayer
	opentext
	checkevent EVENT_GOT_TM41
	iftrue_jumpopenedtext CeladonCityGramps3TM41ExplanationText
	writetext CeladonCityGramps3Text
	promptbutton
	verbosegivetmhm TM_ROOST
	setevent EVENT_GOT_TM41
	jumpopenedtext CeladonCityGramps3TM41ExplanationText

CeladonCityGramps3Text:
	text "Hello, there!"

	para "I've seen you,"
	line "but I never had a"
	cont "chance to talk!"

	para "Here's a gift for"
	line "dropping by!"
	done

CeladonCityFisherText:
	text "This is my trusted"
	line "pal, Poliwrath!"

	para "It evolved from"
	line "Poliwhirl when I"
	cont "used Water Stone!"
	done

CeladonCityPoliwrathText:
	text "Poliwrath: Ribi"
	line "ribit!@"
	text_end

CeladonCityRocket1Text:
	text "What are you"
	line "staring at?"
	done

CeladonCityRocket2Text:
	text "Keep out of Team"
	line "Rocket's way!"
	done

CeladonCityTrainerTips1Text:
	text "Trainer Tips"

	para "X Accuracy boosts"
	line "the accuracy of"
	cont "techniques!"

	para "Dire Hit jacks up"
	line "the likelihood of"
	cont "critical hits!"

	para "Get your items at"
	line "Celadon Dept."
	cont "Store!"
	done

CeladonCitySignText:
	text "Celadon City"
	line "The City of"
	cont "Rainbow Dreams"
	done

CeladonCityGymSignText:
	text "Celadon City"
	line "#mon Gym"
	cont "Leader: Erika"

	para "The Nature-Loving"
	line "Princess!"
	done

CeladonCityMansionSignText:
	text "Celadon Mansion"
	done

CeladonCityDeptStoreSignText:
	text "Find what you"
	line "need at Celadon"
	cont "Dept. Store!"
	done

CeladonCityTrainerTips2Text:
	text "Trainer Tips"

	para "Guard Spec."
	line "protects #mon"
	cont "against Special"
	cont "attacks such as"
	cont "fire and water!"

	para "Get your items at"
	line "Celadon Dept."
	cont "Store!"
	done

CeladonCityPrizeExchangeSignText:
	text "Coins exchanged"
	line "for prizes!"
	cont "Prize Exchange"
	done

CeladonCityGameCornerSignText:
	text "Rocket Game Corner"
	line "The playground"
	cont "for grownups!"
	done

CeladonCityGramps3TM41ExplanationText:
	; Yellow's TM41 Softboiled is TM_ROOST here (item_map.json)
	text "That TM teaches"
	line "Roost!"

	para "It restores half"
	line "a #mon's HP!"
	done

CeladonCityCutTreeCallback:
	; Yellow swaps the cut tree's block; PC puts a cut tree object on the cut block
	changeblock 46, 20, $4c
	changeblock 34, 32, $6d
	endcallback
