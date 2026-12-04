; yellow-import: generated sha1 9258fd54f9dc1f551e0b5d8eb6009583bfe8e06c (edit freely; any edit keeps --apply from overwriting it)
; TODO(yellow): scripted — 3 item(s); see utils/yellow/README.md
Route22Gate_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  4,  7, ROUTE_22, 1
	warp_event  5,  7, ROUTE_22, 1
	warp_event  4,  0, ROUTE_23, 1
	warp_event  5,  0, ROUTE_23, 1

	def_coord_events

	def_bg_events

	def_object_events
	object_event  6,  2, SPRITE_OFFICER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, Route22GateGuardTodoText, -1

	object_const_def
	const ROUTE22GATE_GUARD

Route22GateGuardTodoText:
	; TODO(yellow): placeholder; text Route22GateGuardNoBoulderbadgeText; call Route22GateMovePlayerDownScript; text Route22GateGuardGoRightAheadText
	text "…"
	done

Route22GateGuardNoBoulderbadgeText:
	text "Only truly skilled"
	line "trainers are"
	cont "allowed through."

	para "You don't have the"
	line "Boulderbadge yet!@"
	text_end

Route22GateGuardICantLetYouPassText:
	text ""

	para "The rules are"
	line "rules. I can't"
	cont "let you pass."
	done

Route22GateGuardGoRightAheadText:
	text "Oh! That is the"
	line "Boulderbadge!"
	cont "Go right ahead!@"
	text_end
