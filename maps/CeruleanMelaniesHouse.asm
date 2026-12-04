CeruleanMelaniesHouse_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  2,  7, CERULEAN_CITY, 2
	warp_event  3,  7, CERULEAN_CITY, 2

	def_coord_events

	def_bg_events

	def_object_events
	object_event  3,  1, SPRITE_LASS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, CeruleanMelaniesHouseMelanieScript, -1
	pokemon_event  4,  1, BULBASAUR, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_GREEN, CeruleanMelaniesHouseBulbasaurText, EVENT_TOGGLE_CERULEAN_BULBASAUR
	pokemon_event  1,  4, ODDISH, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_BLUE, CeruleanMelaniesHouseOddishText, -1
	pokemon_event  5,  3, SANDSHREW, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_BROWN, CeruleanMelaniesHouseSandshrewText, -1

	object_const_def
	const CERULEANMELANIESHOUSE_MELANIE
	const CERULEANMELANIESHOUSE_BULBASAUR
	const CERULEANMELANIESHOUSE_ODDISH
	const CERULEANMELANIESHOUSE_SANDSHREW

CeruleanMelaniesHouseMelanieScript:
	faceplayer
	opentext
	checkevent EVENT_GOT_BULBASAUR_IN_CERULEAN
	iftruefwd .GotBulbasaur
	writetext MelanieText1
	waitbutton
	; Yellow only offers Bulbasaur when Pikachu's happiness is at least 147
	special CheckPikachuHappiness
	ifless 147, .NotYet
	writetext MelanieText2
	yesorno
	iffalsefwd .Refused
	givepoke BULBASAUR, 10
	iffalse_endtext
	disappear CERULEANMELANIESHOUSE_BULBASAUR
	setevent EVENT_GOT_BULBASAUR_IN_CERULEAN
	opentext
	writetext MelanieText3
	waitendtext

.NotYet:
	closetext
	end

.Refused:
	writetext MelanieText5
	waitendtext

.GotBulbasaur:
	writetext MelanieText4
	waitendtext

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
