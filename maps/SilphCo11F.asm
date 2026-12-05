SilphCo11F_MapScriptHeader:
	def_scene_scripts
	scene_const SCENE_SILPHCO11F_DEFAULT ; Jessie & James and Giovanni pending
	scene_const SCENE_SILPHCO11F_GIOVANNI
	scene_const SCENE_SILPHCO11F_NOOP

	def_callbacks
	callback MAPCALLBACK_TILES, SilphCo11FCardKeyDoorsCallback

	def_warp_events
	warp_event  9,  0, SILPH_CO_10F, 2
	warp_event 13,  0, SILPH_CO_ELEVATOR, 1
	warp_event  5,  5, SILPH_CO_11F, -1
	warp_event  3,  2, SILPH_CO_7F, 4

	def_coord_events
	coord_event  1,  3, SCENE_SILPHCO11F_DEFAULT, SilphCo11FJessieJamesLeftScript
	coord_event  2,  3, SCENE_SILPHCO11F_DEFAULT, SilphCo11FJessieJamesMiddleScript
	coord_event  3,  3, SCENE_SILPHCO11F_DEFAULT, SilphCo11FJessieJamesRightScript
	coord_event  6, 13, SCENE_SILPHCO11F_DEFAULT, SilphCo11FGiovanniBelowScript
	coord_event  7, 12, SCENE_SILPHCO11F_DEFAULT, SilphCo11FGiovanniRightScript
	coord_event  6, 13, SCENE_SILPHCO11F_GIOVANNI, SilphCo11FGiovanniBelowScript
	coord_event  7, 12, SCENE_SILPHCO11F_GIOVANNI, SilphCo11FGiovanniRightScript

	def_bg_events
	bg_event  6, 13, BGEVENT_IFNOTSET, SilphCo11FDoor1Script
	bg_event  7, 13, BGEVENT_IFNOTSET, SilphCo11FDoor1Script
	bg_event 10, 12, BGEVENT_JUMPSTD, pcscript

	def_object_events
	object_event  7,  5, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, SilphCo11FSilphPresidentScript, -1
	object_event 10,  5, SPRITE_BEAUTY, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, SilphCo11FBeautyText, -1
	object_event  6,  9, SPRITE_GIOVANNI, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, SilphCo11FGiovanniScript, EVENT_TOGGLE_SILPH_CO_11F_1
	object_event  2,  8, SPRITE_JAMES, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, SilphCoJessieJamesText2, EVENT_TOGGLE_SILPH_CO_11F_JAMES
	object_event 15,  9, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerSilphCo11FRocket, EVENT_TOGGLE_SILPH_CO_11F_2
	object_event  3,  8, SPRITE_JESSIE, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, SilphCoJessieJamesText2, EVENT_TOGGLE_SILPH_CO_11F_JESSIE

	object_const_def
	const SILPHCO11F_SILPH_PRESIDENT
	const SILPHCO11F_BEAUTY
	const SILPHCO11F_GIOVANNI
	const SILPHCO11F_JAMES
	const SILPHCO11F_ROCKET
	const SILPHCO11F_JESSIE

SilphCo11FCardKeyDoorsCallback:
	checkevent EVENT_SILPH_CO_11_UNLOCKED_DOOR
	iftruefwd .done
	changeblock 6, 12, $20 ; locked door
.done
	endcallback

SilphCo11FDoor1Script:
	dw EVENT_SILPH_CO_11_UNLOCKED_DOOR
	farscall CardKeyDoorScript
	iffalse DoNothingScript
	changeblock 6, 12, $03
	setevent EVENT_SILPH_CO_11_UNLOCKED_DOOR
	refreshmap
	end

SilphCo11FGiovanniScript:
	faceplayer
	jumptext SilphCo11FGiovanniText

