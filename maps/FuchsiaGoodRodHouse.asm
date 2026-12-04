FuchsiaGoodRodHouse_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  2,  0, FUCHSIA_CITY, 9
	warp_event  2,  7, FUCHSIA_CITY, 8
	warp_event  3,  7, FUCHSIA_CITY, 8

	def_coord_events

	def_bg_events

	def_object_events
	object_event  5,  3, SPRITE_FISHING_GURU, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, FuchsiaGoodRodHouseFishingGuruScript, -1

	object_const_def
	const FUCHSIAGOODRODHOUSE_FISHING_GURU

FuchsiaGoodRodHouseFishingGuruScript:
	checkkeyitem GOOD_ROD
	iftrue_jumptextfaceplayer FuchsiaGoodRodHouseFishingGuruHowAreTheFishText
	faceplayer
	opentext
	writetext FuchsiaGoodRodHouseFishingGuruText
	yesorno
	iffalse_jumpopenedtext FuchsiaGoodRodHouseFishingGuruThatsSoDisappointingText
	writetext FuchsiaGoodRodHouseFishingGuruReceivedGoodRodText
	verbosegivekeyitem GOOD_ROD
	endtext

FuchsiaGoodRodHouseFishingGuruText:
	text "I'm the Fishing"
	line "Guru's older"
	cont "brother!"

	para "I simply Looove"
	line "fishing!"

	para "Do you like to"
	line "fish?"
	done

FuchsiaGoodRodHouseFishingGuruReceivedGoodRodText:
	text "Grand! I like"
	line "your style!"

	para "Take this and"
	line "fish, young one!"
	prompt

FuchsiaGoodRodHouseFishingGuruThatsSoDisappointingText:
	text "Oh... That's so"
	line "disappointing..."
	done

FuchsiaGoodRodHouseFishingGuruHowAreTheFishText:
	text "Hello there,"
	line "<PLAYER>!"

	para "How are the fish"
	line "biting?"
	done
