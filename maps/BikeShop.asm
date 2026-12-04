; yellow-import: generated sha1 50970167fa0a899c1b82a08d17e6285ef6fb5b1e (edit freely; any edit keeps --apply from overwriting it)
; TODO(yellow): scripted — 8 item(s); see utils/yellow/README.md
BikeShop_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  2,  7, CERULEAN_CITY, 5
	warp_event  3,  7, CERULEAN_CITY, 5

	def_coord_events

	def_bg_events
	bg_event  1,  0, BGEVENT_READ, BikeShopHiddenPrintNewBikeTextScript
	bg_event  2,  1, BGEVENT_READ, BikeShopHiddenPrintNewBikeText_2Script
	bg_event  1,  2, BGEVENT_READ, BikeShopHiddenPrintNewBikeText_3Script
	bg_event  3,  2, BGEVENT_READ, BikeShopHiddenPrintNewBikeText_4Script
	bg_event  0,  4, BGEVENT_READ, BikeShopHiddenPrintNewBikeText_5Script
	bg_event  1,  5, BGEVENT_READ, BikeShopHiddenPrintNewBikeText_6Script

	def_object_events
	object_event  6,  2, SPRITE_CLERK, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, BikeShopClerkTodoText, -1
	object_event  5,  6, SPRITE_MATRON, SPRITEMOVEDATA_WALK_UP_DOWN, 1, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, BikeShopMiddleAgedWomanText, -1
	object_event  1,  3, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, BikeShopYoungsterTheseBikesAreExpensiveText, -1

	object_const_def
	const BIKESHOP_CLERK
	const BIKESHOP_MIDDLE_AGED_WOMAN
	const BIKESHOP_YOUNGSTER

BikeShopHiddenPrintNewBikeTextScript:
; TODO(yellow): hidden event PrintNewBikeText, ANY_FACING
	end

BikeShopHiddenPrintNewBikeText_2Script:
; TODO(yellow): hidden event PrintNewBikeText, ANY_FACING
	end

BikeShopHiddenPrintNewBikeText_3Script:
; TODO(yellow): hidden event PrintNewBikeText, ANY_FACING
	end

BikeShopHiddenPrintNewBikeText_4Script:
; TODO(yellow): hidden event PrintNewBikeText, ANY_FACING
	end

BikeShopHiddenPrintNewBikeText_5Script:
; TODO(yellow): hidden event PrintNewBikeText, ANY_FACING
	end

BikeShopHiddenPrintNewBikeText_6Script:
; TODO(yellow): hidden event PrintNewBikeText, ANY_FACING
	end

BikeShopClerkTodoText:
	; TODO(yellow): placeholder; checks EVENT_GOT_BICYCLE; text BikeShopClerkHowDoYouLikeYourBicycleText; jp .Done; checks bag for ?; text BikeShopClerkOhThatsAVoucherText; gives BICYCLE, 1; farcall RemoveItemByID; sets EVENT_GOT_BICYCLE; text BikeShop…
	text "…"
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
	text "These BIKEs are"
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
