; yellow-import: generated sha1 11cc9950091b021293c2088240093fc974960b65 (edit freely; any edit keeps --apply from overwriting it)
PewterMart_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  3,  7, PEWTER_CITY, 5
	warp_event  4,  7, PEWTER_CITY, 5

	def_coord_events

	def_bg_events

	def_object_events
	object_event  0,  5, SPRITE_CLERK, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, pokemart, MARTTYPE_STANDARD, MART_PEWTER_MART, -1
	object_event  3,  3, SPRITE_YOUNGSTER, SPRITEMOVEDATA_WALK_UP_DOWN, 1, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, PewterMartYoungsterText, -1
	object_event  5,  5, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, PewterMartSuperNerdText, -1

	object_const_def
	const PEWTERMART_CLERK
	const PEWTERMART_YOUNGSTER
	const PEWTERMART_SUPER_NERD

PewterMartYoungsterText:
	text "A shady old man"
	line "got me to buy"
	cont "this really weird"
	cont "fish #mon!"

	para "It's totally weak"
	line "and it cost ¥500!"
	done

PewterMartSuperNerdText:
	text "Good things can"
	line "happen if you"
	cont "raise #mon"
	cont "diligently, even"
	cont "the weak ones!"
	done
