; yellow-import: generated sha1 137ca1e7cd7082466fa6421e5079346db8cb2611 (edit freely; any edit keeps --apply from overwriting it)
CeladonMart5F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event 12,  1, CELADON_MART_ROOF, 1
	warp_event 16,  1, CELADON_MART_4F, 2
	warp_event  1,  1, CELADON_MART_ELEVATOR, 1

	def_coord_events

	def_bg_events
	bg_event 14,  1, BGEVENT_JUMPTEXT, CeladonMart5FCurrentFloorSignText

	def_object_events
	object_event 14,  5, SPRITE_GENTLEMAN, SPRITEMOVEDATA_WALK_UP_DOWN, 1, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, CeladonMart5FGentlemanText, -1
	object_event  2,  6, SPRITE_SAILOR, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, CeladonMart5FSailorText, -1
	object_event  5,  3, SPRITE_CLERK, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, pokemart, MARTTYPE_STANDARD, MART_CELADON_MART_5_F_CLERK_1, -1
	object_event  6,  3, SPRITE_CLERK, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, pokemart, MARTTYPE_STANDARD, MART_CELADON_MART_5_F_CLERK_2, -1

	object_const_def
	const CELADONMART5F_GENTLEMAN
	const CELADONMART5F_SAILOR
	const CELADONMART5F_CLERK1
	const CELADONMART5F_CLERK2

CeladonMart5FGentlemanText:
	text "#mon ability"
	line "enhancers can be"
	cont "bought only here."

	para "Use Calcium to"
	line "increase Special"
	cont "abilities."

	para "Use Carbos to"
	line "increase Speed."
	done

CeladonMart5FSailorText:
	text "I'm here for"
	line "#mon ability"
	cont "enhancers."

	para "Protein increases"
	line "Attack power."

	para "Iron increases"
	line "Defense!"
	done

CeladonMart5FCurrentFloorSignText:
	text "5F: Drug Store"
	done
