PokemonFanClub_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  2,  7, VERMILION_CITY, 2
	warp_event  3,  7, VERMILION_CITY, 2

	def_coord_events

	def_bg_events
	bg_event  1,  0, BGEVENT_UP, PokemonFanClubPicture1Script
	bg_event  6,  0, BGEVENT_UP, PokemonFanClubPicture2Script

	def_object_events
	object_event  6,  3, SPRITE_FISHER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, PokemonFanClubClefairyFanScript, -1
	object_event  1,  3, SPRITE_LASS, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, PokemonFanClubSeelFanScript, -1
	pokemon_event  6,  4, CLEFAIRY, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_PINK, PokemonFanClubClefairyText, -1
	pokemon_event  1,  4, SEEL, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_BLUE, PokemonFanClubSeelText, -1
	object_event  3,  1, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, PokemonFanClubChairmanScript, -1
	object_event  5,  1, SPRITE_LINK_RECEPTIONIST, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, PokemonFanClubReceptionistText, -1

	object_const_def
	const POKEMONFANCLUB_CLEFAIRY_FAN
	const POKEMONFANCLUB_SEEL_FAN
	const POKEMONFANCLUB_CLEFAIRY
	const POKEMONFANCLUB_SEEL
	const POKEMONFANCLUB_CHAIRMAN
	const POKEMONFANCLUB_RECEPTIONIST

; Yellow: Pikachu sometimes runs over to the Clefairy; here it shows a heart
; when you talk to the Clefairy's fan (the run is not ported).

PokemonFanClubPicture1Script:
	pokepic RAPIDASH
	waitbutton
	closepokepic
	jumpthistext

	text "My cute Rapidash."
	done

PokemonFanClubPicture2Script:
	pokepic FEAROW
	waitbutton
	closepokepic
	jumpthistext

	text "My beloved Fearow."
	done

PokemonFanClubClefairyFanScript:
	faceplayer
	special CheckPikachuShown
	iffalsefwd .no_pikachu
	showemote EMOTE_HEART, PIKACHU_FOLLOWER_MAPOBJ, 20
	setlasttalked POKEMONFANCLUB_CLEFAIRY_FAN
.no_pikachu
	checkevent EVENT_LEFT_FANCLUB_AFTER_BIKE_VOUCHER
	iftrue_jumptext PokemonFanClubClefairyFanText
	checkevent EVENT_PIKACHU_FAN_BOAST
	iftruefwd .better
	setevent EVENT_SEEL_FAN_BOAST
	jumptext PokemonFanClubClefairyFanNormalText

.better
	clearevent EVENT_PIKACHU_FAN_BOAST
	jumptext PokemonFanClubClefairyFanBetterText

PokemonFanClubSeelFanScript:
	faceplayer
	checkevent EVENT_LEFT_FANCLUB_AFTER_BIKE_VOUCHER
	iftrue_jumptext PokemonFanClubSeelFanText
	checkevent EVENT_SEEL_FAN_BOAST
	iftruefwd .better
	setevent EVENT_PIKACHU_FAN_BOAST
	jumptext PokemonFanClubSeelFanNormalText

.better
	clearevent EVENT_SEEL_FAN_BOAST
	jumptext PokemonFanClubSeelFanBetterText

PokemonFanClubChairmanScript:
	faceplayer
	opentext
	checkevent EVENT_LEFT_FANCLUB_AFTER_BIKE_VOUCHER
	iftruefwd .photo
	checkevent EVENT_GOT_BIKE_VOUCHER
	iftrue_jumpopenedtext PokemonFanClubChairFinalText
	writetext PokemonFanClubChairmanIntroText
	yesorno
	iffalse_jumpopenedtext PokemonFanClubNoStoryText
	writetext PokemonFanClubChairmanStoryText
	givekeyitem BIKE_VOUCHER
	setevent EVENT_GOT_BIKE_VOUCHER
	writetext PokemonFanClubReceivedBikeVoucherText
	playsound SFX_KEY_ITEM
	waitsfx
	promptbutton
	jumpopenedtext PokemonFanClubExplainBikeVoucherText

