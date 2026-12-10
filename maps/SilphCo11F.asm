SilphCo11F_MapScriptHeader:
	def_scene_scripts
	scene_script DoNothingScript, SCENE_SILPHCO11F_JESSIE_JAMES
	scene_script DoNothingScript, SCENE_SILPHCO11F_NOOP

	def_callbacks
	callback MAPCALLBACK_TILES, .CardKeyDoors

INCLUDE "data/maps/yellow_warps/SilphCo11F.asm"

	def_coord_events
	coord_event 1, 3, SCENE_SILPHCO11F_JESSIE_JAMES, .JessieJamesLeftScript
	coord_event 2, 3, SCENE_SILPHCO11F_JESSIE_JAMES, .JessieJamesMiddleScript
	coord_event 3, 3, SCENE_SILPHCO11F_JESSIE_JAMES, .JessieJamesRightScript
	coord_event 6, 13, SCENE_ALWAYS, .GiovanniAboveScript ; a dead end: no per-step cost worth a scene
	coord_event 7, 12, SCENE_ALWAYS, .GiovanniLeftScript

	def_bg_events
	bg_event 10, 12, BGEVENT_UP, .PCScript ; OpenPokemonCenterPC
	bg_event  6, 13, BGEVENT_IFNOTSET, .CardKeyDoor1
	bg_event  7, 13, BGEVENT_IFNOTSET, .CardKeyDoor1

	def_object_events
	object_event 7, 5, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, .SilphPresidentScript, -1 ; TEXT_SILPHCO11F_SILPH_PRESIDENT
	object_event 10, 5, SPRITE_BEAUTY, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .BeautyText, -1 ; TEXT_SILPHCO11F_BEAUTY
	object_event 6, 9, SPRITE_GIOVANNI, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, .GiovanniTalkScript, EVENT_HIDE_SILPH_CO_11F_1 ; TEXT_SILPHCO11F_GIOVANNI, OPP_GIOVANNI, 2
	object_event 2, 8, SPRITE_JAMES, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, DoNothingScript, EVENT_HIDE_SILPH_CO_11F_JAMES ; TEXT_SILPHCO11F_JAMES
	object_event 15, 9, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, .RocketTrainer, EVENT_HIDE_SILPH_CO_11F_2 ; TEXT_SILPHCO11F_ROCKET, OPP_ROCKET, 40
	object_event 3, 8, SPRITE_JESSIE, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, DoNothingScript, EVENT_HIDE_SILPH_CO_11F_JESSIE ; TEXT_SILPHCO11F_JESSIE

	object_const_def
	const SILPHCO11F_SILPH_PRESIDENT
	const SILPHCO11F_BEAUTY
	const SILPHCO11F_GIOVANNI
	const SILPHCO11F_JAMES
	const SILPHCO11F_ROCKET
	const SILPHCO11F_JESSIE

; Jessie & James come up from the room below to the player at (1-3,3).
MACRO silph_jessie_james
	jessie_james SILPHCO11F_JESSIE, SILPHCO11F_JAMES, EVENT_BEAT_SILPH_CO_11F_JESSIE_JAMES, 45, 0, \1, \2, \3, \4, .JessieJames, SCENE_SILPHCO11F_NOOP, DOWN
ENDM

.JessieJamesLeftScript: ; James below, Jessie right
	silph_jessie_james .JessieLeft, .JamesLeft, LEFT, UP

.JessieJamesMiddleScript: ; James below, Jessie right
	silph_jessie_james .Up5, .Up4, LEFT, UP

.JessieJamesRightScript: ; Jessie below, James left
	silph_jessie_james .Up4, .Up5, UP, RIGHT

.JessieLeft:
	big_step_up
.JamesLeft:
	big_step_up
	big_step_up
	big_step_left
	big_step_up
	big_step_up
	step_end

.Up5:
	big_step_up
.Up4:
	big_step_up
	big_step_up
	big_step_up
	big_step_up
	step_end

.GiovanniTalkScript: ; walled off by the coord events; kept for safety
	faceplayer
	showtext .GiovanniText
	sjumpfwd .GiovanniBattle

.GiovanniAboveScript: ; the player at (6,13)
	checkevent EVENT_BEAT_SILPH_CO_GIOVANNI
	iftruefwd .GiovanniDone
	showtext .GiovanniText
	applymovement SILPHCO11F_GIOVANNI, .GiovanniDown
	turnobject PLAYER, UP
	sjumpfwd .GiovanniBattle

.GiovanniLeftScript: ; the player at (7,12)
	checkevent EVENT_BEAT_SILPH_CO_GIOVANNI
	iftruefwd .GiovanniDone
	showtext .GiovanniText
	applymovement SILPHCO11F_GIOVANNI, .GiovanniDown
	turnobject SILPHCO11F_GIOVANNI, RIGHT
	turnobject PLAYER, LEFT
