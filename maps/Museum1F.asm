Museum1F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/Museum1F.asm"

	def_coord_events
	coord_event  9,  4, SCENE_ALWAYS, .TicketStops
	coord_event 10,  4, SCENE_ALWAYS, .TicketStops

	def_bg_events
	bg_event  2,  3, BGEVENT_READ, .AerodactylFossilScript ; AerodactylFossil
	bg_event  2,  6, BGEVENT_READ, .KabutopsFossilScript ; KabutopsFossil

	def_object_events
	object_event 12, 4, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, .TicketScientistScript, -1 ; TEXT_MUSEUM1F_SCIENTIST1
	object_event 1, 4, SPRITE_GRAMPS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .GamblerText, -1 ; TEXT_MUSEUM1F_GAMBLER
	object_event 15, 2, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, .AmberScientistScript, -1 ; TEXT_MUSEUM1F_SCIENTIST2
	object_event 17, 4, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Scientist3Text, -1 ; TEXT_MUSEUM1F_SCIENTIST3
	object_event 16, 2, SPRITE_ICE_BOULDER_FOSSILS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .OldAmberText, EVENT_HIDE_OLD_AMBER ; TEXT_MUSEUM1F_OLD_AMBER

	object_const_def
	const_skip 4
	const MUSEUM1F_OLD_AMBER

.TicketStops:
	checkevent EVENT_BOUGHT_MUSEUM_TICKET
	iftrue DoNothingScript
	opentext
	sjumpfwd .Ticket

.TicketScientistScript:
	faceplayer
	opentext
	readvar VAR_XCOORD
	ifequalfwd 13, .BehindCounter
	readvar VAR_YCOORD
	ifequalfwd 3, .BehindCounter
	ifequalfwd 4, .Ticket
	checkevent EVENT_BOUGHT_MUSEUM_TICKET
	iftrue_jumpopenedtext .TakePlentyOfTimeText
	jumpopenedtext .GoToOtherSideText

.Ticket:
	checkevent EVENT_BOUGHT_MUSEUM_TICKET
	iftrue_jumpopenedtext .TakePlentyOfTimeText
	special PlaceMoneyTopRight
	writetext .WouldYouLikeToComeInText
	yesorno
	iffalsefwd .Deny
	checkmoney YOUR_MONEY, 50
	ifequalfwd HAVE_LESS, .NoMoney
	writetext .ThankYouText
	setevent EVENT_BOUGHT_MUSEUM_TICKET
	takemoney YOUR_MONEY, 50
	special PlaceMoneyTopRight
	playsound SFX_TRANSACTION
	waitsfx
	waitendtext

.NoMoney:
	writetext .DontHaveEnoughMoneyText
	promptbutton
.Deny:
	writetext .ComeAgainText
	waitbutton
	closetext
	applyonemovement PLAYER, step_down
	end

.BehindCounter:
	writetext .DoYouKnowWhatAmberIsText
	yesorno
	iffalse_jumpopenedtext .AmberIsFossilizedTreeSapText
	jumpthisopenedtext

	text "There's a lab"
	line "somewhere trying"
	cont "to resurrect"
	cont "ancient POKéMON"
	cont "from AMBER."
	done

.AmberScientistScript:
	faceplayer
	checkevent EVENT_GOT_OLD_AMBER
	iftrue_jumptext .GetTheOldAmberCheckedText
	opentext
	writetext .TakeThisToAPokemonLabText
	promptbutton
	verbosegiveitem OLD_AMBER, iffalse_endtext
	setevent EVENT_GOT_OLD_AMBER
	disappear MUSEUM1F_OLD_AMBER
	endtext

.ComeAgainText:
	text "Come again!"
	done

.WouldYouLikeToComeInText:
	text "It's ¥50 for a"
	line "child's ticket."

	para "Would you like to"
	line "come in?"
	done

.ThankYouText:
	text "Right, ¥50!"
	line "Thank you!"
	done

.DontHaveEnoughMoneyText:
	text "You don't have"
	line "enough money."
	done

.DoYouKnowWhatAmberIsText:
	text "You can't sneak"
	line "in the back way!"

	para "Oh, whatever!"
	line "Do you know what"
	cont "AMBER is?"
	done

.AmberIsFossilizedTreeSapText:
	text "AMBER is fossil-"
	line "ized tree sap."
	done

.GoToOtherSideText:
	text "Please go to the"
	line "other side!"
	done

.TakePlentyOfTimeText:
	text "Take plenty of"
	line "time to look!"
	done

.TakeThisToAPokemonLabText:
	text "Ssh! I think that"
	line "this chunk of"
	cont "AMBER contains"
	cont "POKéMON DNA!"

	para "It would be great"
	line "if POKéMON could"
	cont "be resurrected"
	cont "from it!"

	para "But, my colleagues"
	line "just ignore me!"

	para "So, I have a favor"
	line "to ask!"

	para "Take this to a"
	line "POKéMON LAB and"
	cont "get it examined!"
	done

.GetTheOldAmberCheckedText:
	text "Ssh! Get the OLD"
	line "AMBER checked!"
	done

.GamblerText:
	text "That is one"
	line "magnificent"
	cont "fossil!"
	done

.Scientist3Text:
	text "We are proud of 2"
	line "fossils of very"
	cont "rare, prehistoric"
	cont "POKéMON!"
	done

.OldAmberText:
	text "The AMBER is"
	line "clear and gold!"
	done

.AerodactylFossilText:
	text "AERODACTYL Fossil"
	line "A primitive and"
	cont "rare POKéMON."
	done

.AerodactylFossilScript:
	reanchormap
	pokepic AERODACTYL
	waitbutton
	closepokepic
	jumptext .AerodactylFossilText

.KabutopsFossilText:
	text "KABUTOPS Fossil"
	line "A primitive and"
	cont "rare POKéMON."
	done

.KabutopsFossilScript:
	reanchormap
	pokepic KABUTOPS
	waitbutton
	closepokepic
	jumptext .KabutopsFossilText
