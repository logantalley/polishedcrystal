Route11Gate2F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  7,  7, ROUTE_11_GATE_1F, 5

	def_coord_events

	def_bg_events
	bg_event  1,  2, BGEVENT_UP, Route11Gate2FLeftBinocularsScript
	bg_event  6,  2, BGEVENT_UP, Route11Gate2FRightBinocularsScript

	def_object_events
	object_event  4,  2, SPRITE_YOUNGSTER, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 1, -1, 0, OBJECTTYPE_SCRIPT, 0, Route11Gate2FYoungsterScript, -1
	object_event  2,  6, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, Route11Gate2FOaksAideScript, -1

	object_const_def
	const ROUTE11GATE2F_YOUNGSTER
	const ROUTE11GATE2F_OAKS_AIDE

Route11Gate2FLeftBinocularsScript:
	checkevent EVENT_BEAT_ROUTE12_SNORLAX
	iftrue_jumptext Route11Gate2FLeftBinocularsNoSnorlaxText
	jumptext Route11Gate2FLeftBinocularsSnorlaxText

Route11Gate2FRightBinocularsScript:
	jumptext Route11Gate2FRightBinocularsText

Route11Gate2FYoungsterScript:
	faceplayer
	opentext
	trade NPC_TRADE_GURIO
	waitendtext

Route11Gate2FOaksAideScript:
	checkevent EVENT_GOT_ITEMFINDER
	iftrue_jumptextfaceplayer Route11Gate2FOaksAideItemfinderDescriptionText
	faceplayer
	opentext
	writetext Route11Gate2FOaksAideHiText
	yesorno
	iffalse_jumpopenedtext Route11Gate2FOaksAideComeBackText
	setval16 30
	special CountCaught
	iffalse_jumpopenedtext Route11Gate2FOaksAideUhOhText
	writetext Route11Gate2FOaksAideHereYouGoText
	verbosegivekeyitem ITEMFINDER
	setevent EVENT_GOT_ITEMFINDER
	jumpopenedtext Route11Gate2FOaksAideItemfinderDescriptionText

Route11Gate2FOaksAideHiText:
	text "Hi! Remember me?"
	line "I'm Prof.Oak's"
	cont "Aide!"

	para "If you caught 30"
	line "kinds of #mon,"
	cont "I'm supposed to"
	cont "give you an"
	cont "Itemfinder!"

	para "So, <PLAYER>! Have"
	line "you caught at"
	cont "least 30 kinds of"
	cont "#mon?"
	done

Route11Gate2FOaksAideUhOhText:
	text "Let's see..."
	line "Uh-oh! You have"
	cont "caught only @"
	text_decimal wTempDexOwn, 2, 3
	text_start
	cont "kinds of #mon!"

	para "You need 30 kinds"
	line "if you want the"
	cont "Itemfinder."
	done

Route11Gate2FOaksAideComeBackText:
	text "Oh. I see."

	para "When you get 30"
	line "kinds, come back"
	cont "for Itemfinder."
	done

Route11Gate2FOaksAideHereYouGoText:
	text "Great! You have"
	line "caught @"
	text_decimal wTempDexOwn, 2, 3
	text " kinds "
	cont "of #mon!"
	cont "Congratulations!"

	para "Here you go!"
	prompt

Route11Gate2FOaksAideNoRoomText:
	text "Oh! I see you"
	line "don't have any"
	cont "room for the"
	cont "Itemfinder."
	done

Route11Gate2FOaksAideItemfinderDescriptionText:
	text "There are items on"
	line "the ground that"
	cont "can't be seen."

	para "Itemfinder will"
	line "detect an item"
	cont "close to you."

	para "It can't pinpoint"
	line "it, so you have"
	cont "to look yourself!"
	done

Route11Gate2FLeftBinocularsSnorlaxText:
	text "Looked into the"
	line "binoculars."

	para "A big #mon is"
	line "asleep on a road!"
	done

Route11Gate2FRightBinocularsText:
	text "Looked into the"
	line "binoculars."

	para "The only way to"
	line "get from Cerulean"
	cont "City to Lavender"
	cont "is by way of the"
	cont "Rock Tunnel."
	done

Route11Gate2FLeftBinocularsNoSnorlaxText:
	text "Looked into the"
	line "binoculars."

	para "It's a beautiful"
	line "view!"
	done
