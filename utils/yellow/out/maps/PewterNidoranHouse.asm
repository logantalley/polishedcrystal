; yellow-import: generated sha1 cd93d6a5fa921743dc0b739718168d9169df0ccc (edit freely; any edit keeps --apply from overwriting it)
; TODO(yellow): scripted — 1 item(s); see utils/yellow/README.md
PewterNidoranHouse_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  2,  7, PEWTER_CITY, 4
	warp_event  3,  7, PEWTER_CITY, 4

	def_coord_events

	def_bg_events

	def_object_events
	pokemon_event  4,  5, NIDORINO, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_PURPLE, PewterNidoranHouseNidoranText, -1
	object_event  3,  5, SPRITE_CHILD, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, PewterNidoranHouseLittleBoyText, -1
	object_event  1,  2, SPRITE_POKEFAN_M, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, PewterNidoranHouseMiddleAgedManText, -1

	object_const_def
	const PEWTERNIDORANHOUSE_NIDORAN
	const PEWTERNIDORANHOUSE_LITTLE_BOY
	const PEWTERNIDORANHOUSE_MIDDLE_AGED_MAN

PewterNidoranHouseNidoranText:
	text "Nidoran: Bowbow!@"
	text_end

PewterNidoranHouseLittleBoyText:
	text "Nidoran sit!"
	done

PewterNidoranHouseMiddleAgedManText:
	text "Our #mon's an"
	line "outsider, so it's"
	cont "hard to handle."

	para "An outsider is a"
	line "#mon that you"
	cont "get in a trade."

	para "It grows fast, but"
	line "it may ignore an"
	cont "unskilled trainer"
	cont "in battle!"

	para "If only we had"
	line "some BADGEs..."
	done
