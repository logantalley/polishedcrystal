; yellow-import: generated sha1 55b1a42b2d6c2de75131223025bf2bc1b1b90308 (edit freely; any edit keeps --apply from overwriting it)
Route15Gate1F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  0,  4, ROUTE_15, 1
	warp_event  0,  5, ROUTE_15, 2
	warp_event  7,  4, ROUTE_15, 3
	warp_event  7,  5, ROUTE_15, 4
	warp_event  6,  8, ROUTE_15_GATE_2F, 1

	def_coord_events

	def_bg_events

	def_object_events
	object_event  4,  1, SPRITE_OFFICER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, Route15Gate1FGuardText, -1

	object_const_def
	const ROUTE15GATE1F_GUARD

Route15Gate1FGuardText:
	text "Are you working"
	line "on a #Dex?"

	para "Prof.Oak's Aide"
	line "came by here."
	done
