; yellow-import: generated sha1 dd87206b0081d49b061f7666d02251e09179a9dc (edit freely; any edit keeps --apply from overwriting it)
; TODO(yellow): scripted — 8 item(s); see utils/yellow/README.md
Route23_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  7, 139, ROUTE_22_GATE, 3
	warp_event  8, 139, ROUTE_22_GATE, 4
	warp_event  4, 31, VICTORY_ROAD_1F, 1
	warp_event 14, 31, VICTORY_ROAD_2F, 2

	def_coord_events

	def_bg_events
	bg_event  3, 33, BGEVENT_JUMPTEXT, Route23VictoryRoadGateSignText
	bg_event  9, 44, BGEVENT_ITEM + FULL_RESTORE, EVENT_ROUTE_23_HIDDEN_FULL_RESTORE
	bg_event 19, 70, BGEVENT_ITEM + ULTRA_BALL, EVENT_ROUTE_23_HIDDEN_ULTRA_BALL
	bg_event  8, 90, BGEVENT_ITEM + MAX_ETHER, EVENT_ROUTE_23_HIDDEN_MAX_ETHER

	def_object_events
	object_event  4, 35, SPRITE_OFFICER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, Route23Guard1TodoText, -1
	object_event 10, 56, SPRITE_OFFICER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, Route23Guard2TodoText, -1
	object_event  8, 85, SPRITE_SWIMMER_GUY, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, Route23Swimmer1TodoText, -1
	object_event 11, 96, SPRITE_SWIMMER_GUY, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, Route23Swimmer2TodoText, -1
	object_event 12, 105, SPRITE_OFFICER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, Route23Guard3TodoText, -1
	object_event  8, 119, SPRITE_OFFICER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, Route23Guard4TodoText, -1
	object_event  8, 136, SPRITE_OFFICER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, Route23Guard5TodoText, -1

	object_const_def
	const ROUTE23_GUARD1
	const ROUTE23_GUARD2
	const ROUTE23_SWIMMER1
	const ROUTE23_SWIMMER2
	const ROUTE23_GUARD3
	const ROUTE23_GUARD4
	const ROUTE23_GUARD5

; yellow: Route23_Script also calls: Route23SetVictoryRoadBoulders

Route23Guard1TodoText:
	; TODO(yellow): placeholder; call Route23CheckForBadgeScript
	text "…"
	done

Route23Guard2TodoText:
	; TODO(yellow): placeholder; call Route23CheckForBadgeScript
	text "…"
	done

Route23Swimmer1TodoText:
	; TODO(yellow): placeholder; call Route23CheckForBadgeScript
	text "…"
	done

Route23Swimmer2TodoText:
	; TODO(yellow): placeholder; call Route23CheckForBadgeScript
	text "…"
	done

Route23Guard3TodoText:
	; TODO(yellow): placeholder; call Route23CheckForBadgeScript
	text "…"
	done

Route23Guard4TodoText:
	; TODO(yellow): placeholder; call Route23CheckForBadgeScript
	text "…"
	done

Route23Guard5TodoText:
	; TODO(yellow): placeholder; call Route23CheckForBadgeScript
	text "…"
	done

Route23VictoryRoadGateSignText:
	text "Victory Road Gate"
	line "- #mon League"
	done

Route23YouDontHaveTheBadgeYetText:
	; TODO(yellow): text_ram wNameBuffer -> wStringBuffer1 (verify)
	; TODO(yellow): text_ram wNameBuffer -> wStringBuffer1 (verify)
	text "You can pass here"
	line "only if you have"
	cont "the @"
	text_ram wStringBuffer1
	text "!"

	para "You don't have the"
	line "@"
	text_ram wStringBuffer1
	text " yet!"

	para "You have to have"
	line "it to get to"
	cont "#mon League!@"
	text_end

Route23OhThatIsTheBadgeText:
	; TODO(yellow): text_ram wNameBuffer -> wStringBuffer1 (verify)
	; TODO(yellow): text_ram wNameBuffer -> wStringBuffer1 (verify)
	text "You can pass here"
	line "only if you have"
	cont "the @"
	text_ram wStringBuffer1
	text "!"

	para "Oh! That is the"
	line "@"
	text_ram wStringBuffer1
	text "!@"
	text_end

Route23GoRightAheadText:
	text ""

	para "OK then! Please,"
	line "go right ahead!"
	done