; Yellow SilphCo11FEncounterJessieJamesScript: the duo comes up the hallway
; and stops next to the player, depending on the column they are in.
SilphCo11FJessieJamesLeftScript:
	scall SilphCo11FJessieJamesIntroScript
	applymovement SILPHCO11F_JAMES, SilphCo11FJamesLeftMovement
	turnobject SILPHCO11F_JAMES, UP
	applymovement SILPHCO11F_JESSIE, SilphCo11FJessieLeftMovement
	turnobject SILPHCO11F_JESSIE, LEFT
	sjumpfwd SilphCo11FJessieJamesBattleScript

SilphCo11FJessieJamesMiddleScript:
	scall SilphCo11FJessieJamesIntroScript
	applymovement SILPHCO11F_JAMES, SilphCo11FUp4Movement
	turnobject SILPHCO11F_JAMES, UP
	applymovement SILPHCO11F_JESSIE, SilphCo11FUp5Movement
	turnobject SILPHCO11F_JESSIE, LEFT
	sjumpfwd SilphCo11FJessieJamesBattleScript

SilphCo11FJessieJamesRightScript:
	scall SilphCo11FJessieJamesIntroScript
	applymovement SILPHCO11F_JAMES, SilphCo11FUp5Movement
	turnobject SILPHCO11F_JAMES, RIGHT
	applymovement SILPHCO11F_JESSIE, SilphCo11FUp4Movement
	turnobject SILPHCO11F_JESSIE, UP
SilphCo11FJessieJamesBattleScript:
	showtext SilphCoJessieJamesText2
	winlosstext SilphCoJessieJamesText3, 0
	loadtrainer JESSIE_JAMES, JESSIE_JAMES_SILPH
	startbattle
	dontrestartmapmusic
	reloadmapafterbattle
	turnobject SILPHCO11F_JAMES, DOWN
	turnobject SILPHCO11F_JESSIE, DOWN
	playmusic MUSIC_JESSIE_JAMES_ENCOUNTER
	opentext
	writetext SilphCoJessieJamesText4
	pause 64
	closetext
	special FadeOutPalettes
	disappear SILPHCO11F_JAMES
	disappear SILPHCO11F_JESSIE
	pause 3
	special FadeInPalettes
	setevent EVENT_BEAT_SILPH_CO_11F_JESSIE_JAMES
	setevent EVENT_TOGGLE_SILPH_CO_11F_JAMES
	setevent EVENT_TOGGLE_SILPH_CO_11F_JESSIE
	setscene SCENE_SILPHCO11F_GIOVANNI
	playmapmusic
	end

SilphCo11FJessieJamesIntroScript:
	playmusic MUSIC_JESSIE_JAMES_ENCOUNTER
	opentext
	writetext SilphCoJessieJamesText1
	pause 10
	closetext
	turnobject PLAYER, DOWN
	showemote EMOTE_SHOCK, PLAYER, 20
	end

SilphCo11FJamesLeftMovement:
	fast_step_up
	fast_step_up
	fast_step_left
	fast_step_up
	fast_step_up
	step_end

SilphCo11FJessieLeftMovement:
	fast_step_up
	fast_step_up
	fast_step_up
	fast_step_left
	fast_step_up
	fast_step_up
	step_end

SilphCo11FUp5Movement:
	fast_step_up
SilphCo11FUp4Movement:
	fast_step_up
	fast_step_up
	fast_step_up
	fast_step_up
	step_end

; Yellow SilphCo11FBattleGiovanniScript: Giovanni walks down to the door.
SilphCo11FGiovanniBelowScript:
	scall SilphCo11FGiovanniApproachScript
	turnobject PLAYER, UP
	sjumpfwd SilphCo11FGiovanniBattleScript

SilphCo11FGiovanniRightScript:
	scall SilphCo11FGiovanniApproachScript
	turnobject SILPHCO11F_GIOVANNI, RIGHT
	turnobject PLAYER, LEFT
