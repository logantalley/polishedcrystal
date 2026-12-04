; yellow-import: generated sha1 4d79fcef25cf07dbe175e3413bd13f225e857de9 (edit freely; any edit keeps --apply from overwriting it)
; TODO(yellow): scripted — 4 item(s); see utils/yellow/README.md
CeruleanMelaniesHouse_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  2,  7, CERULEAN_CITY, 2
	warp_event  3,  7, CERULEAN_CITY, 2

	def_coord_events

	def_bg_events

	def_object_events
	object_event  3,  1, SPRITE_LASS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, CeruleanMelaniesHouseMelanieTodoText, -1
	pokemon_event  4,  1, BULBASAUR, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_GREEN, CeruleanMelaniesHouseBulbasaurText, EVENT_TOGGLE_CERULEAN_BULBASAUR
	pokemon_event  1,  4, ODDISH, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_BLUE, CeruleanMelaniesHouseOddishText, -1
	pokemon_event  5,  3, SANDSHREW, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_BROWN, CeruleanMelaniesHouseSandshrewText, -1

	object_const_def
	const CERULEANMELANIESHOUSE_MELANIE
	const CERULEANMELANIESHOUSE_BULBASAUR
	const CERULEANMELANIESHOUSE_ODDISH
	const CERULEANMELANIESHOUSE_SANDSHREW

CeruleanMelaniesHouseMelanieTodoText:
	; TODO(yellow): placeholder; checks EVENT_GOT_BULBASAUR_IN_CERULEAN; yes/no; call GetMonName; gives mon BULBASAUR, 10; call WaitForTextScrollButtonPress; hideobject TOGGLE_CERULEAN_BULBASAUR; sets EVENT_GOT_BULBASAUR_IN_CERULEAN
	text "…"
	done

CeruleanMelaniesHouseBulbasaurText:
	text "Bulbasaur: Bubba!"
	line "Zoar!@"
	text_end

CeruleanMelaniesHouseOddishText:
	text "Oddish: Orddissh!@"
	text_end

CeruleanMelaniesHouseSandshrewText:
	text "Sandshrew: Pikii!@"
	text_end

MelanieText1:
	text "I take care of"
	line "injured #mon."

	para "I nursed this"
	line "Bulbasaur back to"
	cont "health."

	para "It needs a good"
	line "trainer to take"
	cont "care of it now.@"
	text_end

MelanieText2:
	text "I know! Would you"
	line "take care of this"
	cont "Bulbasaur?"
	done

MelanieText3:
	text "Please take care"
	line "of Bulbasaur!@"
	text_end

MelanieText4:
	text "Is Bulbasaur"
	line "doing well?@"
	text_end

MelanieText5:
	text "Oh..."
	line "That's too bad...@"
	text_end
