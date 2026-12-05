; yellow-import: generated sha1 1400833ea7503b4af82cd8e268b92ba8ca61d9ec (edit freely; any edit keeps --apply from overwriting it)
; hand-written (pikachu): posters, printer and Surfin' Dude follow Yellow; the surfing minigame is not ported
SummerBeachHouse_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  2,  7, ROUTE_19, 1
	warp_event  3,  7, ROUTE_19, 1

	def_coord_events

	def_bg_events
	bg_event  3,  0, BGEVENT_READ, SummerBeachHousePoster1Script
	bg_event  7,  0, BGEVENT_READ, SummerBeachHousePoster2Script
	bg_event 11,  0, BGEVENT_READ, SummerBeachHousePoster3Script
	bg_event 13,  1, BGEVENT_READ, SummerBeachHousePrinterScript

	def_object_events
	object_event  2,  3, SPRITE_FISHING_GURU, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, SummerBeachHouseSurfinDudeScript, -1
	pokemon_event  5,  3, PIKACHU, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_YELLOW, SummerBeachHousePikachuText, -1

	object_const_def
	const SUMMERBEACHHOUSE_SURFINDUDE
	const SUMMERBEACHHOUSE_PIKACHU

SummerBeachHousePoster1Script:
	; Yellow: the Surfin' Dude's notes only with a surfing Pikachu along
	special CheckPikachuSurfer
	iffalse_jumptext SummerBeachHousePoster1Text2
	jumptext SummerBeachHousePoster1Text1

SummerBeachHousePoster2Script:
	; Yellow: the Surfin' Dude's notes only with a surfing Pikachu along
	special CheckPikachuSurfer
	iffalse_jumptext SummerBeachHousePoster2Text2
	jumptext SummerBeachHousePoster2Text1

SummerBeachHousePoster3Script:
	; Yellow: the Surfin' Dude's notes only with a surfing Pikachu along
	special CheckPikachuSurfer
	iffalse_jumptext SummerBeachHousePoster3Text2
	jumptext SummerBeachHousePoster3Text1

SummerBeachHousePrinterScript:
	; Yellow prints the surfing minigame's high score here; the minigame is
	; not ported (docs/yellow/pikachu.md), so there is never a score to print
	special CheckPikachuSurfer
	iffalse_jumptext SummerBeachHousePrinterText1
	jumptext SummerBeachHousePrinterText2

SummerBeachHouseSurfinDudeScript:
	; Yellow: he offers the surfing minigame when your Pikachu can Surf; the
	; minigame itself is not ported
	faceplayer
	special CheckPikachuSurfer
	iffalse_jumptext SummerBeachHouseSurfinDudeText4
	opentext
	writetext SummerBeachHouseSurfinDudeText1
	yesorno
	jumpopenedtext SummerBeachHouseSurfinDudeText2

SummerBeachHouseSurfinDudeText1:
	text "Whoa!"

	para "Your Pikachu knows"
	line "how to Surf! So,"
	cont "I'm not alone..."

	para "Great! You earned"
	line "the right to Surf"
	cont "with the Dude!"

	para "Give it a go?"
	done

SummerBeachHousePikachuText:
	text "Pikachu: Pikaa"
	done

SummerBeachHousePoster1Text1:
	text "Surfin' Dude's"
	line "scribbles..."

	para "When I shoot the"
	line "tube, the tunes"
	cont "hit the groove!"
	done

SummerBeachHousePoster2Text1:
	text "Surfing Tip 1!"

	para "After flips, line"
	line "the board up with"
	cont "a wave for a cool"
	cont "effect!"
	done

SummerBeachHousePoster3Text1:
	text "Surfing Tip 2!"

	para "Pulling flips in"
	line "a jump is totally"
	cont "rad!"
	done

SummerBeachHousePrinterText1:
	text "It's some sort of"
	line "a machine...@"
	text_end

SummerBeachHouseSurfinDudeText2:
	text "Come Surf anytime,"
	line "my friend!"
	done

SummerBeachHouseSurfinDudeText3:
	text "Wanna go Surf?"
	done

SummerBeachHouseSurfinDudeText4:
	text "Dogs and burgers"
	line "on special today!"
	done

SummerBeachHousePoster1Text2:
	text "30 years of waves!"
	line "Surfin' Dude"
	done

SummerBeachHousePoster2Text2:
	text "Summer Beach House"
	line "#mon welcome!"
	done

SummerBeachHousePoster3Text2:
	text "The sea unites"
	line "all in surfdom!"
	done

SummerBeachHousePrinterText2:
	text "Summer Beach House"
	line "Printer, it says.@"
	text_end

SummerBeachHousePrinterText3:
	text "The Hi-Score is"
	line "shown."

	para "Print it out?"
	done

SummerBeachHousePrinterText4:
	text "Summer Beach House"
	line "Printer, it says."

	para "The Hi-Score is"
	line "shown."

	para "Print it out?"
	done

SummerBeachHousePrinterText5:
	text "Print completed.@"
	text_end

SummerBeachHousePrinterText6:
	text "Print error!@"
	text_end