SilphCo11FGiovanniBattleScript:
	winlosstext SilphCo11FGiovanniILostAgainText, 0
	loadtrainer GIOVANNI, GIOVANNI_SILPH
	startbattle
	reloadmapafterbattle
	showtext SilphCo11FGiovanniYouRuinedOurPlansText
	special FadeOutPalettes
	disappear SILPHCO11F_GIOVANNI
	disappear SILPHCO11F_ROCKET
	disappear SILPHCO11F_JAMES
	disappear SILPHCO11F_JESSIE
	scall SilphCo11FTeamRocketLeavesScript
	pause 3
	special FadeInPalettes
	setevent EVENT_BEAT_SILPH_CO_GIOVANNI
	setscene SCENE_SILPHCO11F_NOOP
	end

SilphCo11FGiovanniApproachScript:
	playmusic MUSIC_ROCKET_ENCOUNTER
	showtext SilphCo11FGiovanniText
	applymovement SILPHCO11F_GIOVANNI, SilphCo11FGiovanniMovement
	end

SilphCo11FGiovanniMovement:
	step_down
	step_down
	step_down
	step_end

; Yellow SilphCo11FTeamRocketLeavesScript (engine/events/hidden_objects)
SilphCo11FTeamRocketLeavesScript:
	clearevent EVENT_TOGGLE_SAFFRON_CITY_8
	clearevent EVENT_TOGGLE_SAFFRON_CITY_9
	clearevent EVENT_TOGGLE_SAFFRON_CITY_A
	clearevent EVENT_TOGGLE_SAFFRON_CITY_B
	clearevent EVENT_TOGGLE_SAFFRON_CITY_C
	clearevent EVENT_TOGGLE_SAFFRON_CITY_D
	clearevent EVENT_TOGGLE_SILPH_CO_1F_RECEPTIONIST ; Yellow SilphCo1F_Script
	setevent EVENT_TOGGLE_SAFFRON_CITY_1
	setevent EVENT_TOGGLE_SAFFRON_CITY_2
	setevent EVENT_TOGGLE_SAFFRON_CITY_3
	setevent EVENT_TOGGLE_SAFFRON_CITY_4
	setevent EVENT_TOGGLE_SAFFRON_CITY_5
	setevent EVENT_TOGGLE_SAFFRON_CITY_6
	setevent EVENT_TOGGLE_SAFFRON_CITY_7
	setevent EVENT_TOGGLE_SAFFRON_CITY_E
	setevent EVENT_TOGGLE_SILPH_CO_2F_2
	setevent EVENT_TOGGLE_SILPH_CO_2F_3
	setevent EVENT_TOGGLE_SILPH_CO_2F_4
	setevent EVENT_TOGGLE_SILPH_CO_2F_5
	setevent EVENT_TOGGLE_SILPH_CO_3F_1
	setevent EVENT_TOGGLE_SILPH_CO_3F_2
	setevent EVENT_TOGGLE_SILPH_CO_4F_1
	setevent EVENT_TOGGLE_SILPH_CO_4F_2
	setevent EVENT_TOGGLE_SILPH_CO_4F_3
	setevent EVENT_TOGGLE_SILPH_CO_5F_1
	setevent EVENT_TOGGLE_SILPH_CO_5F_2
	setevent EVENT_TOGGLE_SILPH_CO_5F_3
	setevent EVENT_TOGGLE_SILPH_CO_5F_4
	setevent EVENT_TOGGLE_SILPH_CO_6F_1
	setevent EVENT_TOGGLE_SILPH_CO_6F_2
	setevent EVENT_TOGGLE_SILPH_CO_6F_3
	setevent EVENT_TOGGLE_SILPH_CO_7F_1
	setevent EVENT_TOGGLE_SILPH_CO_7F_2
	setevent EVENT_TOGGLE_SILPH_CO_7F_3
	setevent EVENT_TOGGLE_SILPH_CO_7F_4
	setevent EVENT_TOGGLE_SILPH_CO_8F_1
	setevent EVENT_TOGGLE_SILPH_CO_8F_2
	setevent EVENT_TOGGLE_SILPH_CO_8F_3
	setevent EVENT_TOGGLE_SILPH_CO_9F_1
	setevent EVENT_TOGGLE_SILPH_CO_9F_2
	setevent EVENT_TOGGLE_SILPH_CO_9F_3
	setevent EVENT_TOGGLE_SILPH_CO_10F_1
	setevent EVENT_TOGGLE_SILPH_CO_10F_2
	setevent EVENT_TOGGLE_SILPH_CO_11F_1
	setevent EVENT_TOGGLE_SILPH_CO_11F_JAMES
	setevent EVENT_TOGGLE_SILPH_CO_11F_2
	setevent EVENT_TOGGLE_SILPH_CO_11F_JESSIE
	end

