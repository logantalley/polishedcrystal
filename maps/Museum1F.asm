Museum1F_MapScriptHeader:
	def_scene_scripts
	scene_script Museum1FNoopScene ; SCENE_MUSEUM1F_TICKET
	scene_script Museum1FNoopScene ; SCENE_MUSEUM1F_NOOP

	def_callbacks

	def_warp_events
	warp_event 10,  7, PEWTER_CITY, 1
	warp_event 11,  7, PEWTER_CITY, 1
	warp_event 16,  7, PEWTER_CITY, 2
	warp_event 17,  7, PEWTER_CITY, 2
	warp_event  7,  7, MUSEUM_2F, 1

	def_coord_events
	; Yellow Museum1FDefaultScript: the clerk stops you at the gate
	coord_event  9,  4, SCENE_MUSEUM1F_TICKET, Museum1FTicketGateScript
	coord_event 10,  4, SCENE_MUSEUM1F_TICKET, Museum1FTicketGateScript

	def_bg_events
	bg_event  2,  3, BGEVENT_READ, Museum1FHiddenAerodactylFossilScript
	bg_event  2,  6, BGEVENT_READ, Museum1FHiddenKabutopsFossilScript

	def_object_events
	object_event 12,  4, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, Museum1FScientist1Script, -1
	object_event  1,  4, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, Museum1FGamblerText, -1
	object_event 15,  2, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, Museum1FScientist2Script, -1
	object_event 17,  4, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, Museum1FScientist3Text, -1
	object_event 16,  2, SPRITE_ICE_BOULDER_FOSSILS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptext, Museum1FOldAmberText, EVENT_TOGGLE_OLD_AMBER

	object_const_def
	const MUSEUM1F_SCIENTIST1
	const MUSEUM1F_GAMBLER
	const MUSEUM1F_SCIENTIST2
	const MUSEUM1F_SCIENTIST3
	const MUSEUM1F_OLD_AMBER

Museum1FNoopScene:
	end

; Yellow shows the fossil skeleton pictures (FossilAerodactylPic /
; FossilKabutopsPic); PC has no such pics, so the #mon's own pic stands in.
Museum1FHiddenAerodactylFossilScript:
	pokepic AERODACTYL
	waitbutton
	closepokepic
	jumptext Museum1FAerodactylFossilText

Museum1FHiddenKabutopsFossilScript:
	pokepic KABUTOPS
	waitbutton
	closepokepic
	jumptext Museum1FKabutopsFossilText

Museum1FTicketGateScript:
	turnobject PLAYER, RIGHT
	sjumpfwd Museum1FBuyTicketScript

; Yellow Museum1FPrintScientist1Text
Museum1FScientist1Script:
	faceplayer
	readvar VAR_YCOORD
	ifnotequal 4, .not_at_counter
	readvar VAR_XCOORD
	ifequalfwd 13, Museum1FBehindCounterScript
	checkevent EVENT_BOUGHT_MUSEUM_TICKET
	iftrue_jumptext Museum1FScientist1TakePlentyOfTimeText
	sjumpfwd Museum1FBuyTicketScript

.not_at_counter
	ifnotequal 3, .front
	readvar VAR_XCOORD
	ifequalfwd 12, Museum1FBehindCounterScript
.front
	checkevent EVENT_BOUGHT_MUSEUM_TICKET
	iftrue_jumptext Museum1FScientist1TakePlentyOfTimeText
	jumptext Museum1FScientist1GoToOtherSideText

Museum1FBuyTicketScript:
	opentext
	special PlaceMoneyTopRight
	writetext Museum1FScientist1WouldYouLikeToComeInText
	yesorno
	iffalsefwd .deny
	checkmoney YOUR_MONEY, 50
	ifequalfwd HAVE_LESS, .not_enough
	writetext Museum1FScientist1ThankYouText
	takemoney YOUR_MONEY, 50
	setevent EVENT_BOUGHT_MUSEUM_TICKET
	special PlaceMoneyTopRight
	playsound SFX_TRANSACTION
	waitsfx
	waitbutton
	closetext
	setscene SCENE_MUSEUM1F_NOOP
	end

