; yellow-import: generated sha1 9c013619135793545965ad2110c5bb6b2054f18c (edit freely; any edit keeps --apply from overwriting it)
; TODO(yellow): scripted — 1 item(s); see utils/yellow/README.md
Route2TradeHouse_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  2,  7, ROUTE_2, 3
	warp_event  3,  7, ROUTE_2, 3

	def_coord_events

	def_bg_events

	def_object_events
	object_event  2,  4, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, Route2TradeHouseScientistText, -1
	object_event  4,  1, SPRITE_GAMEBOY_KID, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, Route2TradeHouseGameboyKidTodoText, -1

	object_const_def
	const ROUTE2TRADEHOUSE_SCIENTIST
	const ROUTE2TRADEHOUSE_GAMEBOY_KID

Route2TradeHouseScientistText:
	text "A fainted #mon"
	line "can't fight. But, "
	cont "it can still use "
	cont "moves like Cut!"
	done

Route2TradeHouseGameboyKidTodoText:
	; TODO(yellow): placeholder; predef DoInGameTradeDialogue
	text "…"
	done