.GiovanniBattle:
	winlosstext .GiovanniILostAgainText, 0
	loadtrainer GIOVANNI, 2
	startbattle
	reloadmapafterbattle
	showtext .GiovanniYouRuinedOurPlansText
	special Special_FadeBlackQuickly
	special Special_ReloadSpritesNoPalettes
	; Team Rocket leaves Silph Co and Saffron
	event_range setevent, EVENT_HIDE_SAFFRON_CITY_1, EVENT_HIDE_SAFFRON_CITY_7
	event_range setevent, EVENT_HIDE_SAFFRON_CITY_E, EVENT_HIDE_SAFFRON_CITY_F
	event_range clearevent, EVENT_HIDE_SAFFRON_CITY_8, EVENT_HIDE_SAFFRON_CITY_D
	event_range setevent, EVENT_HIDE_SILPH_CO_2F_2, EVENT_HIDE_SILPH_CO_2F_5
	event_range setevent, EVENT_HIDE_SILPH_CO_3F_1, EVENT_HIDE_SILPH_CO_3F_2
	event_range setevent, EVENT_HIDE_SILPH_CO_4F_1, EVENT_HIDE_SILPH_CO_4F_3
	event_range setevent, EVENT_HIDE_SILPH_CO_5F_1, EVENT_HIDE_SILPH_CO_5F_4
	event_range setevent, EVENT_HIDE_SILPH_CO_6F_1, EVENT_HIDE_SILPH_CO_6F_3
	event_range setevent, EVENT_HIDE_SILPH_CO_7F_1, EVENT_HIDE_SILPH_CO_7F_4
	event_range setevent, EVENT_HIDE_SILPH_CO_8F_1, EVENT_HIDE_SILPH_CO_8F_3
	event_range setevent, EVENT_HIDE_SILPH_CO_9F_1, EVENT_HIDE_SILPH_CO_9F_3
	event_range setevent, EVENT_HIDE_SILPH_CO_10F_1, EVENT_HIDE_SILPH_CO_10F_2
	disappear SILPHCO11F_GIOVANNI
	disappear SILPHCO11F_ROCKET
	disappear SILPHCO11F_JAMES
	disappear SILPHCO11F_JESSIE
	pause 15
	special Special_FadeInQuickly
	setevent EVENT_BEAT_SILPH_CO_GIOVANNI
.GiovanniDone:
	end

.GiovanniDown:
	step_down
	step_down
	step_down
	step_end

.JessieJamesText1:
	text "Hold it right"
	line "there, brat!"
	done

.JessieJamesText2:
	text "Our BOSS is in a"
	line "meeting!"

	para "You better not"
	line "disturb him!"
	done

.JessieJamesText3:
	text "Like"
	line "always..."
	done

.JessieJamesText4:
	text "TEAM ROCKET, blast"
	line "off at the speed"
	cont "of light!"

	para "Again..."
	done

.GiovanniText:
	text "Ah, <PLAYER>!"
	line "So we meet again!"

	para "The PRESIDENT and"
	line "I are discussing"
	cont "a vital business"
	cont "proposition."

	para "Keep your nose"
	line "out of grown-up"
	cont "matters..."

	para "or, experience a"
	line "world of pain!"
	done

.GiovanniILostAgainText:
	text "Arrgh!!"
	line "I lost again!?"
	done

.GiovanniYouRuinedOurPlansText:
	text "Blast it all!"
	line "You ruined our"
	cont "plans for SILPH!"

	para "But, TEAM ROCKET"
	line "will never fall!"

	para "<PLAYER>! Never"
	line "forget that all"
	cont "POKéMON exist"
	cont "for TEAM ROCKET!"

	para "I must go, but I"
	line "shall return!"
	done

.CardKeyDoor1:
	card_key_door EVENT_SILPH_CO_11_UNLOCKED_DOOR, 6, 12, $03

.CardKeyDoors:
	card_key_lock EVENT_SILPH_CO_11_UNLOCKED_DOOR, 6, 12, $20
	endcallback

.SilphPresidentOfferText:
	text "PRESIDENT: Thank"
	line "you for saving"
	cont "SILPH!"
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

.SilphPresidentAfterText:
	text "PRESIDENT: You"
	line "can't buy that"
	cont "anywhere!"
	para "It's our secret"
	line "prototype MASTER"
	cont "BALL!"
	para "It will catch any"
	line "POKéMON without"
	cont "fail!"
	para "You should be"
	line "quiet about using"
	cont "it, though."
	done

.SilphPresidentScript:
	gift_item EVENT_GOT_MASTER_BALL, item, MASTER_BALL, .SilphPresidentOfferText, .SilphPresidentAfterText, 0

.BeautyText:
	text "SECRETARY: Thank"
	line "you for rescuing"
	cont "all of us!"
	para "We admire your"
	line "courage."
	done


.RocketSeenText:
	text "Halt! Do you have"
	line "an appointment"
	cont "with my BOSS?"
	done

.RocketBeatenText:
	text "Gaah!"
	line "Demolished!"
	done

.RocketTrainer:
	generictrainer GRUNTM, 40, EVENT_BEAT_SILPH_CO_11F_TRAINER_0, .RocketSeenText, .RocketBeatenText
	text "Watch your step,"
	line "my BOSS likes his"
	cont "POKéMON tough!"
	done

.PCScript:
	jumpstd pcscript
