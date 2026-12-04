; yellow-import: generated sha1 942a3eb8d1f95700a0241223a383522f709356cf (edit freely; any edit keeps --apply from overwriting it)
; TODO(yellow): scripted — 1 item(s); see utils/yellow/README.md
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
	object_event  5,  3, SPRITE_FISHING_GURU, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, FuchsiaGoodRodHouseFishingGuruText, -1

	object_const_def
	const FUCHSIAGOODRODHOUSE_FISHING_GURU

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
	; TODO(yellow): text_ram wStringBuffer -> wStringBuffer1 (verify)
	text "Grand! I like"
	line "your style!"

	para "Take this and"
	line "fish, young one!"

	para "<PLAYER> received"
	line "a @"
	text_ram wStringBuffer1
	text "!@"
	text_end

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

FuchsiaGoodRodHouseFishingGuruNoRoomText:
	text "Oh no!"

	para "You have no room"
	line "for my gift!"
	done
