CeruleanMelaniesHouse_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/CeruleanMelaniesHouse.asm"

	def_coord_events

	def_bg_events

	def_object_events
	object_event 3, 1, SPRITE_LASS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, .MelanieScript, -1 ; TEXT_CERULEANMELANIESHOUSE_MELANIE
	pokemon_event 4, 1, BULBASAUR, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_GREEN, .BulbasaurText, EVENT_HIDE_CERULEAN_BULBASAUR ; TEXT_CERULEANMELANIESHOUSE_BULBASAUR
	pokemon_event 1, 4, ODDISH, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_BLUE, .OddishText, -1 ; TEXT_CERULEANMELANIESHOUSE_ODDISH
	pokemon_event 5, 3, SANDSHREW, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_BROWN, .SandshrewText, -1 ; TEXT_CERULEANMELANIESHOUSE_SANDSHREW

	object_const_def
	const CERULEANMELANIESHOUSE_MELANIE
	const CERULEANMELANIESHOUSE_BULBASAUR

; Bulbasaur goes to a trainer whose Pikachu is happy enough.
.MelanieScript:
	faceplayer
	checkevent EVENT_GOT_BULBASAUR_IN_CERULEAN
	iftrue_jumptext .MelanieAfterText
	opentext
	writetext .MelanieText
	getpikahappy
	ifless 147, .End
	promptbutton
	writetext .MelanieOfferText
	yesorno
	iffalse_jumpopenedtext .MelanieRefusedText
	givepoke BULBASAUR, 10
	iffalsefwd .Full
	setevent EVENT_GOT_BULBASAUR_IN_CERULEAN
	writetext .MelanieThanksText
	waitbutton
	closetext
	disappear CERULEANMELANIESHOUSE_BULBASAUR
	end

.Full:
	jumpthisopenedtext
	text_far _YellowBoxFullText
	text_end

.End:
	waitendtext

.MelanieText:
	text "I take care of"
	line "injured POKéMON."

	para "I nursed this"
	line "BULBASAUR back to"
	cont "health."

	para "It needs a good"
	line "trainer to take"
	cont "care of it now."
	done

.MelanieOfferText:
	text "I know! Would you"
	line "take care of this"
	cont "BULBASAUR?"
	done

.MelanieThanksText:
	text "Please take care"
	line "of BULBASAUR!"
	done

.MelanieAfterText:
	text "Is BULBASAUR"
	line "doing well?"
	done

.MelanieRefusedText:
	text "Oh..."
	line "That's too bad..."
	done

.BulbasaurText:
	text "BULBASAUR: Bubba!"
	line "Zoar!"
	done

.OddishText:
	text "ODDISH: Orddissh!"
	done

.SandshrewText:
	text "SANDSHREW: Pikii!"
	done
