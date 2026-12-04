; yellow-import: generated sha1 19fd8ec96b80f53ffe66b01ba78406e29a6efaec (edit freely; any edit keeps --apply from overwriting it)
CinnabarMart_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  3,  7, CINNABAR_ISLAND, 5
	warp_event  4,  7, CINNABAR_ISLAND, 5

	def_coord_events

	def_bg_events

	def_object_events
	object_event  0,  5, SPRITE_CLERK, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, pokemart, MARTTYPE_STANDARD, MART_CINNABAR_MART, -1
	object_event  6,  2, SPRITE_TEACHER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, CinnabarMartSilphWorkerFText, -1
	object_event  3,  4, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, CinnabarMartScientistText, -1

	object_const_def
	const CINNABARMART_CLERK
	const CINNABARMART_SILPH_WORKER_F
	const CINNABARMART_SCIENTIST

CinnabarMartSilphWorkerFText:
	text "Don't they have X"
	line "Attack? It's good"
	cont "for battles!"
	done

CinnabarMartScientistText:
	text "It never hurts to"
	line "have extra items!"
	done
