; yellow-import: generated sha1 85b4439e9727964137856f93d87d9fe057330cc2 (edit freely; any edit keeps --apply from overwriting it)
DiglettsCaveRoute11_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  2,  7, ROUTE_11, 5
	warp_event  3,  7, ROUTE_11, 5
	warp_event  4,  4, DIGLETTS_CAVE, 2

	def_coord_events

	def_bg_events

	def_object_events
	object_event  2,  3, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, DiglettsCaveRoute11GamblerText, -1

	object_const_def
	const DIGLETTSCAVEROUTE11_GAMBLER

DiglettsCaveRoute11GamblerText:
	text "What a surprise!"
	line "DIGLETTs dug this"
	cont "long tunnel!"

	para "It goes right to"
	line "Viridian City!"
	done
