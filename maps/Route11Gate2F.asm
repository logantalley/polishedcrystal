; yellow-import: generated sha1 2718b7d3f35da1e0533330d7b5af8058f9647b37 (edit freely; any edit keeps --apply from overwriting it)
; TODO(yellow): scripted — 4 item(s); see utils/yellow/README.md
Route11Gate2F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  7,  7, ROUTE_11_GATE_1F, 5

	def_coord_events

	def_bg_events
	bg_event  1,  2, BGEVENT_READ, Route11Gate2FLeftBinocularsScript
	bg_event  6,  2, BGEVENT_READ, Route11Gate2FRightBinocularsScript

	def_object_events
	object_event  4,  2, SPRITE_YOUNGSTER, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 1, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, Route11Gate2FYoungsterTodoText, -1
	object_event  2,  6, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, Route11Gate2FOaksAideItemfinderDescriptionText, -1

	object_const_def
	const ROUTE11GATE2F_YOUNGSTER
	const ROUTE11GATE2F_OAKS_AIDE

; yellow: Route11Gate2F_Script also calls: DisableAutoTextBoxDrawing

Route11Gate2FLeftBinocularsScript:
; TODO(yellow): scripted in Yellow (Route11Gate2FLeftBinocularsText): jp GateUpstairsScript_PrintIfFacingUp; checks EVENT_BEAT_ROUTE12_SNORLAX; text .SnorlaxText; text .NoSnorlaxText; text _Route11Gate2FLeftBinocularsSnorlaxText; text _Route11Gate2FLeftBinocularsNoSnorlaxText
	jumptext Route11Gate2FLeftBinocularsSnorlaxText

Route11Gate2FRightBinocularsScript:
; TODO(yellow): scripted in Yellow (Route11Gate2FRightBinocularsText): text .Text; jp GateUpstairsScript_PrintIfFacingUp; text _Route11Gate2FRightBinocularsText
	jumptext Route11Gate2FRightBinocularsText

Route11Gate2FYoungsterTodoText:
	; TODO(yellow): placeholder; predef DoInGameTradeDialogue
	text "…"
	done

Route11Gate2FOaksAideItemfinderDescriptionText:
	text "There are items on"
	line "the ground that"
	cont "can't be seen."

	para "Itemfinder will"
	line "detect an item"
	cont "close to you."

	para "It can't pinpoint"
	line "it, so you have"
	cont "to look yourself!"
	done

Route11Gate2FLeftBinocularsSnorlaxText:
	text "Looked into the"
	line "binoculars."

	para "A big #mon is"
	line "asleep on a road!"
	done

Route11Gate2FRightBinocularsText:
	text "Looked into the"
	line "binoculars."

	para "The only way to"
	line "get from Cerulean"
	cont "City to Lavender"
	cont "is by way of the"
	cont "Rock Tunnel."
	done

Route11Gate2FLeftBinocularsNoSnorlaxText:
	text "Looked into the"
	line "binoculars."

	para "It's a beautiful"
	line "view!"
	done
