; Yellow's Route2_Script only enables auto text boxes: nothing more to port.
Route2_MapScriptHeader:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_TILES, Route2CutTreeCallback

	def_warp_events
	warp_event 12,  9, DIGLETTS_CAVE_ROUTE_2, 1
	warp_event  3, 11, VIRIDIAN_FOREST_NORTH_GATE, 2
	warp_event 15, 19, ROUTE_2_TRADE_HOUSE, 1
	warp_event 16, 35, ROUTE_2_GATE, 2
	warp_event 15, 39, ROUTE_2_GATE, 3
	warp_event  3, 43, VIRIDIAN_FOREST_SOUTH_GATE, 3
	warp_event 17, 35, ROUTE_2_GATE, 2

	def_coord_events

	def_bg_events
	bg_event  5, 65, BGEVENT_JUMPTEXT, Route2SignText
	bg_event 11, 11, BGEVENT_JUMPTEXT, Route2DiglettsCaveSignText

	def_object_events
	itemball_event 13, 54, MOON_STONE, 1, EVENT_ROUTE_2_MOON_STONE
	itemball_event 13, 45, HP_UP, 1, EVENT_ROUTE_2_HP_UP
	cuttree_event  5, 10, -1
	cuttree_event 15, 22, -1
	cuttree_event  5, 38, -1
	cuttree_event 12, 52, -1
	cuttree_event 12, 60, -1
	cuttree_event 12, 68, -1

	object_const_def
	const ROUTE2_MOON_STONE
	const ROUTE2_HP_UP
	const ROUTE2_CUT_TREE1
	const ROUTE2_CUT_TREE2
	const ROUTE2_CUT_TREE3
	const ROUTE2_CUT_TREE4
	const ROUTE2_CUT_TREE5
	const ROUTE2_CUT_TREE6

Route2SignText:
	text "Route 2"
	line "Viridian City -"
	cont "Pewter City"
	done

Route2DiglettsCaveSignText:
	text "Diglett's Cave"
	done

Route2CutTreeCallback:
	; Yellow swaps the cut tree's block; PC puts a cut tree object on the cut block
	changeblock  4, 10, $6d
	changeblock 14, 22, $6d
	changeblock  4, 38, $6d
	changeblock 12, 52, $6f
	changeblock 12, 60, $6f
	changeblock 12, 68, $6f
	endcallback
