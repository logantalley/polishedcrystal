; yellow-import: generated sha1 622a6e3611af1584cddb4fd0c80b8a4455289fe2 (edit freely; any edit keeps --apply from overwriting it)
; TODO(yellow): scripted — 1 item(s); see utils/yellow/README.md
LavenderMart_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  3,  7, LAVENDER_TOWN, 4
	warp_event  4,  7, LAVENDER_TOWN, 4

	def_coord_events

	def_bg_events

	def_object_events
	object_event  0,  5, SPRITE_CLERK, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, pokemart, MARTTYPE_STANDARD, MART_LAVENDER_MART, -1
	object_event  3,  4, SPRITE_POKEFAN_M, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, LavenderMartBaldingGuyText, -1
	object_event  7,  2, SPRITE_ACE_TRAINER_M, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, LavenderMartCooltrainerMReviveText, -1

	object_const_def
	const LAVENDERMART_CLERK
	const LAVENDERMART_BALDING_GUY
	const LAVENDERMART_COOLTRAINER_M

LavenderMartBaldingGuyText:
	text "I'm searching for"
	line "items that raise"
	cont "the abilities of"
	cont "#mon during a"
	cont "single battle."

	para "X Attack, X"
	line "Defend, X Speed"
	cont "and X Special are"
	cont "what I'm after."

	para "Do you know where"
	line "I can get them?"
	done

LavenderMartCooltrainerMReviveText:
	text "You know Revive?"
	line "It revives any"
	cont "fainted #mon!"
	done

LavenderMartCooltrainerMNuggetText:
	text "I found a Nugget"
	line "in the mountains."

	para "I thought it was"
	line "useless, but it"
	cont "sold for ¥5000!"
	done
