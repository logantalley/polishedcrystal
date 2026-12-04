; yellow-import: generated sha1 99b27639d0016cfc03fac3863c826d06bb1c9e82 (edit freely; any edit keeps --apply from overwriting it)
; TODO(yellow): scripted — 3 item(s); see utils/yellow/README.md
Route18Gate1F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  0,  4, ROUTE_18, 1
	warp_event  0,  5, ROUTE_18, 2
	warp_event  7,  4, ROUTE_18, 3
	warp_event  7,  5, ROUTE_18, 4
	warp_event  6,  8, ROUTE_18_GATE_2F, 1

	def_coord_events

	def_bg_events

	def_object_events
	object_event  4,  1, SPRITE_OFFICER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, Route18Gate1FGuardYouNeedABicycleText, -1

	object_const_def
	const ROUTE18GATE1F_GUARD

Route18Gate1FGuardYouNeedABicycleText:
	text "You need a Bicycle"
	line "for Cycling Road!"
	done

Route18Gate1FGuardCyclingRoadUphillText:
	text "Cycling Road is"
	line "all uphill from"
	cont "here."
	done

Route18Gate1FGuardExcuseMeText:
	text "Excuse me!"
	done
