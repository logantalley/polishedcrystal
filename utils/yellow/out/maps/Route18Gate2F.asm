; yellow-import: generated sha1 7a2360cd245990f77540cb6c09d1d7420e5825e2 (edit freely; any edit keeps --apply from overwriting it)
; TODO(yellow): scripted — 3 item(s); see utils/yellow/README.md
Route18Gate2F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  7,  7, ROUTE_18_GATE_1F, 5

	def_coord_events

	def_bg_events
	bg_event  1,  2, BGEVENT_READ, Route18Gate2FLeftBinocularsScript
	bg_event  6,  2, BGEVENT_READ, Route18Gate2FRightBinocularsScript

	def_object_events
	object_event  4,  2, SPRITE_BAKER, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 1, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, Route18Gate2FCookTodoText, -1

	object_const_def
	const ROUTE18GATE2F_COOK

; yellow: Route18Gate2F_Script also calls: DisableAutoTextBoxDrawing

Route18Gate2FLeftBinocularsScript:
; TODO(yellow): scripted in Yellow (Route18Gate2FLeftBinocularsText): text .Text; jp GateUpstairsScript_PrintIfFacingUp; text _Route18Gate2FLeftBinocularsText
	jumptext Route18Gate2FLeftBinocularsText

Route18Gate2FRightBinocularsScript:
; TODO(yellow): scripted in Yellow (Route18Gate2FRightBinocularsText): text .Text; jp GateUpstairsScript_PrintIfFacingUp; text _Route18Gate2FRightBinocularsText
	jumptext Route18Gate2FRightBinocularsText

Route18Gate2FCookTodoText:
	; TODO(yellow): placeholder; predef DoInGameTradeDialogue
	text "…"
	done

Route18Gate2FLeftBinocularsText:
	text "Looked into the"
	line "binoculars."

	para "Pallet Town is in"
	line "the west!"
	done

Route18Gate2FRightBinocularsText:
	text "Looked into the"
	line "binoculars."

	para "There are people"
	line "swimming!"
	done
