; yellow-import: generated sha1 9c5f9c2f5c01808336413bfe32ea1e2bcf73a830 (edit freely; any edit keeps --apply from overwriting it)
UndergroundPathRoute6_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  3,  7, ROUTE_6, 4
	warp_event  4,  7, ROUTE_6, 4
	warp_event  4,  4, UNDERGROUND_PATH_NORTH_SOUTH, 2

	def_coord_events

	def_bg_events

	def_object_events
	object_event  2,  3, SPRITE_LASS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, UndergroundPathRoute6GirlText, -1

	object_const_def
	const UNDERGROUNDPATHROUTE6_GIRL

UndergroundPathRoute6GirlText:
	text "People often lose"
	line "things in that"
	cont "Underground Path."
	done
