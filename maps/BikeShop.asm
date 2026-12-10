BikeShop_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/BikeShop.asm"

	def_coord_events

	def_bg_events
	bg_event  1,  0, BGEVENT_JUMPTEXT, .NewBicycleText ; PrintNewBikeText
	bg_event  2,  1, BGEVENT_JUMPTEXT, .NewBicycleText ; PrintNewBikeText
	bg_event  1,  2, BGEVENT_JUMPTEXT, .NewBicycleText ; PrintNewBikeText
	bg_event  3,  2, BGEVENT_JUMPTEXT, .NewBicycleText ; PrintNewBikeText
	bg_event  0,  4, BGEVENT_JUMPTEXT, .NewBicycleText ; PrintNewBikeText
	bg_event  1,  5, BGEVENT_JUMPTEXT, .NewBicycleText ; PrintNewBikeText

	def_object_events
	object_event 6, 2, SPRITE_CLERK, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, .ClerkScript, -1 ; TEXT_BIKESHOP_CLERK
	object_event 5, 6, SPRITE_POKEFAN_F, SPRITEMOVEDATA_WALK_UP_DOWN, 2, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .MiddleAgedWomanText, -1 ; TEXT_BIKESHOP_MIDDLE_AGED_WOMAN
	object_event 1, 3, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, .YoungsterScript, -1 ; TEXT_BIKESHOP_YOUNGSTER

.ClerkScript:
	faceplayer
	opentext
	checkevent EVENT_GOT_BICYCLE
	iftrue_jumpopenedtext .HowDoYouLikeItText
	checkkeyitem BIKE_VOUCHER
	iftruefwd .Voucher
	writetext .WelcomeText
	promptbutton
	writetext .DoYouWantItText
	loadmenu .BikeMenu
	verticalmenu
	closewindow
	ifnotequal 1, .ComeAgain
	writetext .CantAffordText
	promptbutton
.ComeAgain:
	jumpthisopenedtext

	text "Come back again"
	line "sometime!"
	done

.Voucher:
	writetext .VoucherText
	promptbutton
	takekeyitem BIKE_VOUCHER
	givekeyitem BICYCLE
	setevent EVENT_GOT_BICYCLE
	writetext .ExchangedText
	playsound SFX_KEY_ITEM
	waitsfx
	waitendtext

.BikeMenu:
	db MENU_BACKUP_TILES
	menu_coords 0, 0, 19, 5
	dw .BikeMenuData
	db 1 ; default option

.BikeMenuData:
	db STATICMENU_CURSOR ; flags
	db 2 ; items
	db "BICYCLE ¥1000000@"
	db "CANCEL@"

.WelcomeText:
	text "Hi! Welcome to"
	line "our BIKE SHOP."

	para "Have we got just"
	line "the BIKE for you!"
	done

.DoYouWantItText:
	text "It's a cool BIKE!"
	line "Do you want it?"
	done

.CantAffordText:
	text "Sorry! You can't"
	line "afford it!"
	done

.VoucherText:
	text "Oh, that's..."

	para "A BIKE VOUCHER!"

	para "OK! Here you go!"
	done

.ExchangedText:
	text "<PLAYER> exchanged"
	line "the BIKE VOUCHER"
	cont "for a BICYCLE."
	done

.HowDoYouLikeItText:
	text "How do you like"
	line "your new BICYCLE?"

	para "You can take it"
	line "on CYCLING ROAD"
	cont "and in caves!"
	done

.MiddleAgedWomanText:
	text "A plain city BIKE"
	line "is good enough"
	cont "for me!"
	para "You can't put a"
	line "shopping basket"
	cont "on an MTB!"
	done

.YoungsterBeforeText:
	text "These BIKEs are"
	line "cool, but they're"
	cont "way expensive!"
	done

.YoungsterAfterText:
	text "Wow. Your BIKE is"
	line "really cool!"
	done

.YoungsterScript:
	checkevent EVENT_GOT_BICYCLE
	iftrue_jumptextfaceplayer .YoungsterAfterText
	jumptextfaceplayer .YoungsterBeforeText

.NewBicycleText:
	text "A shiny new"
	line "BICYCLE!"
	done
