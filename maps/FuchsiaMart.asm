; yellow-import: generated sha1 30701f9e6f02c404d77c5af4facf014f39d7be12 (edit freely; any edit keeps --apply from overwriting it)
FuchsiaMart_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  3,  7, FUCHSIA_CITY, 1
	warp_event  4,  7, FUCHSIA_CITY, 1

	def_coord_events

	def_bg_events

	def_object_events
	object_event  0,  5, SPRITE_CLERK, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, pokemart, MARTTYPE_STANDARD, MART_FUCHSIA_MART, -1
	object_event  4,  2, SPRITE_POKEFAN_M, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, FuchsiaMartMiddleAgedManText, -1
	object_event  6,  5, SPRITE_LASS, SPRITEMOVEDATA_WALK_UP_DOWN, 1, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, FuchsiaMartCooltrainerFText, -1

	object_const_def
	const FUCHSIAMART_CLERK
	const FUCHSIAMART_MIDDLE_AGED_MAN
	const FUCHSIAMART_COOLTRAINER_F

FuchsiaMartMiddleAgedManText:
	text "Do you have a"
	line "Safari Zone flag?"

	para "What about cards"
	line "or calendars?"
	done

FuchsiaMartCooltrainerFText:
	text "Did you try X"
	line "Speed? It speeds"
	cont "up a #mon in"
	cont "battle!"
	done
