Route18Gate2F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  7,  7, ROUTE_18_GATE_1F, 5

	def_coord_events

	def_bg_events
	bg_event  1,  2, BGEVENT_UP, Route18Gate2FLeftBinocularsScript
	bg_event  6,  2, BGEVENT_UP, Route18Gate2FRightBinocularsScript

	def_object_events
	object_event  4,  2, SPRITE_BAKER, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 1, -1, 0, OBJECTTYPE_SCRIPT, 0, Route18Gate2FCookScript, -1

	object_const_def
	const ROUTE18GATE2F_COOK

Route18Gate2FLeftBinocularsScript:
	jumptext Route18Gate2FLeftBinocularsText

Route18Gate2FRightBinocularsScript:
	jumptext Route18Gate2FRightBinocularsText

Route18Gate2FCookScript:
	faceplayer
	opentext
	trade NPC_TRADE_SPIKE
	waitendtext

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