.photo
	; Yellow prints a photo of a party #mon on the Game Boy Printer
	; (PrintFanClubPortrait). Won't fix: this port has no printer support;
	; a Yes gets Yellow's "won't print this now" line.
	writetext FanClubChairPrintText1
	yesorno
	iffalse_jumpopenedtext FanClubChairPrintText2
	jumpopenedtext FanClubChairPrintText4

PokemonFanClubClefairyFanNormalText:
	text "Won't you admire"
	line "my Clefairy's"
	cont "adorable tail?"
	done

PokemonFanClubSeelFanNormalText:
	text "I just love my"
	line "Seel!"

	para "It squeals when I"
	line "hug it!"
	done

PokemonFanClubClefairyText:
	text "Clefairy: Pippii!"
	done

PokemonFanClubSeelText:
	text "Seel: Kyuoo!"
	done

PokemonFanClubChairmanIntroText:
	text "I chair the"
	line "#mon Fan Club!"

	para "I have more than"
	line "100 #mon. I"
	cont "love them all!"

	para "I'm very fussy"
	line "when it comes to"
	cont "#mon!"

	para "So..."

	para "Did you come to"
	line "hear me brag"
	cont "about my #mon?"
	done

PokemonFanClubReceptionistText:
	text "Our Chairman is"
	line "very vocal about"
	cont "#mon."
	done

PokemonFanClubClefairyFanBetterText:
	text "Humph! My Clefairy"
	line "is twice as cute"
	cont "as that one!"
	done

PokemonFanClubClefairyFanText:
	text "Our Chairman's new"
	line "hobby is taking"
	cont "#mon photos."

	para "He gave me a nice"
	line "Print of my cute"
	cont "Clefairy."
	done

PokemonFanClubSeelFanBetterText:
	text "Oh dear!"

	para "My Seel is far"
	line "more attractive!"
	done

PokemonFanClubSeelFanText:
	text "I'm going to hook"
	line "up the cable to"
	cont "get a photo Print"
	cont "of my Seel!"
	done

PokemonFanClubChairmanStoryText:
	text "Good!"
	line "Then listen up!"

	para "My favorite"
	line "Rapidash..."

	para "It...cute..."
	line "lovely...smart..."
	cont "plus...amazing..."
	cont "you think so?..."
	cont "oh yes...it..."
	cont "stunning..."
	cont "kindly..."
	cont "love it!"

	para "Hug it...when..."
	line "sleeping...warm"
	cont "and cuddly..."
	cont "spectacular..."
	cont "ravishing..."
	cont "...Oops! Look at"
	cont "the time! I kept"
	cont "you too long!"

	para "Thanks for hearing"
	line "me out! I want"
	cont "you to have this!"
	prompt

PokemonFanClubReceivedBikeVoucherText:
	text "<PLAYER> received"
	line "a Bike Voucher!@"
	text_end

PokemonFanClubExplainBikeVoucherText:
	text "Exchange that for"
	line "a Bicycle!"

	para "Don't worry, my"
	line "Fearow will Fly"
	cont "me anywhere!"

	para "So, I don't need a"
	line "Bicycle!"

	para "I hope you like"
	line "cycling!"
	done

PokemonFanClubNoStoryText:
	text "Oh. Come back"
	line "when you want to"
	cont "hear my story!"
	done

PokemonFanClubChairFinalText:
	text "Hello, <PLAYER>!"

	para "Did you come see"
	line "me about my"
	cont "#mon again?"

	para "No? Too bad!"
	done

PokemonFanClubBagFullText:
	text "Make room for"
	line "this!"
	done

FanClubChairPrintText1:
	text "Hi there, <PLAYER>!"
	line "Have you seen my"
	cont "#mon photos?"

	para "I have them framed"
	line "up on that wall."

	para "Ah, I know!"

	para "Would you like me"
	line "to take a photo"
	cont "of your #mon?"
	done

FanClubChairPrintText2:
	text "No? That's really"
	line "disappointing."
	done

FanClubChairPrintText3:
	text "OK, I'm done."
	done

FanClubChairPrintText4:
	text "Maybe we won't"
	line "Print this now."
	done
