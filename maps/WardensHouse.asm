WardensHouse_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/WardensHouse.asm"

	def_coord_events

	def_bg_events
	bg_event  4,  3, BGEVENT_JUMPTEXT, .PhotosText
	bg_event  5,  3, BGEVENT_JUMPTEXT, .MerchandiseText

	def_object_events
	object_event 2, 3, SPRITE_ELDER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, .WardenScript, -1
	itemball_event 8, 3, RARE_CANDY, 1, EVENT_HIDE_WARDENS_HOUSE_ITEM
	strengthboulder_event 8, 4, -1

.WardenScript:
	checkevent EVENT_GOT_HM04
	iftrue_jumptextfaceplayer .HM04ExplanationText
	faceplayer
	opentext
	checkevent EVENT_GAVE_GOLD_TEETH
	iftruefwd .thanks
	checkkeyitem GOLD_TEETH
	iftruefwd .teeth
	writetext .Gibberish1Text
	yesorno
	iffalse_jumpopenedtext .Gibberish3Text
	jumpthisopenedtext

	text "Ah howhee ho hoo!"
	line "Eef ee hafahi ho!"
	done

.teeth
	takekeyitem GOLD_TEETH
	writetext .GaveTheGoldTeethText
	playsound SFX_ITEM
	waitsfx
	promptbutton
	writetext .PoppedInHisTeethText
	promptbutton
	setevent EVENT_GAVE_GOLD_TEETH
.thanks
	writetext .ThanksText
	promptbutton
	verbosegivetmhm HM_STRENGTH
	setevent EVENT_GOT_HM04
	endtext

.Gibberish1Text:
	text "WARDEN: Hif fuff"
	line "hefifoo!"

	para "Ha lof ha feef ee"
	line "hafahi ho. Heff"
	cont "hee fwee!"
	done

.Gibberish3Text:
	text "Ha? He ohay heh"
	line "ha hoo ee haheh!"
	done

.GaveTheGoldTeethText:
	text "<PLAYER> gave the"
	line "GOLD TEETH to the"
	cont "WARDEN!"
	done

.PoppedInHisTeethText:
	text "The WARDEN popped"
	line "in his teeth!"
	done

.ThanksText:
	text "WARDEN: Thanks,"
	line "kid! No one could"
	cont "understand a word"
	cont "that I said."

	para "I couldn't work"
	line "that way."
	cont "Let me give you"
	cont "something for"
	cont "your trouble."
	done

.HM04ExplanationText:
	text "WARDEN: HM04"
	line "teaches STRENGTH!"

	para "It lets POKéMON"
	line "move boulders"
	cont "when you're out-"
	cont "side of battle."

	para "Oh yes, did you"
	line "find SECRET HOUSE"
	cont "in SAFARI ZONE?"

	para "If you do, you"
	line "win an HM!"

	para "I hear it's the"
	line "rare SURF HM."
	done

.PhotosText:
	text "POKéMON photos"
	line "and fossils."
	done

.MerchandiseText:
	text "Old POKéMON"
	line "merchandise."
	done
