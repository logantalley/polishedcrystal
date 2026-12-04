; yellow-import: generated sha1 b95860d40bb5993dffea7ec7cb6e4f5b9a9f60fc (edit freely; any edit keeps --apply from overwriting it)
; TODO(yellow): scripted — 9 item(s); see utils/yellow/README.md
ViridianCity_MapScriptHeader:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_NEWMAP, ViridianCityFlyPoint

	def_warp_events
	warp_event 23, 25, VIRIDIAN_POKECENTER, 1
	warp_event 29, 19, VIRIDIAN_MART, 1
	warp_event 21, 15, VIRIDIAN_SCHOOL_HOUSE, 1
	warp_event 21,  9, VIRIDIAN_NICKNAME_HOUSE, 1
	warp_event 32,  7, VIRIDIAN_GYM, 1

	def_coord_events

	def_bg_events
	bg_event 17, 17, BGEVENT_JUMPTEXT, ViridianCitySignText
	bg_event 19,  1, BGEVENT_JUMPTEXT, ViridianCityTrainerTips1Text
	bg_event 21, 29, BGEVENT_JUMPTEXT, ViridianCityTrainerTips2Text
	bg_event 30, 19, BGEVENT_JUMPSTD, martsign
	bg_event 24, 25, BGEVENT_JUMPSTD, pokecentersign
	bg_event 27,  7, BGEVENT_JUMPTEXT, ViridianCityGymSignText
	bg_event 14,  4, BGEVENT_ITEM + POTION, EVENT_VIRIDIAN_CITY_HIDDEN_POTION

	def_object_events
	object_event 13, 20, SPRITE_YOUNGSTER, SPRITEMOVEDATA_WANDER, 1, 1, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, ViridianCityYoungster1Text, -1
	object_event 30,  8, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, ViridianCityGambler1GymAlwaysClosedText, -1
	object_event 30, 25, SPRITE_YOUNGSTER, SPRITEMOVEDATA_WANDER, 1, 1, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, ViridianCityYoungster2YouWantToKnowAboutText, -1
	object_event 17,  9, SPRITE_LASS, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, ViridianCityGirlHasntHadHisCoffeeYetText, -1
	object_event 18,  9, SPRITE_GRAMPS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, ViridianCityOldManSleepyPrivatePropertyText, EVENT_TOGGLE_LYING_OLD_MAN
	object_event  6, 23, SPRITE_FISHER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, ViridianCityFisherYouCanHaveThisText, -1
	object_event 17,  5, SPRITE_GENTLEMAN, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 1, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, ViridianCityOldManWantMeToShowYouAgainText, EVENT_TOGGLE_OLD_MAN_1
	object_event 18,  9, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, ViridianCityOldManHadMyCoffeeNowText, EVENT_TOGGLE_OLD_MAN_2

	object_const_def
	const VIRIDIANCITY_YOUNGSTER1
	const VIRIDIANCITY_GAMBLER1
	const VIRIDIANCITY_YOUNGSTER2
	const VIRIDIANCITY_GIRL
	const VIRIDIANCITY_OLD_MAN_SLEEPY
	const VIRIDIANCITY_FISHER
	const VIRIDIANCITY_OLD_MAN
	const VIRIDIANCITY_OLD_MAN2

ViridianCityFlyPoint:
	setflag ENGINE_FLYPOINT_VIRIDIAN
	endcallback

ViridianCityYoungster1Text:
	text "Those # BALLs"
	line "at your waist!"
	cont "You have #mon!"

	para "It's great that"
	line "you can carry and"
	cont "use #mon any-"
	cont "time, anywhere!"
	done

ViridianCityGambler1GymAlwaysClosedText:
	text "This #mon Gym"
	line "is always closed."

	para "I wonder who the"
	line "Leader is?"
	done