.not_enough
	writetext Museum1FScientist1DontHaveEnoughMoneyText
.deny
	writetext Museum1FScientist1ComeAgainText
	waitbutton
	closetext
	applyonemovement PLAYER, step_down
	end

Museum1FBehindCounterScript:
	opentext
	writetext Museum1FScientist1DoYouKnowWhatAmberIsText
	yesorno
	iffalsefwd .explain
	jumpopenedtext Museum1FScientist1TheresALabSomewhereText

.explain
	jumpopenedtext Museum1FScientist1AmberIsFossilizedTreeSapText

; Yellow Museum1FPrintScientist2Text
Museum1FScientist2Script:
	faceplayer
	checkevent EVENT_GOT_OLD_AMBER
	iftrue_jumptext Museum1FScientist2GetTheOldAmberCheckText
	opentext
	writetext Museum1FScientist2TakeThisToAPokemonLabText
	verbosegiveitem OLD_AMBER, iffalse_jumpopenedtext Museum1FScientist2YouDontHaveSpaceText
	setevent EVENT_GOT_OLD_AMBER
	disappear MUSEUM1F_OLD_AMBER
	endtext

Museum1FAerodactylFossilText:
	text "Aerodactyl Fossil"
	line "A primitive and"
	cont "rare #mon."
	done

Museum1FKabutopsFossilText:
	text "Kabutops Fossil"
	line "A primitive and"
	cont "rare #mon."
	done

Museum1FScientist1ComeAgainText:
	text "Come again!"
	done

Museum1FGamblerText:
	text "That is one"
	line "magnificent"
	cont "fossil!"
	done

Museum1FScientist2TakeThisToAPokemonLabText:
	text "Ssh! I think that"
	line "this chunk of"
	cont "Amber contains"
	cont "#mon DNA!"

	para "It would be great"
	line "if #mon could"
	cont "be resurrected"
	cont "from it!"

	para "But, my colleagues"
	line "just ignore me!"

	para "So, I have a favor"
	line "to ask!"

	para "Take this to a"
	line "#mon Lab and"
	cont "get it examined!"
	prompt

Museum1FScientist3Text:
	text "We are proud of 2"
	line "fossils of very"
	cont "rare, prehistoric"
	cont "#mon!"
	done

Museum1FOldAmberText:
	text "The Amber is"
	line "clear and gold!"
	done

Museum1FScientist1WouldYouLikeToComeInText:
	text "It's ¥50 for a"
	line "child's ticket."

	para "Would you like to"
	line "come in?"
	done

Museum1FScientist1ThankYouText:
	text "Right, ¥50!"
	line "Thank you!"
	done

Museum1FScientist1DontHaveEnoughMoneyText:
	text "You don't have"
	line "enough money."
	prompt

Museum1FScientist1DoYouKnowWhatAmberIsText:
	text "You can't sneak"
	line "in the back way!"

	para "Oh, whatever!"
	line "Do you know what"
	cont "Amber is?"
	done

Museum1FScientist1TheresALabSomewhereText:
	text "There's a lab"
	line "somewhere trying"
	cont "to resurrect"
	cont "ancient #mon"
	cont "from Amber."
	done

Museum1FScientist1AmberIsFossilizedTreeSapText:
	text "Amber is fossil-"
	line "ized tree sap."
	done

Museum1FScientist1GoToOtherSideText:
	text "Please go to the"
	line "other side!"
	done

Museum1FScientist1TakePlentyOfTimeText:
	text "Take plenty of"
	line "time to look!"
	done

Museum1FScientist2GetTheOldAmberCheckText:
	text "Ssh! Get the Old"
	line "Amber checked!"
	done

Museum1FScientist2YouDontHaveSpaceText:
	text "You don't have"
	line "space for this!"
	done
