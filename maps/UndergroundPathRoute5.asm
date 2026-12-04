; yellow-import: generated sha1 a7c6b894d2981047cef0817b7c02a67754ca674f (edit freely; any edit keeps --apply from overwriting it)
; TODO(yellow): scripted — 1 item(s); see utils/yellow/README.md
UndergroundPathRoute5_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  3,  7, ROUTE_5, 4
	warp_event  4,  7, ROUTE_5, 4
	warp_event  4,  4, UNDERGROUND_PATH_NORTH_SOUTH, 1

	def_coord_events

	def_bg_events

	def_object_events
	object_event  2,  3, SPRITE_TWIN, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, UndergroundPathRoute5LittleGirlTodoText, -1

	object_const_def
	const UNDERGROUNDPATHROUTE5_LITTLE_GIRL

UndergroundPathRoute5LittleGirlTodoText:
	; TODO(yellow): placeholder; predef DoInGameTradeDialogue; text UndergroundPathEntranceRoute5_TextScriptEndingText
	text "…"
	done
