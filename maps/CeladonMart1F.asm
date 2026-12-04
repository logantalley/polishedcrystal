; yellow-import: generated sha1 0a9a3749922e99f16c5fa6371b89dc15cb5430da (edit freely; any edit keeps --apply from overwriting it)
CeladonMart1F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  2,  7, CELADON_CITY, 1
	warp_event  3,  7, CELADON_CITY, 1
	warp_event 16,  7, CELADON_CITY, 2
	warp_event 17,  7, CELADON_CITY, 2
	warp_event 12,  1, CELADON_MART_2F, 1
	warp_event  1,  1, CELADON_MART_ELEVATOR, 1

	def_coord_events

	def_bg_events
	bg_event 11,  4, BGEVENT_JUMPTEXT, CeladonMart1FDirectorySignText
	bg_event 14,  1, BGEVENT_JUMPTEXT, CeladonMart1FCurrentFloorSignText

	def_object_events
	object_event  8,  3, SPRITE_LINK_RECEPTIONIST, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, CeladonMart1FReceptionistText, -1

	object_const_def
	const CELADONMART1F_RECEPTIONIST

CeladonMart1FReceptionistText:
	text "Hello! Welcome to"
	line "Celadon Dept."
	cont "Store."

	para "The board on the"
	line "right describes"
	cont "the store layout."
	done

CeladonMart1FDirectorySignText:
	text "1F: Service"
	line "    Counter"

	para "2F: Trainer'S"
	line "    Market"

	para "3F: TV Game Shop"

	para "4F: Wiseman Gifts"

	para "5F: Drug Store"

	para "Rooftop Square:"
	line "Vending Machines"
	done

CeladonMart1FCurrentFloorSignText:
	text "1F: Service"
	line "    Counter"
	done
