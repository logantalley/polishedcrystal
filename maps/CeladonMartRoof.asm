CeladonMartRoof_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/CeladonMartRoof.asm"

	def_coord_events

	def_bg_events
	bg_event 10,  1, BGEVENT_JUMPSTD, vendingmachine ; TEXT_CELADONMARTROOF_VENDING_MACHINE1
	bg_event 11,  1, BGEVENT_JUMPSTD, vendingmachine ; TEXT_CELADONMARTROOF_VENDING_MACHINE2
	bg_event 12,  2, BGEVENT_JUMPSTD, vendingmachine ; TEXT_CELADONMARTROOF_VENDING_MACHINE3
	bg_event 13,  2, BGEVENT_JUMPTEXT, .CurrentFloorSignText ; TEXT_CELADONMARTROOF_CURRENT_FLOOR_SIGN

	def_object_events
	object_event 10, 4, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .SuperNerdText, -1 ; TEXT_CELADONMARTROOF_SUPER_NERD
	object_event 5, 5, SPRITE_TWIN, SPRITEMOVEDATA_WANDER, 2, 2, -1, 0, OBJECTTYPE_SCRIPT, 0, .LittleGirlScript, -1

.SuperNerdText:
	text "My sister is a"
	line "trainer, believe"
	cont "it or not."
	para "But, she's so"
	line "immature, she"
	cont "drives me nuts!"
	done

; Yellow's girl takes a drink for a TM, each once (Tri Attack's TM is Volt Switch).
.LittleGirlScript:
	faceplayer
	opentext
	checkitem FRESH_WATER
	iftruefwd .HasDrink
	checkitem SODA_POP
	iftruefwd .HasDrink
	checkitem LEMONADE
	iffalse_jumpopenedtext .ImThirstyText
.HasDrink:
	writetext .GiveHerADrinkText
	yesorno
	iffalse_endtext
	writetext .GiveHerWhichDrinkText
	loadmenu .DrinkMenu
	verticalmenu
	closewindow
	ifequalfwd 1, .FreshWater
	ifequalfwd 2, .SodaPop
	ifequalfwd 3, .Lemonade
	endtext

.FreshWater:
	roof_drink FRESH_WATER, EVENT_GOT_TM13, TM_ICE_BEAM
.SodaPop:
	roof_drink SODA_POP, EVENT_GOT_TM48, TM_ROCK_SLIDE
.Lemonade:
	roof_drink LEMONADE, EVENT_GOT_TM49, TM_VOLT_SWITCH

.DrinkMenu:
	db MENU_BACKUP_TILES
	menu_coords 0, 2, 13, 11
	dw .DrinkMenuData
	db 1 ; default option

.DrinkMenuData:
	db $80 ; flags
	db 4 ; items
	db "Fresh Water@"
	db "Soda Pop@"
	db "Lemonade@"
	db "Cancel@"

.GiveHerWhichDrinkText:
	text "Give her which"
	line "drink?"
	done

.YayText:
	text "Yay!"

	para "@"
	text_ram wStringBuffer3
	text "!"

	para "Thank you!"

	para "You can have this"
	line "from me!"
	prompt

.ImNotThirstyText:
	text "No thank you!"
	line "I'm not thirsty"
	cont "after all!"
	done

.ImThirstyText:
	text "I'm thirsty!"
	line "I want something"
	cont "to drink!"
	done

.GiveHerADrinkText:
	text "I'm thirsty!"
	line "I want something"
	cont "to drink!"

	para "Give her a drink?"
	done

.CurrentFloorSignText:
	text "ROOFTOP SQUARE:"
	line "VENDING MACHINES"
	done
