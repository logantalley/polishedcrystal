Route2Gate_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  4,  0, ROUTE_2, 4
	warp_event  5,  0, ROUTE_2, 4
	warp_event  4,  7, ROUTE_2, 5
	warp_event  5,  7, ROUTE_2, 5

	def_coord_events

	def_bg_events

	def_object_events
	object_event  1,  4, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, Route2GateOaksAideScript, -1
	object_event  5,  4, SPRITE_YOUNGSTER, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 1, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, Route2GateYoungsterText, -1

	object_const_def
	const ROUTE2GATE_OAKS_AIDE
	const ROUTE2GATE_YOUNGSTER

Route2GateOaksAideScript:
	faceplayer
	checkevent EVENT_GOT_HM05
	iftrue_jumptext Route2GateOaksAideFlashExplanationText
	opentext
	writetext Route2GateOaksAideHiText
	yesorno
	iffalse_jumpopenedtext Route2GateOaksAideComeBackText
	special YellowCountDexOwned
	ifless 10, .not_enough
	writetext Route2GateOaksAideHereYouGoText
	waitbutton
	; Yellow HM05 Flash -> PC TM Flash
	verbosegivetmhm TM_FLASH
	setevent EVENT_GOT_HM05
	jumpopenedtext Route2GateOaksAideFlashExplanationText

.not_enough
	jumpopenedtext Route2GateOaksAideUhOhText

Route2GateOaksAideHiText:
	text "Hi! Remember me?"
	line "I'm Prof.Oak's"
	cont "Aide!"

	para "If you caught 10"
	line "kinds of #mon,"
	cont "I'm supposed to"
	cont "give you a"
	cont "TM Flash!"

	para "So, <PLAYER>! Have"
	line "you caught at"
	cont "least 10 kinds of"
	cont "#mon?"
	done

Route2GateOaksAideUhOhText:
	text "Let's see…"
	line "Uh-oh! You have"
	cont "caught only @"
	text_decimal hScriptVar, 1, 3
	text_start
	cont "kinds of #mon!"

	para "You need 10 kinds"
	line "if you want the"
	cont "TM Flash."
	done

Route2GateOaksAideComeBackText:
	text "Oh. I see."

	para "When you get 10"
	line "kinds, come back"
	cont "for TM Flash."
	done

Route2GateOaksAideHereYouGoText:
	text "Great! You have"
	line "caught @"
	text_decimal hScriptVar, 1, 3
	text " kinds "
	cont "of #mon!"
	cont "Congratulations!"

	para "Here you go!"
	done

Route2GateOaksAideFlashExplanationText:
	text "Flash"
	line "lights even the"
	cont "darkest dungeons."
	done

Route2GateYoungsterText:
	text "Once a #mon"
	line "learns Flash, you"
	cont "can get through"
	cont "Rock Tunnel."
	done
