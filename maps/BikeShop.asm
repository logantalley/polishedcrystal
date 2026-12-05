BikeShop_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  2,  7, CERULEAN_CITY, 5
	warp_event  3,  7, CERULEAN_CITY, 5

	def_coord_events

	def_bg_events
	bg_event  1,  0, BGEVENT_JUMPTEXT, BikeShopNewBicycleText
	bg_event  2,  1, BGEVENT_JUMPTEXT, BikeShopNewBicycleText
	bg_event  1,  2, BGEVENT_JUMPTEXT, BikeShopNewBicycleText
	bg_event  3,  2, BGEVENT_JUMPTEXT, BikeShopNewBicycleText
	bg_event  0,  4, BGEVENT_JUMPTEXT, BikeShopNewBicycleText
	bg_event  1,  5, BGEVENT_JUMPTEXT, BikeShopNewBicycleText

	def_object_events
	object_event  6,  2, SPRITE_CLERK, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, BikeShopClerkScript, -1
	object_event  5,  6, SPRITE_MATRON, SPRITEMOVEDATA_WALK_UP_DOWN, 1, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, BikeShopMiddleAgedWomanText, -1
	object_event  1,  3, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, BikeShopYoungsterScript, -1

	object_const_def
	const BIKESHOP_CLERK
	const BIKESHOP_MIDDLE_AGED_WOMAN
	const BIKESHOP_YOUNGSTER

BikeShopClerkScript:
	faceplayer
	opentext
	checkevent EVENT_GOT_BICYCLE
	iftrue_jumpopenedtext BikeShopClerkHowDoYouLikeYourBicycleText
	checkkeyitem BIKE_VOUCHER
	iftruefwd .Voucher
	writetext BikeShopClerkWelcomeText
	loadmenu .MenuHeader
	writetext BikeShopClerkDoYouLikeItText
	verticalmenu
	closewindow
	ifnotequal 1, .Cancel
	writetext BikeShopCantAffordText
.Cancel:
	jumpopenedtext BikeShopComeAgainText

.Voucher:
	writetext BikeShopClerkOhThatsAVoucherText
	takekeyitem BIKE_VOUCHER
	givekeyitem BICYCLE
	setevent EVENT_GOT_BICYCLE
	writetext BikeShopExchangedVoucherText
	playsound SFX_KEY_ITEM
	waitsfx
	waitendtext

.MenuHeader:
	db MENU_BACKUP_TILES
	menu_coords 0, 0, 15, 5
	dw .MenuData
	db 1 ; default option

.MenuData:
	db STATICMENU_CURSOR
	db 2 ; items
	db "Bicycle ¥1000000@"
	db "Cancel@"

BikeShopYoungsterScript:
	checkevent EVENT_GOT_BICYCLE
	iftrue_jumptextfaceplayer BikeShopYoungsterCoolBikeText
	jumptextfaceplayer BikeShopYoungsterTheseBikesAreExpensiveText

BikeShopNewBicycleText:
	text "A shiny new"
	line "Bicycle!"
	done

BikeShopMiddleAgedWomanText:
	text "A plain city Bike"
	line "is good enough"
	cont "for me!"

	para "You can't put a"
	line "shopping basket"
	cont "on an Mtb!"
	done

BikeShopYoungsterTheseBikesAreExpensiveText:
	text "These Bikes are"
	line "cool, but they're"
	cont "way expensive!"
	done

BikeShopClerkWelcomeText:
	text "Hi! Welcome to"
	line "our Bike Shop."

	para "Have we got just"
	line "the Bike for you!"
	prompt

BikeShopClerkDoYouLikeItText:
	text "It's a cool Bike!"
	line "Do you want it?"
	done

BikeShopCantAffordText:
	text "Sorry! You can't"
	line "afford it!"
	prompt

BikeShopClerkOhThatsAVoucherText:
	text "Oh, that's..."

	para "A Bike Voucher!"

	para "OK! Here you go!"
	prompt

BikeShopExchangedVoucherText:
	text "<PLAYER> exchanged"
	line "the Bike Voucher"
	cont "for a Bicycle.@"
	text_end

BikeShopComeAgainText:
	text "Come back again"
	line "sometime!"
	done

BikeShopClerkHowDoYouLikeYourBicycleText:
	text "How do you like"
	line "your new Bicycle?"

	para "You can take it"
	line "on Cycling Road"
	cont "and in caves!"
	done

BikeShopBagFullText:
	text "You better make"
	line "room for this!"
	done

BikeShopYoungsterCoolBikeText:
	text "Wow. Your Bike is"
	line "really cool!"
	done
