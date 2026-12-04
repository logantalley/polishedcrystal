; yellow-import: generated sha1 0ddbd14ce94926510608a5f87667458903e991fd (edit freely; any edit keeps --apply from overwriting it)
; TODO(yellow): scripted — 3 item(s); see utils/yellow/README.md
Route15Gate2F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  7,  7, ROUTE_15_GATE_1F, 5

	def_coord_events

	def_bg_events
	bg_event  6,  2, BGEVENT_READ, Route15Gate2FBinocularsScript
	bg_event  1,  2, BGEVENT_READ, Route15Gate2FHiddenRoute15GateLeftBinocularsScript

	def_object_events
	object_event  4,  2, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, Route15Gate2FOaksAideExpAllText, -1

	object_const_def
	const ROUTE15GATE2F_OAKS_AIDE

; yellow: Route15Gate2F_Script also calls: DisableAutoTextBoxDrawing

Route15Gate2FBinocularsScript:
; TODO(yellow): scripted in Yellow (Route15Gate2FBinocularsText): text .Text; jp GateUpstairsScript_PrintIfFacingUp; text _Route15Gate2FBinocularsText
	jumptext Route15Gate2FBinocularsText

Route15Gate2FHiddenRoute15GateLeftBinocularsScript:
; TODO(yellow): hidden event Route15GateLeftBinoculars, SPRITE_FACING_UP
	end

Route15Gate2FOaksAideExpAllText:
	text "EXP.All gives"
	line "EXP points to all"
	cont "the #mon with"
	cont "you, even if they"
	cont "don't fight."

	para "It does, however,"
	line "reduce the amount"
	cont "of EXP for each"
	cont "#mon."

	para "If you don't need"
	line "it, you should "
	cont "store it via PC."
	done

Route15Gate2FBinocularsText:
	text "Looked into the"
	line "binoculars."

	para "It looks like a"
	line "small island!"
	done
