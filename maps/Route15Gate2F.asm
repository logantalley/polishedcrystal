Route15Gate2F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  7,  7, ROUTE_15_GATE_1F, 5

	def_coord_events

	def_bg_events
	bg_event  6,  2, BGEVENT_UP, Route15Gate2FBinocularsScript
	bg_event  1,  2, BGEVENT_UP, Route15Gate2FLeftBinocularsScript

	def_object_events
	object_event  4,  2, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, Route15Gate2FOaksAideScript, -1

	object_const_def
	const ROUTE15GATE2F_OAKS_AIDE

Route15Gate2FBinocularsScript:
	jumptext Route15Gate2FBinocularsText

Route15Gate2FLeftBinocularsScript:
	opentext
	writetext Route15Gate2FUpstairsBinocularsText
	cry ARTICUNO
	pokepic ARTICUNO
	waitbutton
	closepokepic
	endtext

Route15Gate2FOaksAideScript:
	checkevent EVENT_GOT_EXP_ALL
	iftrue_jumptextfaceplayer Route15Gate2FOaksAideExpAllText
	faceplayer
	opentext
	writetext Route15Gate2FOaksAideHiText
	yesorno
	iffalse_jumpopenedtext Route15Gate2FOaksAideComeBackText
	setval16 50
	special CountCaught
	iffalse_jumpopenedtext Route15Gate2FOaksAideUhOhText
	writetext Route15Gate2FOaksAideHereYouGoText
	verbosegiveitem EXP_SHARE, iffalse_jumpopenedtext Route15Gate2FOaksAideNoRoomText
	setevent EVENT_GOT_EXP_ALL
	jumpopenedtext Route15Gate2FOaksAideExpAllText

Route15Gate2FOaksAideHiText:
	text "Hi! Remember me?"
	line "I'm Prof.Oak's"
	cont "Aide!"

	para "If you caught 50"
	line "kinds of #mon,"
	cont "I'm supposed to"
	cont "give you an"
	cont "Exp.Share!"

	para "So, <PLAYER>! Have"
	line "you caught at"
	cont "least 50 kinds of"
	cont "#mon?"
	done

Route15Gate2FOaksAideUhOhText:
	text "Let's see..."
	line "Uh-oh! You have"
	cont "caught only @"
	text_decimal wTempDexOwn, 2, 3
	text_start
	cont "kinds of #mon!"

	para "You need 50 kinds"
	line "if you want the"
	cont "Exp.Share."
	done

Route15Gate2FOaksAideComeBackText:
	text "Oh. I see."

	para "When you get 50"
	line "kinds, come back"
	cont "for Exp.Share."
	done

Route15Gate2FOaksAideHereYouGoText:
	text "Great! You have"
	line "caught @"
	text_decimal wTempDexOwn, 2, 3
	text " kinds "
	cont "of #mon!"
	cont "Congratulations!"

	para "Here you go!"
	prompt

Route15Gate2FOaksAideNoRoomText:
	text "Oh! I see you"
	line "don't have any"
	cont "room for the"
	cont "Exp.Share."
	done


Route15Gate2FOaksAideExpAllText:
	text "Exp.Share gives"
	line "EXP points to all"
	cont "the #mon with"
	cont "you, even if they"
	cont "don't fight."

	para "It does, however,"
	line "reduce the amount"
	cont "of EXP for each"
	cont "#mon."

	para "If you don't need"
	line "it, you should "
	cont "store it via PC."
	done

Route15Gate2FBinocularsText:
	text "Looked into the"
	line "binoculars."

	para "It looks like a"
	line "small island!"
	done

Route15Gate2FUpstairsBinocularsText:
	text "Looked into the"
	line "binoculars..."

	para "A large, shining"
	line "bird is flying"
	cont "toward the sea."
	done
