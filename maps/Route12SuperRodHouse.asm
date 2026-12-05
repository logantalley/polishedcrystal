Route12SuperRodHouse_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  2,  7, ROUTE_12, 4
	warp_event  3,  7, ROUTE_12, 4

	def_coord_events

	def_bg_events

	def_object_events
	object_event  2,  4, SPRITE_FISHING_GURU, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, Route12SuperRodHouseFishingGuruScript, -1

	object_const_def
	const ROUTE12SUPERRODHOUSE_FISHING_GURU

Route12SuperRodHouseFishingGuruScript:
	checkkeyitem SUPER_ROD
	iftrue_jumptextfaceplayer Route12SuperRodHouseFishingGuruTryFishingText
	faceplayer
	opentext
	writetext Route12SuperRodHouseFishingGuruDoYouLikeToFishText
	yesorno
	iffalse_jumpopenedtext Route12SuperRodHouseFishingGuruThatsDisappointingText
	writetext Route12SuperRodHouseFishingGuruReceivedSuperRodText
	verbosegivekeyitem SUPER_ROD
	jumpopenedtext Route12SuperRodHouseFishingGuruFishingWayOfLifeText

Route12SuperRodHouseFishingGuruDoYouLikeToFishText:
	text "I'm the Fishing"
	line "Guru's brother!"

	para "I simply Looove"
	line "fishing!"

	para "Do you like to"
	line "fish?"
	done

Route12SuperRodHouseFishingGuruReceivedSuperRodText:
	text "Grand! I like"
	line "your style!"

	para "Take this and"
	line "fish, young one!"
	prompt

Route12SuperRodHouseFishingGuruFishingWayOfLifeText:
	text "Fishing is a way"
	line "of life!"

	para "From the seas to"
	line "rivers, go out"
	cont "and land the big"
	cont "one!"
	done

Route12SuperRodHouseFishingGuruThatsDisappointingText:
	text "Oh... That's so"
	line "disappointing..."
	done

Route12SuperRodHouseFishingGuruTryFishingText:
	text "Hello there,"
	line "<PLAYER>!"

	para "Use the Super Rod"
	line "in any water!"
	cont "You can catch"
	cont "different kinds"
	cont "of #mon."

	para "Try fishing"
	line "wherever you can!"
	done
