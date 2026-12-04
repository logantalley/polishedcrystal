; yellow-import: generated sha1 487a14c1c50c72e6a2f0c1c891a3e37473a813a5 (edit freely; any edit keeps --apply from overwriting it)
CeladonChiefHouse_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  2,  7, CELADON_CITY, 12
	warp_event  3,  7, CELADON_CITY, 12

	def_coord_events

	def_bg_events

	def_object_events
	object_event  4,  2, SPRITE_GRAMPS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, CeladonChiefHouseChiefText, -1
	object_event  1,  4, SPRITE_ROCKET, SPRITEMOVEDATA_WANDER, 1, 1, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, CeladonChiefHouseRocketText, -1
	object_event  5,  6, SPRITE_SAILOR, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, CeladonChiefHouseSailorText, -1

	object_const_def
	const CELADONCHIEFHOUSE_CHIEF
	const CELADONCHIEFHOUSE_ROCKET
	const CELADONCHIEFHOUSE_SAILOR

CeladonChiefHouseChiefText:
	text "Hehehe! The slots"
	line "just reel in the"
	cont "dough, big time!"
	done

CeladonChiefHouseRocketText:
	text "Chief!"

	para "We just shipped"
	line "2000 #mon as"
	cont "slot prizes!"
	done

CeladonChiefHouseSailorText:
	text "Don't touch the"
	line "poster at the"
	cont "Game Corner!"

	para "There's no secret"
	line "switch behind it!"
	done
