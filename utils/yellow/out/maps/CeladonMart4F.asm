; yellow-import: generated sha1 d193ba6f6f670b931754d7fbaee3c21debf60432 (edit freely; any edit keeps --apply from overwriting it)
CeladonMart4F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event 12,  1, CELADON_MART_3F, 1
	warp_event 16,  1, CELADON_MART_5F, 2
	warp_event  1,  1, CELADON_MART_ELEVATOR, 1

	def_coord_events

	def_bg_events
	bg_event 14,  1, BGEVENT_JUMPTEXT, CeladonMart4FCurrentFloorSignText

	def_object_events
	object_event  5,  7, SPRITE_CLERK, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, pokemart, MARTTYPE_STANDARD, MART_CELADON_MART_4_F, -1
	object_event 15,  5, SPRITE_SUPER_NERD, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 1, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, CeladonMart4FSuperNerdText, -1
	object_event  5,  2, SPRITE_YOUNGSTER, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 1, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, CeladonMart4FYoungsterText, -1

	object_const_def
	const CELADONMART4F_CLERK
	const CELADONMART4F_SUPER_NERD
	const CELADONMART4F_YOUNGSTER

CeladonMart4FSuperNerdText:
	text "I'm getting a"
	line "gift for Copycat"
	cont "in Cerulean City."

	para "It's got to be a"
	line "# Doll. They"
	cont "are trendy!"
	done

CeladonMart4FYoungsterText:
	text "I heard something"
	line "useful."

	para "You can run from"
	line "wild #mon by"
	cont "distracting them"
	cont "with a # Doll!"
	done

CeladonMart4FCurrentFloorSignText:
	text "Express yourself"
	line "with gifts!"

	para "4F: Wiseman Gifts"

	para "Evolution Special!"
	line "Element STONEs on"
	cont "sale now!"
	done