SilphCo11FSilphPresidentScript:
	faceplayer
	opentext
	checkevent EVENT_GOT_MASTER_BALL
	iftrue_jumpopenedtext SilphCo11FSilphPresidentMasterBallDescriptionText
	writetext SilphCo11FSilphPresidentText
	verbosegiveitem MASTER_BALL, iffalse_jumpopenedtext SilphCo11FSilphPresidentNoRoomText
	setevent EVENT_GOT_MASTER_BALL
	jumpopenedtext SilphCo11FSilphPresidentMasterBallDescriptionText

GenericTrainerSilphCo11FRocket:
	generictrainer GRUNTM, SETH, EVENT_BEAT_SILPH_CO_11F_TRAINER_0, .SeenText, .BeatenText

	text "Watch your step,"
	line "my Boss likes his"
	cont "#mon tough!"
	done

.SeenText:
	text "Halt! Do you have"
	line "an appointment"
	cont "with my Boss?"
	done

.BeatenText:
	text "Gaah!"
	line "Demolished!"
	done

SilphCo11FSilphPresidentText:
	text "President: Thank"
	line "you for saving"
	cont "Silph!"

	para "I will never"
	line "forget you saved"
	cont "us in our moment"
	cont "of peril!"

	para "I have to thank"
	line "you in some way!"

	para "Because I am rich,"
	line "I can give you"
	cont "anything!"

	para "Here, maybe this"
	line "will do!"
	done

SilphCo11FBeautyText:
	text "Secretary: Thank"
	line "you for rescuing"
	cont "all of us!"

	para "We admire your"
	line "courage."
	done

SilphCo11FGiovanniText:
	text "Ah, <PLAYER>!"
	line "So we meet again!"

	para "The President and"
	line "I are discussing"
	cont "a vital business"
	cont "proposition."

	para "Keep your nose"
	line "out of grown-up"
	cont "matters..."

	para "or, experience a"
	line "world of pain!"
	done

SilphCoJessieJamesText1:
	text "Hold it right"
	line "there, brat!"
	done

SilphCoJessieJamesText2:
	text "Our Boss is in a"
	line "meeting!"

	para "You better not"
	line "disturb him!"
	done

SilphCoJessieJamesText3:
	text "Like"
	line "always..."
	done

SilphCoJessieJamesText4:
	text "Team Rocket, blast"
	line "off at the speed"
	cont "of light!"

	para "Again..."
	done

SilphCo11FSilphPresidentMasterBallDescriptionText:
	text "President: You"
	line "can't buy that"
	cont "anywhere!"

	para "It's our secret"
	line "prototype Master"
	cont "Ball!"

	para "It will catch any"
	line "#mon without"
	cont "fail!"

	para "You should be"
	line "quiet about using"
	cont "it, though."
	done

SilphCo11FSilphPresidentNoRoomText:
	text "You have no"
	line "room for this."
	done

SilphCo11FGiovanniILostAgainText:
	text "Arrgh!!"
	line "I lost again!?"
	done

SilphCo11FGiovanniYouRuinedOurPlansText:
	text "Blast it all!"
	line "You ruined our"
	cont "plans for Silph!"

	para "But, Team Rocket"
	line "will never fall!"

	para "<PLAYER>! Never"
	line "forget that all"
	cont "#mon exist"
	cont "for Team Rocket!"

	para "I must go, but I"
	line "shall return!"
	done
