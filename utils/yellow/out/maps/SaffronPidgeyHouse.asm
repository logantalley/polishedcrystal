; yellow-import: generated sha1 6eee7225a8cfd8a4edcbd0279b43e33539320b8f (edit freely; any edit keeps --apply from overwriting it)
; TODO(yellow): scripted — 1 item(s); see utils/yellow/README.md
SaffronPidgeyHouse_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  2,  7, SAFFRON_CITY, 4
	warp_event  3,  7, SAFFRON_CITY, 4

	def_coord_events

	def_bg_events

	def_object_events
	object_event  2,  3, SPRITE_PICNICKER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, SaffronPidgeyHouseBrunetteGirlText, -1
	pokemon_event  0,  4, PIDGEY, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_BROWN, SaffronPidgeyHousePidgeyText, -1
	object_event  4,  1, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, SaffronPidgeyHouseYoungsterText, -1
	object_event  3,  3, SPRITE_BOOK_PAPER_POKEDEX, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptext, SaffronPidgeyHousePaperText, -1

	object_const_def
	const SAFFRONPIDGEYHOUSE_BRUNETTE_GIRL
	const SAFFRONPIDGEYHOUSE_PIDGEY
	const SAFFRONPIDGEYHOUSE_YOUNGSTER
	const SAFFRONPIDGEYHOUSE_PAPER

SaffronPidgeyHouseBrunetteGirlText:
	text "Thank you for"
	line "writing. I hope"
	cont "to see you soon!"

	para "Hey! Don't look"
	line "at my letter!"
	done

SaffronPidgeyHousePidgeyText:
	text "Pidgey: Kurukkoo!@"
	text_end

SaffronPidgeyHouseYoungsterText:
	text "The Copycat is"
	line "cute! I'm getting"
	cont "her a # Doll!"
	done

SaffronPidgeyHousePaperText:
	text "I was given a PP"
	line "Up as a gift."

	para "It's used for"
	line "increasing the PP"
	cont "of techniques!"
	done
