VermilionOldRodHouse_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  2,  7, VERMILION_CITY, 9
	warp_event  3,  7, VERMILION_CITY, 9

	def_coord_events

	def_bg_events

	def_object_events
	object_event  2,  4, SPRITE_FISHING_GURU, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, VermilionOldRodHouseFishingGuruScript, -1

	object_const_def
	const VERMILIONOLDRODHOUSE_FISHING_GURU

VermilionOldRodHouseFishingGuruScript:
	faceplayer
	opentext
	; Yellow: BIT_GOT_OLD_ROD; the Old Rod is a key item here
	checkkeyitem OLD_ROD
	iftrue_jumpopenedtext VermilionOldRodHouseFishingGuruHowAreTheFishBitingText
	writetext VermilionOldRodHouseFishingGuruDoYouLikeToFishText
	yesorno
	iffalse_jumpopenedtext VermilionOldRodHouseFishingGuruThatsSoDisappointingText
	givekeyitem OLD_ROD
	writetext VermilionOldRodHouseFishingGuruTakeThisText
	playsound SFX_KEY_ITEM
	waitsfx
	promptbutton
	jumpopenedtext VermilionOldRodHouseFishingGuruFishingIsAWayOfLifeText

VermilionOldRodHouseFishingGuruDoYouLikeToFishText:
	text "I'm the Fishing"
	line "Guru!"

	para "I simply Looove"
	line "fishing!"

	para "Do you like to"
	line "fish?"
	done

VermilionOldRodHouseFishingGuruTakeThisText:
	text "Grand! I like"
	line "your style!"

	para "Take this and"
	line "fish, young one!"

	para "<PLAYER> received"
	line "an Old Rod!@"
	text_end

VermilionOldRodHouseFishingGuruFishingIsAWayOfLifeText:
	text "Fishing is a way"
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
