; yellow-import: generated sha1 990bf47f1f60b521a6528054d22a628535974152 (edit freely; any edit keeps --apply from overwriting it)
UndergroundPathRoute7_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  3,  7, ROUTE_7, 5
	warp_event  4,  7, ROUTE_7, 5
	warp_event  4,  4, UNDERGROUND_PATH_WEST_EAST, 1

	def_coord_events

	def_bg_events

	def_object_events
	object_event  2,  4, SPRITE_POKEFAN_M, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, UndergroundPathRoute7MiddleAgedManText, -1

	object_const_def
	const UNDERGROUNDPATHROUTE7_MIDDLE_AGED_MAN

UndergroundPathRoute7MiddleAgedManText:
	text "I heard a sleepy"
	line "#mon appeared"
	cont "near Celadon City."
	done
