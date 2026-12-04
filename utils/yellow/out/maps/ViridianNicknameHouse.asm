; yellow-import: generated sha1 462403715ad3b951e1f8626ac62d1fac59c3fcb6 (edit freely; any edit keeps --apply from overwriting it)
; TODO(yellow): scripted — 1 item(s); see utils/yellow/README.md
ViridianNicknameHouse_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  2,  7, VIRIDIAN_CITY, 4
	warp_event  3,  7, VIRIDIAN_CITY, 4

	def_coord_events

	def_bg_events

	def_object_events
	object_event  5,  3, SPRITE_POKEFAN_M, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, ViridianNicknameHouseBaldingGuyText, -1
	object_event  1,  4, SPRITE_TWIN, SPRITEMOVEDATA_WALK_UP_DOWN, 1, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, ViridianNicknameHouseLittleGirlText, -1
	pokemon_event  5,  5, SPEAROW, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_BROWN, ViridianNicknameHouseSpearowText, -1
	object_event  4,  0, SPRITE_BOOK_PAPER_POKEDEX, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptext, ViridianNicknameHouseSpearySignText, -1

	object_const_def
	const VIRIDIANNICKNAMEHOUSE_BALDING_GUY
	const VIRIDIANNICKNAMEHOUSE_LITTLE_GIRL
	const VIRIDIANNICKNAMEHOUSE_SPEAROW
	const VIRIDIANNICKNAMEHOUSE_SPEARY_SIGN

ViridianNicknameHouseBaldingGuyText:
	text "Coming up with"
	line "nicknames is fun,"
	cont "but hard."

	para "Simple names are"
	line "the easiest to"
	cont "remember."
	done

ViridianNicknameHouseLittleGirlText:
	text "My Daddy loves"
	line "#mon too."
	done

ViridianNicknameHouseSpearowText:
	text "Speary: Tetweet!"
	done

ViridianNicknameHouseSpearySignText:
	text "Spearow"
	line "Name: Speary"
	done
