WardensHouse_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  4,  7, FUCHSIA_CITY, 4
	warp_event  5,  7, FUCHSIA_CITY, 4

	def_coord_events

	def_bg_events
	bg_event  4,  3, BGEVENT_JUMPTEXT, WardensHouseDisplayPhotosAndFossilsText
	bg_event  5,  3, BGEVENT_JUMPTEXT, WardensHouseDisplayMerchandiseText

	def_object_events
	object_event  2,  3, SPRITE_GRAMPS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, WardensHouseWardenScript, -1
	itemball_event  8,  3, RARE_CANDY, 1, EVENT_WARDENS_HOUSE_RARE_CANDY
	strengthboulder_event  8,  4

	object_const_def
	const WARDENSHOUSE_WARDEN
	const WARDENSHOUSE_RARE_CANDY
	const WARDENSHOUSE_BOULDER

WardensHouseWardenScript:
	checkevent EVENT_GOT_HM04
	iftrue_jumptextfaceplayer WardensHouseWardenHM04ExplanationText
	faceplayer
	opentext
	checkkeyitem GOLD_TEETH
	iftruefwd .HaveGoldTeeth
	checkevent EVENT_GAVE_GOLD_TEETH
	iftruefwd .GaveGoldTeeth
	writetext WardensHouseWardenGibberish1Text
	yesorno
	iffalse_jumpopenedtext WardensHouseWardenGibberish3Text
	jumpopenedtext WardensHouseWardenGibberish2Text

.HaveGoldTeeth:
	writetext WardensHouseWardenGaveTheGoldTeethText
	playsound SFX_ITEM
	waitsfx
	takekeyitem GOLD_TEETH
	setevent EVENT_GAVE_GOLD_TEETH
.GaveGoldTeeth:
	writetext WardensHouseWardenThanksText
	verbosegivetmhm HM_STRENGTH
	setevent EVENT_GOT_HM04
	endtext

WardensHouseWardenGibberish1Text:
	text "Warden: Hif fuff"
	line "hefifoo!"

	para "Ha lof ha feef ee"
	line "hafahi ho. Heff"
	cont "hee fwee!"
	done

WardensHouseDisplayPhotosAndFossilsText:
	text "#mon photos"
	line "and fossils."
	done

WardensHouseWardenGibberish2Text:
	text "Ah howhee ho hoo!"
	line "Eef ee hafahi ho!"
	done

WardensHouseWardenGibberish3Text:
	text "Ha? He ohay heh"
	line "ha hoo ee haheh!"
	done

WardensHouseWardenGaveTheGoldTeethText:
	text "<PLAYER> gave the"
	line "Gold Teeth to the"
	cont "Warden!"
	prompt

WardensHouseWardenTeethPoppedInHisTeethText:
	text ""

	para "The Warden popped"
	line "in his teeth!"
	prompt

WardensHouseWardenThanksText:
	text "Warden: Thanks,"
	line "kid! No one could"
	cont "understand a word"
	cont "that I said."

	para "I couldn't work"
	line "that way."
	cont "Let me give you"
	cont "something for"
	cont "your trouble."
	prompt

WardensHouseWardenHM04ExplanationText:
	text "Warden: HM04"
	line "teaches Strength!"

	para "It lets #mon"
	line "move boulders"
	cont "when you're out-"
	cont "side of battle."

	para "Oh yes, did you"
	line "find Secret House"
	cont "in Safari Zone?"

	para "If you do, you"
	line "win an HM!"

	para "I hear it's the"
	line "rare Surf HM."
	done

WardensHouseDisplayMerchandiseText:
	text "Old #mon"
	line "merchandise."
	done
