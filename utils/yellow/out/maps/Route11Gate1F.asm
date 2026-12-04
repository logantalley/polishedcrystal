; yellow-import: generated sha1 b28481a5a00fc6688491ee5763a1b20486dc207c (edit freely; any edit keeps --apply from overwriting it)
Route11Gate1F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  0,  4, ROUTE_11, 1
	warp_event  0,  5, ROUTE_11, 2
	warp_event  7,  4, ROUTE_11, 3
	warp_event  7,  5, ROUTE_11, 4
	warp_event  6,  8, ROUTE_11_GATE_2F, 1

	def_coord_events

	def_bg_events

	def_object_events
	object_event  4,  1, SPRITE_OFFICER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, Route11Gate1FGuardText, -1

	object_const_def
	const ROUTE11GATE1F_GUARD

Route11Gate1FGuardText:
	text "When you catch"
	line "lots of #mon,"
	cont "isn't it hard to"
	cont "think up names?"

	para "In Lavender Town,"
	line "there's a man who"
	cont "rates #mon"
	cont "nicknames."

	para "He'll help you"
	line "rename them too!"
	done
