; yellow-import: generated sha1 266316eaef1ec82f78fe58a6b5c34c9e9a6201ee (edit freely; any edit keeps --apply from overwriting it)
Route12Gate1F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  4,  0, ROUTE_12, 1
	warp_event  5,  0, ROUTE_12, 2
	warp_event  4,  7, ROUTE_12, 3
	warp_event  5,  7, ROUTE_12, 3
	warp_event  8,  6, ROUTE_12_GATE_2F, 1

	def_coord_events

	def_bg_events

	def_object_events
	object_event  1,  3, SPRITE_OFFICER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, Route12Gate1FGuardText, -1

	object_const_def
	const ROUTE12GATE1F_GUARD

Route12Gate1FGuardText:
	text "There's a lookout"
	line "spot upstairs."
	done
