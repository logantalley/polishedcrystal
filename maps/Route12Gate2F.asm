Route12Gate2F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  7,  7, ROUTE_12_GATE_1F, 5

	def_coord_events

	def_bg_events
	bg_event  1,  2, BGEVENT_UP, Route12Gate2FLeftBinocularsScript
	bg_event  6,  2, BGEVENT_UP, Route12Gate2FRightBinocularsScript

	def_object_events
	object_event  3,  4, SPRITE_PICNICKER, SPRITEMOVEDATA_WALK_UP_DOWN, 1, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, Route12Gate2FBrunetteGirlScript, -1

	object_const_def
	const ROUTE12GATE2F_BRUNETTE_GIRL

Route12Gate2FLeftBinocularsScript:
	jumptext Route12Gate2FLeftBinocularsText

Route12Gate2FRightBinocularsScript:
	jumptext Route12Gate2FRightBinocularsText

Route12Gate2FBrunetteGirlScript:
	checkevent EVENT_GOT_TM39
	iftrue_jumptextfaceplayer Route12Gate2FBrunetteGirlTM39ExplanationText
	faceplayer
	opentext
	writetext Route12Gate2FBrunetteGirlYouCanHaveThisText
	verbosegivetmhm TM_SWIFT
	setevent EVENT_GOT_TM39
	endtext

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

Route12Gate2FBrunetteGirlTM39ExplanationText:
	text "TM39 is a move"
	line "called Swift."

	para "It's very accurate,"
	line "so use it during"
	cont "battles you can't"
	cont "afford to lose."
	done
