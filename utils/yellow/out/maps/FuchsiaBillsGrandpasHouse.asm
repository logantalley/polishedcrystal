; yellow-import: generated sha1 3fae92c67c57253df82c83448fc615deac49d313 (edit freely; any edit keeps --apply from overwriting it)
FuchsiaBillsGrandpasHouse_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  2,  7, FUCHSIA_CITY, 2
	warp_event  3,  7, FUCHSIA_CITY, 2

	def_coord_events

	def_bg_events

	def_object_events
	object_event  2,  3, SPRITE_MATRON, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, FuchsiaBillsGrandpasHouseMiddleAgedWomanText, -1
	object_event  7,  2, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, FuchsiaBillsGrandpasHouseBillsGrandpaText, -1
	object_event  5,  5, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, FuchsiaBillsGrandpasHouseYoungsterText, -1

	object_const_def
	const FUCHSIABILLSGRANDPASHOUSE_MIDDLE_AGED_WOMAN
	const FUCHSIABILLSGRANDPASHOUSE_BILLS_GRANDPA
	const FUCHSIABILLSGRANDPASHOUSE_YOUNGSTER

FuchsiaBillsGrandpasHouseMiddleAgedWomanText:
	text "Safari Zone's"
	line "Warden is old,"
	cont "but still active!"

	para "All his teeth are"
	line "false, though."
	done

FuchsiaBillsGrandpasHouseBillsGrandpaText:
	text "Hmm? You've met"
	line "Bill?"

	para "He's my grandson!"

	para "He always liked"
	line "collecting things"
	cont "even as a child!"
	done

FuchsiaBillsGrandpasHouseYoungsterText:
	text "Bill files his"
	line "own #mon data"
	cont "on his PC!"

	para "Did he show you?"
	done
