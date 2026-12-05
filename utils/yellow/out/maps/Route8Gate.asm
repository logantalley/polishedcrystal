; yellow-import: generated sha1 1640032595681d65d91c74eebd5ec5ca89abc2e3 (edit freely; any edit keeps --apply from overwriting it)
; TODO(yellow): scripted — 3 item(s); see utils/yellow/README.md
Route8Gate_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  0,  3, ROUTE_8, 2
	warp_event  0,  4, ROUTE_8, 2
	warp_event  5,  3, ROUTE_8, 4
	warp_event  5,  4, ROUTE_8, 4

	def_coord_events

	def_bg_events

	def_object_events
	object_event  2,  1, SPRITE_OFFICER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, Route8Gate_SaffronGateGuardTodoText, -1

	object_const_def
	const ROUTE8GATE_GUARD

Route8Gate_SaffronGateGuardTodoText:
	; TODO(yellow): placeholder; farcall RemoveGuardDrink; text SaffronGateGuardGeeImThirstyText; call Route5GateMovePlayerUpScript; text SaffronGateGuardGiveDrinkText; text SaffronGateGuardThanksForTheDrinkText
	text "…"
	done
