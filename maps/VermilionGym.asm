VermilionGym_MapScriptHeader:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_NEWMAP, VermilionGymTrashCansCallback
	callback MAPCALLBACK_TILES, VermilionGymDoorCallback

	def_warp_events
	warp_event  4, 17, VERMILION_CITY, 4
	warp_event  5, 17, VERMILION_CITY, 4

	def_coord_events

	def_bg_events
	bg_event  3, 14, BGEVENT_READ, VermilionGymStatue
	bg_event  6, 14, BGEVENT_READ, VermilionGymStatue
	bg_event  6,  1, BGEVENT_JUMPSTD, trashcan
	bg_event  1,  7, BGEVENT_READ, VermilionGymTrashCan0
	bg_event  1,  9, BGEVENT_READ, VermilionGymTrashCan1
	bg_event  1, 11, BGEVENT_READ, VermilionGymTrashCan2
	bg_event  3,  7, BGEVENT_READ, VermilionGymTrashCan3
	bg_event  3,  9, BGEVENT_READ, VermilionGymTrashCan4
	bg_event  3, 11, BGEVENT_READ, VermilionGymTrashCan5
	bg_event  5,  7, BGEVENT_READ, VermilionGymTrashCan6
	bg_event  5,  9, BGEVENT_READ, VermilionGymTrashCan7
	bg_event  5, 11, BGEVENT_READ, VermilionGymTrashCan8
	bg_event  7,  7, BGEVENT_READ, VermilionGymTrashCan9
	bg_event  7,  9, BGEVENT_READ, VermilionGymTrashCan10
	bg_event  7, 11, BGEVENT_READ, VermilionGymTrashCan11
	bg_event  9,  7, BGEVENT_READ, VermilionGymTrashCan12
	bg_event  9,  9, BGEVENT_READ, VermilionGymTrashCan13
	bg_event  9, 11, BGEVENT_READ, VermilionGymTrashCan14

	def_object_events
	object_event  5,  1, SPRITE_ROCKER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, VermilionGymLTSurgeScript, -1 ; trainer LT_SURGE, 1
	object_event  9,  6, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerVermilionGymGentleman, -1
	object_event  3,  8, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, GenericTrainerVermilionGymSuperNerd, -1
	object_event  0, 10, SPRITE_SAILOR, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerVermilionGymSailor, -1
	object_event  4, 14, SPRITE_GYM_GUY, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, VermilionGymGymGuideScript, -1

	object_const_def
	const VERMILIONGYM_LT_SURGE
	const VERMILIONGYM_GENTLEMAN
	const VERMILIONGYM_SUPER_NERD
	const VERMILIONGYM_SAILOR
	const VERMILIONGYM_GYM_GUIDE

VermilionGymTrashCansCallback:
; Yellow samples the first can when Vermilion City loads; the cans live in
; WRAM, so sample on entering the gym and start the locks over.
	checkevent EVENT_2ND_LOCK_OPENED
	iftruefwd .done
	clearevent EVENT_1ST_LOCK_OPENED
	callasm VermilionGymSampleFirstTrashCan
.done
	endcallback

VermilionGymDoorCallback:
	checkevent EVENT_2ND_LOCK_OPENED
	iftruefwd .open
	changeblock 4, 4, $24 ; double door
.open
	endcallback

VermilionGymLTSurgeScript:
	faceplayer
	opentext
	checkevent EVENT_BEAT_LT_SURGE
	iftruefwd .FightDone
	writetext VermilionGymLTSurgePreBattleText
	waitbutton
	closetext
	winlosstext VermilionGymLTSurgeReceivedThunderBadgeText, 0
	loadtrainer LT_SURGE, 1
	startbattle
	reloadmapafterbattle
	setevent EVENT_BEAT_LT_SURGE
	setevent EVENT_BEAT_VERMILION_GYM_TRAINER_0
	setevent EVENT_BEAT_VERMILION_GYM_TRAINER_1
	setevent EVENT_BEAT_VERMILION_GYM_TRAINER_2
	opentext
	givebadge THUNDERBADGE
