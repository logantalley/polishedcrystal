; yellow-import: generated sha1 5a7e45928600b135007fcc091705adb1edb09114 (edit freely; any edit keeps --apply from overwriting it)
PokemonTower1F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event 10, 17, LAVENDER_TOWN, 2
	warp_event 11, 17, LAVENDER_TOWN, 2
	warp_event 18,  9, POKEMON_TOWER_2F, 2

	def_coord_events

	def_bg_events

	def_object_events
	object_event 15, 13, SPRITE_LINK_RECEPTIONIST, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, PokemonTower1FReceptionistText, -1
	object_event  6,  8, SPRITE_MATRON, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, PokemonTower1FMiddleAgedWomanText, -1
	object_event  8, 12, SPRITE_POKEFAN_M, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, PokemonTower1FBaldingGuyText, -1
	object_event 13,  7, SPRITE_LASS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, PokemonTower1FGirlText, -1
	object_event 17,  7, SPRITE_HEX_MANIAC, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, PokemonTower1FChannelerText, -1

	object_const_def
	const POKEMONTOWER1F_RECEPTIONIST
	const POKEMONTOWER1F_MIDDLE_AGED_WOMAN
	const POKEMONTOWER1F_BALDING_GUY
	const POKEMONTOWER1F_GIRL
	const POKEMONTOWER1F_CHANNELER

PokemonTower1FReceptionistText:
	text "#mon Tower was"
	line "erected in the"
	cont "memory of #mon"
	cont "that had died."
	done

PokemonTower1FMiddleAgedWomanText:
	text "Did you come to"
	line "pay respects?"
	cont "Bless you!"
	done

PokemonTower1FBaldingGuyText:
	text "I came to pray"
	line "for my Clefairy."

	para "Sniff! I can't"
	line "stop crying..."
	done

PokemonTower1FGirlText:
	text "My Growlithe..."
	line "Why did you die?"
	done

PokemonTower1FChannelerText:
	text "I am a Channeler!"
	line "There are spirits"
	cont "up to mischief!"
	done
