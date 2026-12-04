; yellow-import: generated sha1 61e710c16e7ead59e3485a4f42e7290330d1b781 (edit freely; any edit keeps --apply from overwriting it)
CeladonMart2F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event 12,  1, CELADON_MART_1F, 5
	warp_event 16,  1, CELADON_MART_3F, 2
	warp_event  1,  1, CELADON_MART_ELEVATOR, 1

	def_coord_events

	def_bg_events
	bg_event 14,  1, BGEVENT_JUMPTEXT, CeladonMart2FCurrentFloorSignText

	def_object_events
	object_event  5,  3, SPRITE_CLERK, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, pokemart, MARTTYPE_STANDARD, MART_CELADON_MART_2_F_CLERK_1, -1
	object_event  6,  3, SPRITE_CLERK, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, pokemart, MARTTYPE_STANDARD, MART_CELADON_MART_2_F_CLERK_2, -1
	object_event 19,  5, SPRITE_POKEFAN_M, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, CeladonMart2FMiddleAgedManText, -1
	object_event 14,  4, SPRITE_LASS, SPRITEMOVEDATA_WALK_UP_DOWN, 1, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, CeladonMart2FGirlText, -1

	object_const_def
	const CELADONMART2F_CLERK1
	const CELADONMART2F_CLERK2
	const CELADONMART2F_MIDDLE_AGED_MAN
	const CELADONMART2F_GIRL

CeladonMart2FMiddleAgedManText:
	text "Super Repel keeps"
	line "weak #mon at"
	cont "bay..."

	para "Hmm, it's a more"
	line "powerful Repel!"
	done

CeladonMart2FGirlText:
	text "For long outings,"
	line "you should buy"
	cont "Revive."
	done

CeladonMart2FCurrentFloorSignText:
	text "Top Grade Items"
	line "for Trainers!"

	para "2F: Trainer'S"
	line "    Market"
	done
