; yellow-import: generated sha1 7b9ff4a8593c33d59aae7813e437f795e8b148a4 (edit freely; any edit keeps --apply from overwriting it)
UndergroundPathRoute8_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  3,  7, ROUTE_8, 5
	warp_event  4,  7, ROUTE_8, 5
	warp_event  4,  4, UNDERGROUND_PATH_WEST_EAST, 2

	def_coord_events

	def_bg_events

	def_object_events
	object_event  3,  4, SPRITE_LASS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, UndergroundPathRoute8GirlText, -1

	object_const_def
	const UNDERGROUNDPATHROUTE8_GIRL

UndergroundPathRoute8GirlText:
	text "The dept. store"
	line "in Celadon has a"
	cont "great selection!"
	done
