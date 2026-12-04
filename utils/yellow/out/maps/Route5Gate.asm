; yellow-import: generated sha1 0d4d6d478348ed095af98d0fc8c8cb90ebfff2a9 (edit freely; any edit keeps --apply from overwriting it)
; TODO(yellow): scripted — 3 item(s); see utils/yellow/README.md
Route5Gate_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  3,  5, ROUTE_5, 3
	warp_event  4,  5, ROUTE_5, 3
	warp_event  3,  0, ROUTE_5, 2
	warp_event  4,  0, ROUTE_5, 1

	def_coord_events

	def_bg_events

	def_object_events
	object_event  1,  3, SPRITE_OFFICER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, SaffronGateGuardTodoText, -1

	object_const_def
	const ROUTE5GATE_GUARD

SaffronGateGuardTodoText:
	; TODO(yellow): placeholder; farcall RemoveGuardDrink; text SaffronGateGuardGeeImThirstyText; call Route5GateMovePlayerUpScript; text SaffronGateGuardGiveDrinkText; text SaffronGateGuardThanksForTheDrinkText
	text "…"
	done

SaffronGateGuardGeeImThirstyText:
	text "I'm on guard duty."
	line "Gee, I'm thirsty,"
	cont "though!"

	para "Oh, wait there,"
	line "the road's closed."
	done

SaffronGateGuardImParchedText:
	text "Whoa, boy!"
	line "I'm parched!"
	cont "..."
	cont "Huh? I can have"
	cont "this drink?"
	cont "Gee, thanks!@"
	text_end

SaffronGateGuardYouCanGoOnThroughText:
	text ""

	para "..."
	line "Glug, glug..."
	cont "..."
	cont "Gulp..."
	cont "If you want to go"
	cont "to Saffron City..."
	cont "..."
	cont "You can go on"
	cont "through. I'll"
	cont "share this with"
	cont "the other guards!"
	done

SaffronGateGuardThanksForTheDrinkText:
	text "Hi, thanks for"
	line "the cool drinks!"
	done
