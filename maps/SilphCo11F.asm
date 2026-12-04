; yellow-import: generated sha1 9e08214b804c687dfcb5b4392b96705a9d70de19 (edit freely; any edit keeps --apply from overwriting it)
; TODO(yellow): scripted — 6 item(s); see utils/yellow/README.md
SilphCo11F_MapScriptHeader:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_TILES, SilphCo11FCardKeyDoorsCallback

	def_warp_events
	warp_event  9,  0, SILPH_CO_10F, 2
	warp_event 13,  0, SILPH_CO_ELEVATOR, 1
	warp_event  5,  5, SILPH_CO_11F, -1
	warp_event  3,  2, SILPH_CO_7F, 4

	def_coord_events

	def_bg_events
	bg_event  6, 13, BGEVENT_IFNOTSET, SilphCo11FDoor1Script
	bg_event  7, 13, BGEVENT_IFNOTSET, SilphCo11FDoor1Script
	bg_event 10, 12, BGEVENT_JUMPSTD, pcscript

	def_object_events
	object_event  7,  5, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, SilphCo11FSilphPresidentText, -1
	object_event 10,  5, SPRITE_BEAUTY, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, SilphCo11FBeautyText, -1
	object_event  6,  9, SPRITE_GIOVANNI, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, SilphCo11FGiovanniScript, EVENT_TOGGLE_SILPH_CO_11F_1 ; trainer GIOVANNI, GIOVANNI_SILPH
	object_event  2,  8, SPRITE_JAMES, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, SilphCoJessieJamesText1, EVENT_TOGGLE_SILPH_CO_11F_JAMES
	object_event 15,  9, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerSilphCo11FRocket, EVENT_TOGGLE_SILPH_CO_11F_2
	object_event  3,  8, SPRITE_JESSIE, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, SilphCoJessieJamesText1, EVENT_TOGGLE_SILPH_CO_11F_JESSIE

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

; yellow: SilphCo11F_Script also calls: SilphCo11FGateCallbackScript

SilphCo11FGiovanniScript:
; TODO(yellow): scripted in Yellow (SilphCo11FGiovanniText): text _SilphCo11FGiovanniText
	jumptext SilphCo11FGiovanniText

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
	prompt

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
	line "there, brat!@"
	text_end

SilphCoJessieJamesText2:
	text "Our Boss is in a"
	line "meeting!"

	para "You better not"
	line "disturb him!"
	done

SilphCoJessieJamesText3:
	text "Like"
	line "always..."
	prompt

SilphCoJessieJamesText4:
	text "Team Rocket, blast"
	line "off at the speed"
	cont "of light!"

	para "Again...@"
	text_end

SilphCo11FSilphPresidentReceivedMasterBallText:
	; TODO(yellow): text_ram wStringBuffer -> wStringBuffer1 (verify)
	text "<PLAYER> got a"
	line "@"
	text_ram wStringBuffer1
	text "!@"
	text_end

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
	prompt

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
