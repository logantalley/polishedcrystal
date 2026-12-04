; yellow-import: generated sha1 df5f9ee7d9be9b575892f5b54d1b0b2a821ce940 (edit freely; any edit keeps --apply from overwriting it)
; TODO(yellow): scripted — 1 item(s); see utils/yellow/README.md
VermilionOldRodHouse_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  2,  7, VERMILION_CITY, 9
	warp_event  3,  7, VERMILION_CITY, 9

	def_coord_events

	def_bg_events

	def_object_events
	object_event  2,  4, SPRITE_FISHING_GURU, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, VermilionOldRodHouseFishingGuruDoYouLikeToFishText, -1

	object_const_def
	const VERMILIONOLDRODHOUSE_FISHING_GURU

VermilionOldRodHouseFishingGuruDoYouLikeToFishText:
	text "I'm the Fishing"
	line "Guru!"

	para "I simply Looove"
	line "fishing!"

	para "Do you like to"
	line "fish?"
	done

VermilionOldRodHouseFishingGuruTakeThisText:
	; TODO(yellow): text_ram wStringBuffer -> wStringBuffer1 (verify)
	text "Grand! I like"
	line "your style!"

	para "Take this and"
	line "fish, young one!"

	para "<PLAYER> received"
	line "an @"
	text_ram wStringBuffer1
	text "!@"
	text_end

VermilionOldRodHouseFishingGuruFishingIsAWayOfLifeText:
	text ""

	para "Fishing is a way"
	line "of life!"

	para "From the seas to"
	line "rivers, go out"
	cont "and land the big"
	cont "one, young one!"
	done

VermilionOldRodHouseFishingGuruThatsSoDisappointingText:
	text "Oh... That's so"
	line "disappointing..."
	done

VermilionOldRodHouseFishingGuruHowAreTheFishBitingText:
	text "Hello there,"
	line "<PLAYER>!"

	para "How are the fish"
	line "biting?"
	done

VermilionOldRodHouseFishingGuruNoRoomText:
	text "Oh no!"

	para "You have no room"
	line "for my gift!"
	done
