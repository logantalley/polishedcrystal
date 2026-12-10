PokemonFanClub_MapScriptHeader:
	arrive_scenes FANCLUB

INCLUDE "data/maps/yellow_warps/PokemonFanClub.asm"

	def_coord_events

	def_bg_events
	bg_event  1,  0, BGEVENT_READ, .FanClubPicture1Script ; FanClubPicture1
	bg_event  6,  0, BGEVENT_READ, .FanClubPicture2Script ; FanClubPicture2

	def_object_events
	object_event 6, 3, SPRITE_FISHER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, .ClefairyFanScript, -1 ; TEXT_POKEMONFANCLUB_CLEFAIRY_FAN
	object_event 1, 3, SPRITE_LASS, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, .SeelFanScript, -1 ; TEXT_POKEMONFANCLUB_SEEL_FAN
	object_event 6, 4, SPRITE_CLEFAIRY, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .ClefairyText, -1 ; TEXT_POKEMONFANCLUB_CLEFAIRY
	pokemon_event 1, 4, SEEL, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_WHITE, .SeelText, -1 ; TEXT_POKEMONFANCLUB_SEEL
	object_event 3, 1, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, .ChairmanScript, -1 ; TEXT_POKEMONFANCLUB_CHAIRMAN
	object_event 5, 1, SPRITE_LINK_RECEPTIONIST, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .ReceptionistText, -1 ; TEXT_POKEMONFANCLUB_RECEPTIONIST

	object_const_def
	const POKEMONFANCLUB_CLEFAIRY_FAN
	const POKEMONFANCLUB_SEEL_FAN
	const POKEMONFANCLUB_CLEFAIRY

	arrive_scripts FANCLUB

.Arrive: ; a well Pikachu runs to CLEFAIRY: the first time, then 1 in 10
	checkpikawell
	iffalsefwd .End
	checkevent EVENT_PIKACHU_MET_CLEFAIRY
	iffalsefwd .Run
	random 10
	iftruefwd .End
.Run:
	setevent EVENT_PIKACHU_MET_CLEFAIRY
	showemote EMOTE_SHOCK, FOLLOWER_PIKACHU, 30
	pikamove .PikachuToClefairy
	turnobject POKEMONFANCLUB_CLEFAIRY, DOWN
	pikastay
.End:
	end

.PikachuToClefairy:
	slide_step_up
	step_right
	step_right
	step_right
	step_up
	step_end

.ClefairyFanScript:
	fan_boast EVENT_PIKACHU_FAN_BOAST, EVENT_SEEL_FAN_BOAST, .ClefairyFanText, .ClefairyFanBetterText, .ClefairyFanPrintText

.SeelFanScript:
	fan_boast EVENT_SEEL_FAN_BOAST, EVENT_PIKACHU_FAN_BOAST, .SeelFanText, .SeelFanBetterText, .SeelFanPrintText

.ChairmanScript:
	faceplayer
	opentext
	checkevent EVENT_GOT_BIKE_VOUCHER
	iftrue_jumpopenedtext .ChairmanFinalText
	writetext .ChairmanIntroText
	yesorno
	iffalse_jumpopenedtext .NoStoryText
	writetext .StoryText
	promptbutton
	verbosegivekeyitem BIKE_VOUCHER
	setevent EVENT_GOT_BIKE_VOUCHER
	jumpthisopenedtext

	text "Exchange that for"
	line "a BICYCLE!"

	para "Don't worry, my"
	line "FEAROW will FLY"
	cont "me anywhere!"

	para "So, I don't need a"
	line "BICYCLE!"

	para "I hope you like"
	line "cycling!"
	done

.ChairmanIntroText:
	text "I chair the"
	line "POKéMON Fan Club!"

	para "I have more than"
	line "100 POKéMON. I"
	cont "love them all!"

	para "I'm very fussy"
	line "when it comes to"
	cont "POKéMON!"

	para "So..."

	para "Did you come to"
	line "hear me brag"
	cont "about my POKéMON?"
	done

.StoryText:
	text "Good!"
	line "Then listen up!"

	para "My favorite"
	line "RAPIDASH..."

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
	done

.NoStoryText:
	text "Oh. Come back"
	line "when you want to"
	cont "hear my story!"
	done

.ChairmanFinalText:
	text "Hello, <PLAYER>!"

	para "Did you come see"
	line "me about my"
	cont "POKéMON again?"

	para "No? Too bad!"
	done

.ClefairyFanText:
	text "Won't you admire"
	line "my CLEFAIRY's"
	cont "adorable tail?"
	done

.ClefairyFanBetterText:
	text "Humph! My CLEFAIRY"
	line "is twice as cute"
	cont "as that one!"
	done

.SeelFanText:
	text "I just love my"
	line "SEEL!"

	para "It squeals when I"
	line "hug it!"
	done

.ClefairyFanPrintText:
	text "Our CHAIRMAN's new"
	line "hobby is taking"
	cont "POKéMON photos."

	para "He gave me a nice"
	line "PRINT of my cute"
	cont "CLEFAIRY."
	done

.SeelFanPrintText:
	text "I'm going to hook"
	line "up the cable to"
	cont "get a photo PRINT"
	cont "of my SEEL!"
	done

.SeelFanBetterText:
	text "Oh dear!"

	para "My SEEL is far"
	line "more attractive!"
	done

.ClefairyText:
	text "CLEFAIRY: Pippii!"
	done

.SeelText:
	text "SEEL: Kyuoo!"
	done

.ReceptionistText:
	text "Our CHAIRMAN is"
	line "very vocal about"
	cont "POKéMON."
	done

.FanClubPicture1Text:
	text "My cute RAPIDASH."
	done

.FanClubPicture1Script:
	reanchormap
	pokepic RAPIDASH
	waitbutton
	closepokepic
	jumptext .FanClubPicture1Text

.FanClubPicture2Text:
	text "My beloved FEAROW."
	done

.FanClubPicture2Script:
	reanchormap
	pokepic FEAROW
	waitbutton
	closepokepic
	jumptext .FanClubPicture2Text
