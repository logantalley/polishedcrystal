; yellow-import: generated sha1 529ed247406b400964359a17e6b6a59bcb224385 (edit freely; any edit keeps --apply from overwriting it)
; TODO(yellow): scripted — 3 item(s); see utils/yellow/README.md
Route6Gate_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  3,  5, ROUTE_6, 3
	warp_event  4,  5, ROUTE_6, 3
	warp_event  3,  0, ROUTE_6, 2
	warp_event  4,  0, ROUTE_6, 2

	def_coord_events

	def_bg_events

	def_object_events
	object_event  6,  2, SPRITE_OFFICER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, Route6Gate_SaffronGateGuardTodoText, -1

	object_const_def
	const ROUTE6GATE_GUARD

Route6Gate_SaffronGateGuardTodoText:
	; TODO(yellow): placeholder; farcall RemoveGuardDrink; text SaffronGateGuardGeeImThirstyText; call Route5GateMovePlayerUpScript; text SaffronGateGuardGiveDrinkText; text SaffronGateGuardThanksForTheDrinkText
	text "…"
	done
