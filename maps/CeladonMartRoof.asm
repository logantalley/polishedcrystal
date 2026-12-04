CeladonMartRoof_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event 15,  2, CELADON_MART_5F, 1

	def_coord_events

	def_bg_events
	bg_event 10,  1, BGEVENT_JUMPSTD, vendingmachine
	bg_event 11,  1, BGEVENT_JUMPSTD, vendingmachine
	bg_event 12,  2, BGEVENT_JUMPSTD, vendingmachine
	bg_event 13,  2, BGEVENT_JUMPTEXT, CeladonMartRoofCurrentFloorSignText

	def_object_events
	object_event 10,  4, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, CeladonMartRoofSuperNerdText, -1
	object_event  5,  5, SPRITE_TWIN, SPRITEMOVEDATA_WANDER, 1, 1, -1, 0, OBJECTTYPE_SCRIPT, 0, CeladonMartRoofLittleGirlScript, -1

	object_const_def
	const CELADONMARTROOF_SUPER_NERD
	const CELADONMARTROOF_LITTLE_GIRL

CeladonMartRoofSuperNerdText:
	text "My sister is a"
	line "trainer, believe"
	cont "it or not."

	para "But, she's so"
	line "immature, she"
	cont "drives me nuts!"
	done

CeladonMartRoofLittleGirlScript:
	faceplayer
	opentext
	checkitem FRESH_WATER
	iftruefwd .has_drink
	checkitem SODA_POP
	iftruefwd .has_drink
	checkitem LEMONADE
	iffalse_jumpopenedtext CeladonMartRoofLittleGirlImThirstyText
.has_drink
	writetext CeladonMartRoofLittleGirlGiveHerADrinkText
	yesorno
	iffalsefwd .done
	writetext CeladonMartRoofLittleGirlGiveHerWhichDrinkText
	; Yellow lists only the drinks in the bag
	loadmenu .MenuHeader
	verticalmenu
	closewindow
	ifequalfwd 1, .FreshWater
	ifequalfwd 2, .SodaPop
	ifequalfwd 3, .Lemonade
.done
	endtext

.FreshWater
	checkitem FRESH_WATER
	iffalse_jumpopenedtext CeladonMartRoofLittleGirlImThirstyText
	checkevent EVENT_GOT_TM13
	iftrue_jumpopenedtext CeladonMartRoofLittleGirlImNotThirstyText
	writetext CeladonMartRoofLittleGirlYayFreshWaterText
	waitbutton
	takeitem FRESH_WATER
	verbosegivetmhm TM_ICE_BEAM
	setevent EVENT_GOT_TM13
	jumpopenedtext CeladonMartRoofLittleGirlTM13ExplanationText

.SodaPop
	checkitem SODA_POP
	iffalse_jumpopenedtext CeladonMartRoofLittleGirlImThirstyText
	checkevent EVENT_GOT_TM48
	iftrue_jumpopenedtext CeladonMartRoofLittleGirlImNotThirstyText
	writetext CeladonMartRoofLittleGirlYaySodaPopText
	waitbutton
	takeitem SODA_POP
	verbosegivetmhm TM_ROCK_SLIDE
	setevent EVENT_GOT_TM48
	jumpopenedtext CeladonMartRoofLittleGirlTM48ExplanationText

.Lemonade
	checkitem LEMONADE
	iffalse_jumpopenedtext CeladonMartRoofLittleGirlImThirstyText
	checkevent EVENT_GOT_TM49
	iftrue_jumpopenedtext CeladonMartRoofLittleGirlImNotThirstyText
	writetext CeladonMartRoofLittleGirlYayLemonadeText
	waitbutton
	takeitem LEMONADE
	verbosegivetmhm TM_ATTRACT
	setevent EVENT_GOT_TM49
	jumpopenedtext CeladonMartRoofLittleGirlTM49ExplanationText

.MenuHeader:
	db MENU_BACKUP_TILES
	menu_coords 0, 2, 13, 11
	dw .MenuData
	db 1 ; default option

.MenuData:
	db $80 ; flags
	db 4 ; items
	db "Fresh Water@"
	db "Soda Pop@"
	db "Lemonade@"
	db "Cancel@"

CeladonMartRoofLittleGirlImThirstyText:
	text "I'm thirsty!"
	line "I want something"
	cont "to drink!"
	done

CeladonMartRoofCurrentFloorSignText:
	text "Rooftop Square:"
	line "Vending Machines"
	done

CeladonMartRoofLittleGirlGiveHerWhichDrinkText:
	text "Give her which"
	line "drink?"
	done

CeladonMartRoofLittleGirlYayFreshWaterText:
	text "Yay!"

	para "Fresh Water!"

	para "Thank you!"

	para "You can have this"
	line "from me!"
	done

CeladonMartRoofLittleGirlTM13ExplanationText:
	text "That TM contains"
	line "Ice Beam!"

	para "It can freeze the"
	line "target sometimes!"
	done

CeladonMartRoofLittleGirlYaySodaPopText:
	text "Yay!"

	para "Soda Pop!"

	para "Thank you!"

	para "You can have this"
	line "from me!"
	done

CeladonMartRoofLittleGirlTM48ExplanationText:
	text "That TM contains"
	line "Rock Slide!"
	done

CeladonMartRoofLittleGirlYayLemonadeText:
	text "Yay!"

	para "Lemonade!"

	para "Thank you!"

	para "You can have this"
	line "from me!"
	done

CeladonMartRoofLittleGirlTM49ExplanationText:
	; Yellow's TM49 Tri Attack is TM_ATTRACT here (item_map.json)
	text "That TM contains"
	line "Attract!"
	done

CeladonMartRoofLittleGirlImNotThirstyText:
	text "No thank you!"
	line "I'm not thirsty"
	cont "after all!"
	done

CeladonMartRoofLittleGirlGiveHerADrinkText:
	text "I'm thirsty!"
	line "I want something"
	cont "to drink!"

	para "Give her a drink?"
	done