.FightDone:
	checkevent EVENT_GOT_TM24
	iftrue_jumpopenedtext VermilionGymLTSurgePostBattleAdviceText
	writetext VermilionGymLTSurgeThunderBadgeInfoText
	promptbutton
	verbosegivetmhm TM_THUNDERBOLT
	setevent EVENT_GOT_TM24
	jumpopenedtext TM24ExplanationText

VermilionGymGymGuideScript:
	checkevent EVENT_BEAT_LT_SURGE
	iftrue_jumptextfaceplayer VermilionGymGymGuideBeatLTSurgeText
	jumptextfaceplayer VermilionGymGymGuideChampInMakingText

VermilionGymStatue:
	gettrainername LT_SURGE, 1, STRING_BUFFER_4
	checkflag ENGINE_THUNDERBADGE
	iftruefwd .Beaten
	jumpstd gymstatue1
.Beaten:
	jumpstd gymstatue2

VermilionGymTrashCan0:
	setval 0
	sjumpfwd VermilionGymTrashCanScript

VermilionGymTrashCan1:
	setval 1
	sjumpfwd VermilionGymTrashCanScript

VermilionGymTrashCan2:
	setval 2
	sjumpfwd VermilionGymTrashCanScript

VermilionGymTrashCan3:
	setval 3
	sjumpfwd VermilionGymTrashCanScript

VermilionGymTrashCan4:
	setval 4
	sjumpfwd VermilionGymTrashCanScript

VermilionGymTrashCan5:
	setval 5
	sjumpfwd VermilionGymTrashCanScript

VermilionGymTrashCan6:
	setval 6
	sjumpfwd VermilionGymTrashCanScript

VermilionGymTrashCan7:
	setval 7
	sjumpfwd VermilionGymTrashCanScript

VermilionGymTrashCan8:
	setval 8
	sjumpfwd VermilionGymTrashCanScript

VermilionGymTrashCan9:
	setval 9
	sjumpfwd VermilionGymTrashCanScript

VermilionGymTrashCan10:
	setval 10
	sjumpfwd VermilionGymTrashCanScript

VermilionGymTrashCan11:
	setval 11
	sjumpfwd VermilionGymTrashCanScript

VermilionGymTrashCan12:
	setval 12
	sjumpfwd VermilionGymTrashCanScript

VermilionGymTrashCan13:
	setval 13
	sjumpfwd VermilionGymTrashCanScript

VermilionGymTrashCan14:
	setval 14
	sjumpfwd VermilionGymTrashCanScript

VermilionGymTrashCanScript:
	callasm VermilionGymCheckTrashCan
	ifequalfwd 1, .FirstLock
	ifequalfwd 2, .SecondLock
	ifequalfwd 3, .Reset
	jumptext VermilionGymTrashText

.FirstLock:
	opentext
	writetext VermilionGymFoundSwitchText
	playsound SFX_PUSH_BUTTON
	waitsfx
	writetext VermilionGymFirstLockText
	waitendtext

.SecondLock:
	opentext
	writetext VermilionGymFoundSwitchText2
	playsound SFX_PUSH_BUTTON
	waitsfx
	writetext VermilionGymSecondLockText
	waitbutton
	closetext
	playsound SFX_ENTER_DOOR
	changeblock 4, 4, $05
	refreshmap
	waitsfx
	end

.Reset:
	opentext
	writetext VermilionGymTrashFailText
	playsound SFX_WRONG
	waitsfx
	waitendtext

VermilionGymTrashText:
	text "Nope, there's"
	line "only trash here."
	done

VermilionGymFoundSwitchText:
	text "Hey! There's a"
	line "switch under the"
	cont "trash!"
	cont "Turn it on!"
	done

VermilionGymFirstLockText:
	text "The 1st electric"
	line "lock opened!"
	done

VermilionGymFoundSwitchText2:
	text "Hey! There's"
	line "another switch"
	cont "under the trash!"
	cont "Turn it on!"
	done

