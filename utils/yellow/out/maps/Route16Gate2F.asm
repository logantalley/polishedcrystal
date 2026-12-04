; yellow-import: generated sha1 9e0f6b844f6c365969b7ed1203f7091766ad3fd9 (edit freely; any edit keeps --apply from overwriting it)
; TODO(yellow): scripted — 2 item(s); see utils/yellow/README.md
Route16Gate2F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  7,  7, ROUTE_16_GATE_1F, 9

	def_coord_events

	def_bg_events
	bg_event  1,  2, BGEVENT_READ, Route16Gate2FLeftBinocularsScript
	bg_event  6,  2, BGEVENT_READ, Route16Gate2FRightBinocularsScript

	def_object_events
	object_event  4,  2, SPRITE_CHILD, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, Route16Gate2FLittleBoyText, -1
	object_event  2,  5, SPRITE_TWIN, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 1, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, Route16Gate2FLittleGirlText, -1

	object_const_def
	const ROUTE16GATE2F_LITTLE_BOY
	const ROUTE16GATE2F_LITTLE_GIRL

; yellow: Route16Gate2F_Script also calls: DisableAutoTextBoxDrawing

Route16Gate2FLeftBinocularsScript:
; TODO(yellow): scripted in Yellow (Route16Gate2FLeftBinocularsText): text .Text; jp GateUpstairsScript_PrintIfFacingUp; text _Route16Gate2FLeftBinocularsText
	jumptext Route16Gate2FLeftBinocularsText

Route16Gate2FRightBinocularsScript:
; TODO(yellow): scripted in Yellow (Route16Gate2FRightBinocularsText): text .Text; jp GateUpstairsScript_PrintIfFacingUp; text _Route16Gate2FRightBinocularsText
	jumptext Route16Gate2FRightBinocularsText

Route16Gate2FLittleBoyText:
	text "I'm going for a"
	line "ride with my girl"
	cont "friend!"
	done

Route16Gate2FLittleGirlText:
	text "We're going"
	line "riding together!"
	done

Route16Gate2FLeftBinocularsText:
	text "Looked into the"
	line "binoculars."

	para "It's Celadon Dept."
	line "Store!"
	done

Route16Gate2FRightBinocularsText:
	text "Looked into the"
	line "binoculars."

	para "There's a long"
	line "path over water!"
	done
