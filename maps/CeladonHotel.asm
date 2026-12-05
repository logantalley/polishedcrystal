CeladonHotel_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  3,  7, CELADON_CITY, 13
	warp_event  4,  7, CELADON_CITY, 13

	def_coord_events

	def_bg_events
	bg_event  0,  4, BGEVENT_LEFT, CeladonHotelBenchGuyScript

	def_object_events
	object_event  3,  1, SPRITE_GRANNY, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, CeladonHotelGrannyText, -1
	object_event  2,  4, SPRITE_BEAUTY, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, CeladonHotelBeautyText, -1
	object_event  8,  4, SPRITE_SUPER_NERD, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 1, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, CeladonHotelSuperNerdText, -1

	object_const_def
	const CELADONHOTEL_GRANNY
	const CELADONHOTEL_BEAUTY
	const CELADONHOTEL_SUPER_NERD

CeladonHotelBenchGuyScript:
	jumpthistext

	text "My sis brought me"
	line "on this vacation!"
	done

CeladonHotelGrannyText:
	text "#mon? No, this"
	line "is a hotel for"
	cont "people."

	para "We're full up."
	done

CeladonHotelBeautyText:
	text "I'm on vacation"
	line "with my brother"
	cont "and boy friend."

	para "Celadon is such a"
	line "pretty city!"
	done

CeladonHotelSuperNerdText:
	text "Why did she bring"
	line "her brother?"
	done
