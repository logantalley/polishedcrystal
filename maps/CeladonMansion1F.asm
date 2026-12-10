CeladonMansion1F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/CeladonMansion1F.asm"

	def_coord_events

	def_bg_events
	bg_event  4,  9, BGEVENT_JUMPTEXT, .ManagersSuiteSignText ; TEXT_CELADONMANSION1F_MANAGERS_SUITE_SIGN

	def_object_events
	pokemon_event 0, 5, MEOWTH, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_PURPLE, .MeowthText, -1 ; TEXT_CELADONMANSION1F_MEOWTH
	object_event 1, 5, SPRITE_GRANNY, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, .GrannyScript, -1 ; TEXT_CELADONMANSION1F_GRANNY
	object_event 1, 8, SPRITE_CLEFAIRY, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 2, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .ClefairyText, -1 ; TEXT_CELADONMANSION1F_CLEFAIRY
	pokemon_event 4, 4, NIDORAN_F, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_PURPLE, .NidoranfText, -1 ; TEXT_CELADONMANSION1F_NIDORANF

.MeowthText:
	text "MEOWTH: Meow!"
	done

; She sizes up the starter Pikachu by its happiness.
.GrannyScript:
	faceplayer
	opentext
	writetext .GrannyText
	getpikahappy
	iffalsefwd .Done
	promptbutton
	writetext .AdorableText
	promptbutton
	ifless 51, .Untamed
	ifless 101, .Neglected
	ifless 131, .Cute
	ifless 161, .Tamed
	ifless 201, .HappyWithYou
	writetext .DuoText
	ifless 251, .Done
	pause 50
	cry PIKACHU
.Done:
	waitendtext

.Untamed:
	jumpthisopenedtext
	text "It seems like it"
	line "hasn't been tamed"
	cont "at all."
	done

.Neglected:
	jumpthisopenedtext
	text "Why don't you"
	line "take more care"
	cont "with PIKACHU?"
	done

.Cute:
	jumpthisopenedtext
	text "You must be happy"
	line "to have a POKéMON"
	cont "that cute."
	done

.Tamed:
	jumpthisopenedtext
	text "Your PIKACHU seems"
	line "tamed."
	done

.HappyWithYou:
	jumpthisopenedtext
	text "Your PIKACHU looks"
	line "happy with you."
	done

.GrannyText:
	text "My dear POKéMON"
	line "keep me company."

	para "MEOWTH even brings"
	line "money home!"
	done

.AdorableText:
	text "Oh, you have an"
	line "adorable PIKACHU"
	cont "with you."
	done

.DuoText:
	text "You look like a"
	line "fantastic duo."

	para "You're making me"
	line "jealous!"
	done

.ClefairyText:
	text "CLEFAIRY: Pi"
	line "pippippi!"
	done

.NidoranfText:
	text "NIDORAN: Kya"
	line "kyaoo!"
	done

.ManagersSuiteSignText:
	text "CELADON MANSION"
	line "Manager's Suite"
	done