ViridianCityYoungster2YouWantToKnowAboutText:
	text "You want to know"
	line "about the 2 kinds"
	cont "of caterpillar"
	cont "#mon?"
	done

ViridianCityGirlHasntHadHisCoffeeYetText:
	text "Oh Grandpa! Don't"
	line "be so mean!"
	cont "He hasn't had his"
	cont "coffee yet."
	done

ViridianCityOldManSleepyPrivatePropertyText:
	text "You can't go"
	line "through here!"

	para "This is private"
	line "property!"
	done

ViridianCityFisherYouCanHaveThisText:
	text "Yawn!"
	line "I must have dozed"
	cont "off in the sun."

	para "I had this dream"
	line "about a Drowzee"
	cont "eating my dream."
	cont "What's this?"
	cont "Where did this TM"
	cont "come from?"

	para "This is spooky!"
	line "Here, you can"
	cont "have this TM."
	prompt

ViridianCityOldManWantMeToShowYouAgainText:
	text "Hmm? You want me"
	line "to show you how"
	cont "to catch #mon"
	cont "again?"
	done

ViridianCityOldManHadMyCoffeeNowText:
	text "Ahh, I've had my"
	line "coffee now and I"
	cont "feel great!"

	para "Sure, you can go"
	line "through!"

	para "I'm sorry I was"
	line "so rude to you!"

	para "I see you're using"
	line "a #Dex."

	para "I'll show you how"
	line "to catch #mon"
	cont "as my apology."
	done

ViridianCitySignText:
	text "Viridian City "
	line "The Eternally"
	cont "Green Paradise"
	done

ViridianCityTrainerTips1Text:
	text "Trainer Tips"

	para "Catch #mon"
	line "and expand your"
	cont "collection!"

	para "The more you have,"
	line "the easier it is"
	cont "to fight!"
	done

ViridianCityTrainerTips2Text:
	text "Trainer Tips"

	para "The battle moves"
	line "of #mon are"
	cont "limited by their"
	cont "Power POINTs, PP."

	para "To replenish PP,"
	line "rest your tired"
	cont "#mon at a"
	cont "#mon Center!"
	done

ViridianCityGymSignText:
	text "Viridian City"
	line "#mon Gym"
	done

ViridianCityOldManYouNeedToWeakenTheTargetText:
	text "First, you need"
	line "to weaken the"
	cont "target #mon."
	done

ViridianCityOldManLosingMyTouchText:
	text "That didn't work!"
	line "I must be losing"
	cont "my touch."

	para "I've run out of"
	line "# BALLs too."

	para "I have to get some"
	line "at #mon Mart."
	done

ViridianCityGambler1GymLeaderReturnedText:
	text "Viridian Gym's"
	line "Leader returned!"
	done

ViridianCityYoungster2OkThenText:
	text "Oh, OK then!"
	done

ViridianCityYoungster2CaterpieAndWeedleDescriptionText:
	text "Caterpie has no"
	line "poison, but"
	cont "Weedle does."

	para "Watch out for its"
	line "Poison Sting!"
	done

ViridianCityGirlWhenIGoShopText:
	text "When I go shop in"
	line "Pewter City, I"
	cont "have to take the"
	cont "winding trail in"
	cont "Viridian Forest."
	done

ViridianCityFisherReceivedTM42Text:
	text "<PLAYER> received"
	line "TM42!@"
	text_end

ViridianCityFisherTM42ExplanationText:
	text "TM42 contains"
	line "Dream Eater..."
	cont "...Snore..."
	done

ViridianCityFisherTM42NoRoomText:
	text "You have too much"
	line "stuff already."
	done

ViridianCityOldManWatchCloselyText:
	text "Dandy! Watch what"
	line "I do closely now!"
	done

ViridianCityOldManNotGoodEnoughForYouText:
	text "Oh... I'm not good"
	line "enough for you."
	done

ViridianCityGymLockedText:
	text "The Gym's doors"
	line "are locked..."
	done
