; yellow-import: generated sha1 7581945661b26938307e75ee0bb93b50e0b3549b (edit freely; any edit keeps --apply from overwriting it)
; TODO(yellow): scripted — 3 item(s); see utils/yellow/README.md
Route12Gate2F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  7,  7, ROUTE_12_GATE_1F, 5

	def_coord_events

	def_bg_events
	bg_event  1,  2, BGEVENT_READ, Route12Gate2FLeftBinocularsScript
	bg_event  6,  2, BGEVENT_READ, Route12Gate2FRightBinocularsScript

	def_object_events
	object_event  3,  4, SPRITE_PICNICKER, SPRITEMOVEDATA_WALK_UP_DOWN, 1, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, Route12Gate2FBrunetteGirlYouCanHaveThisText, -1

	object_const_def
	const ROUTE12GATE2F_BRUNETTE_GIRL

; yellow: Route12Gate2F_Script also calls: DisableAutoTextBoxDrawing

Route12Gate2FLeftBinocularsScript:
; TODO(yellow): scripted in Yellow (Route12Gate2FLeftBinocularsText): text .Text; jp GateUpstairsScript_PrintIfFacingUp; text _Route12Gate2FLeftBinocularsText
	jumptext Route12Gate2FLeftBinocularsText

Route12Gate2FRightBinocularsScript:
; TODO(yellow): scripted in Yellow (Route12Gate2FRightBinocularsText): text .Text; jp GateUpstairsScript_PrintIfFacingUp; text _Route12Gate2FRightBinocularsText
	jumptext Route12Gate2FRightBinocularsText

Route12Gate2FBrunetteGirlYouCanHaveThisText:
	text "My #mon's"
	line "ashes are stored"
	cont "in #mon Tower."

	para "You can have this"
	line "TM. I don't need"
	cont "it anymore..."
	prompt

Route12Gate2FLeftBinocularsText:
	text "Looked into the"
	line "binoculars."

	para "A man fishing!"
	done

Route12Gate2FRightBinocularsText:
	text "Looked into the"
	line "binoculars."

	para "It's #mon Tower!"
	done

Route12Gate2FBrunetteGirlReceivedTM39Text:
	text "<PLAYER> received"
	line "TM39!@"
	text_end

Route12Gate2FBrunetteGirlTM39ExplanationText:
	text "TM39 is a move"
	line "called Swift."

	para "It's very accurate,"
	line "so use it during"
	cont "battles you can't"
	cont "afford to lose."
	done

Route12Gate2FBrunetteGirlTM39NoRoomText:
	text "You don't have"
	line "room for this."
	done
