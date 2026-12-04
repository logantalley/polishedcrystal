; yellow-import: generated sha1 3f4294fe6ef54603101b1670e23d7bac575a1e04 (edit freely; any edit keeps --apply from overwriting it)
DiglettsCaveRoute2_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  2,  7, ROUTE_2, 1
	warp_event  3,  7, ROUTE_2, 1
	warp_event  4,  4, DIGLETTS_CAVE, 1

	def_coord_events

	def_bg_events

	def_object_events
	object_event  3,  3, SPRITE_FISHING_GURU, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, DiglettsCaveRoute2FishingGuruText, -1

	object_const_def
	const DIGLETTSCAVEROUTE2_FISHING_GURU

DiglettsCaveRoute2FishingGuruText:
	text "I went to Rock"
	line "Tunnel, but it's"
	cont "dark and scary."

	para "If a #mon's"
	line "Flash could light"
	cont "it up..."
	done