VermilionGymSecondLockText:
	text "The 2nd electric"
	line "lock opened!"

	para "The motorized door"
	line "opened!"
	done

VermilionGymTrashFailText:
	text "Nope! There's"
	line "only trash here."
	cont "Hey! The electric"
	cont "locks were reset!"
	done

GenericTrainerVermilionGymGentleman:
	generictrainer GENTLEMAN, GREGORY, EVENT_BEAT_VERMILION_GYM_TRAINER_0, .SeenText, .BeatenText

	text "The door won't"
	line "open?"

	para "Lt.Surge always"
	line "was cautious!"
	done

.SeenText:
	text "When I was in the"
	line "Army, Lt.Surge"
	cont "was my strict Co!"
	done

.BeatenText:
	text "Stop!"
	line "You're very good!"
	done

GenericTrainerVermilionGymSuperNerd:
	generictrainer GUITARISTM, VINCENT, EVENT_BEAT_VERMILION_GYM_TRAINER_1, .SeenText, .BeatenText

	text "OK, I'll talk!"

	para "Lt.Surge said he"
	line "hid door switches"
	cont "inside something!"
	done

.SeenText:
	text "I'm a lightweight,"
	line "but I'm good with"
	cont "electricity!"
	done

.BeatenText:
	text "Fried!"
	done

GenericTrainerVermilionGymSailor:
	generictrainer SAILOR, SAILOR_OWEN, EVENT_BEAT_VERMILION_GYM_TRAINER_2, .SeenText, .BeatenText

	text "Lt.Surge set up"
	line "double locks!"
	cont "Here's a hint!"

	para "When you open the"
	line "1st lock, the 2nd"
	cont "lock is right"
	cont "next to it!"
	done

.SeenText:
	text "This is no place"
	line "for kids!"
	done

.BeatenText:
	text "Wow!"
	line "Surprised me!"
	done

VermilionGymLTSurgePreBattleText:
	text "Ten-hut! Welcome"
	line "to Vermilion Gym!"

	para "Will you look at"
	line "that, a pint-size"
	cont "challenger!"

	para "Hahaha! You've got"
	line "big and brassy"
	cont "nerves to take me"
	cont "on with your puny"
	cont "power!"

	para "A #mon battle"
	line "is war! I'll show"
	cont "you, civilian!"

	para "I'll shock you"
	line "into surrender!"
	done

VermilionGymGymGuideChampInMakingText:
	text "Yo! Champ in"
	line "making!"

	para "Lt.Surge has a"
	line "nickname. People"
	cont "refer to him as"
	cont "the Lightning"
	cont "American!"

	para "He's an expert on"
	line "electric #mon!"

	para "Birds and water"
	line "#mon are at"
	cont "risk! Beware of"
	cont "paralysis too!"

	para "Lt.Surge is very"
	line "cautious!"

	para "You'll have to"
	line "break a code to"
	cont "get to him!"
	done

VermilionGymLTSurgePostBattleAdviceText:
	text "A little word of"
	line "advice, kid!"

	para "Electricity is"
	line "sure powerful!"

	para "But, it's useless"
	line "against ground-"
	cont "type #mon!"
	done

VermilionGymLTSurgeThunderBadgeInfoText:
	text "The Thunderbadge"
	line "cranks up your"
	cont "#mon's Speed!"

	para "It also lets your"
	line "#mon Fly any-"
	cont "time, kid!"

	para "You're special,"
	line "kid! Take this!"
	done

TM24ExplanationText:
	text "TM24 contains"
	line "Thunderbolt!"

	para "Teach it to an"
	line "electric #mon!"
	done

VermilionGymLTSurgeReceivedThunderBadgeText:
	text "Whoa!"

	para "You're the real"
	line "deal, kid!"

	para "Fine then, take"
	line "the Thunderbadge!"
	done

VermilionGymGymGuideBeatLTSurgeText:
	text "Whew! That match"
	line "was electric!"
	done
