; yellow-import: generated sha1 f7f565dd84a5838fcb0cc14d2488cfeedaa39832 (edit freely; any edit keeps --apply from overwriting it)
; TODO(yellow): scripted — 3 item(s); see utils/yellow/README.md
Route7Gate_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  0,  3, ROUTE_7, 4
	warp_event  0,  4, ROUTE_7, 4
	warp_event  5,  3, ROUTE_7, 2
	warp_event  5,  4, ROUTE_7, 2

	def_coord_events

	def_bg_events

	def_object_events
	object_event  3,  1, SPRITE_OFFICER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, Route7Gate_SaffronGateGuardTodoText, -1

	object_const_def
	const ROUTE7GATE_GUARD

Route7Gate_SaffronGateGuardTodoText:
	; TODO(yellow): placeholder; farcall RemoveGuardDrink; text SaffronGateGuardGeeImThirstyText; call Route5GateMovePlayerUpScript; text SaffronGateGuardGiveDrinkText; text SaffronGateGuardThanksForTheDrinkText
	text "…"
	done
