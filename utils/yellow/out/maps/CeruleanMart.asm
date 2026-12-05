; yellow-import: generated sha1 ddd27b34231177709d3ae350b28de4bc19a9b118 (edit freely; any edit keeps --apply from overwriting it)
CeruleanMart_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  3,  7, CERULEAN_CITY, 6
	warp_event  4,  7, CERULEAN_CITY, 6

	def_coord_events

	def_bg_events

	def_object_events
	object_event  0,  5, SPRITE_CLERK, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, pokemart, MARTTYPE_STANDARD, MART_CERULEAN_MART, -1
	object_event  3,  4, SPRITE_ACE_TRAINER_M, SPRITEMOVEDATA_WALK_UP_DOWN, 1, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, CeruleanMartCooltrainerMText, -1
	object_event  6,  2, SPRITE_LASS, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 1, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, CeruleanMartCooltrainerFText, -1

	object_const_def
	const CERULEANMART_CLERK
	const CERULEANMART_COOLTRAINER_M
	const CERULEANMART_COOLTRAINER_F

CeruleanMartCooltrainerMText:
	text "Use Repel to keep"
	line "bugs and weak"
	cont "#mon away."

	para "Put your strongest"
	line "#mon at the"
	cont "top of the list"
	cont "for best results!"
	done

CeruleanMartCooltrainerFText:
	text "Have you seen any"
	line "Rare Candy?"

	para "It's supposed to"
	line "make #mon go"
	cont "up one level!"
	done
