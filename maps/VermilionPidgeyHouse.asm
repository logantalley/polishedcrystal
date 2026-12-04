; yellow-import: generated sha1 ab2089a637af9f54dd1af194b95c836ff5c06d50 (edit freely; any edit keeps --apply from overwriting it)
; TODO(yellow): scripted — 1 item(s); see utils/yellow/README.md
VermilionPidgeyHouse_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  2,  7, VERMILION_CITY, 5
	warp_event  3,  7, VERMILION_CITY, 5

	def_coord_events

	def_bg_events

	def_object_events
	object_event  5,  3, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, VermilionPidgeyHouseYoungsterText, -1
	pokemon_event  3,  5, PIDGEY, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_BROWN, VermilionPidgeyHousePidgeyText, -1
	object_event  4,  3, SPRITE_BOOK_PAPER_POKEDEX, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptext, VermilionPidgeyHouseLetterText, -1

	object_const_def
	const VERMILIONPIDGEYHOUSE_YOUNGSTER
	const VERMILIONPIDGEYHOUSE_PIDGEY
	const VERMILIONPIDGEYHOUSE_LETTER

VermilionPidgeyHouseYoungsterText:
	text "I'm getting my"
	line "Pidgey to fly a"
	cont "letter to Saffron"
	cont "in the north!"
	done

VermilionPidgeyHousePidgeyText:
	text "Pidgey: Kurukkoo!@"
	text_end

VermilionPidgeyHouseLetterText:
	text "Dear Pippi, I hope"
	line "to see you soon."

	para "I heard Saffron"
	line "has problems with"
	cont "Team Rocket."

	para "Vermilion appears"
	line "to be safe."
	done
