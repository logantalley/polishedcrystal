; yellow-import: generated sha1 9e31f6be5dad36e8288f0d851612715ff4bc6918 (edit freely; any edit keeps --apply from overwriting it)
; TODO(yellow): scripted — 4 item(s); see utils/yellow/README.md
CeladonMansion1F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  4, 11, CELADON_CITY, 3
	warp_event  5, 11, CELADON_CITY, 3
	warp_event  4,  0, CELADON_CITY, 5
	warp_event  7,  1, CELADON_MANSION_2F, 2
	warp_event  2,  1, CELADON_MANSION_2F, 3

	def_coord_events

	def_bg_events
	bg_event  4,  9, BGEVENT_JUMPTEXT, CeladonMansion1FManagersSuiteSignText

	def_object_events
	pokemon_event  0,  5, MEOWTH, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_YELLOW, CeladonMansion1FMeowthText, -1
	object_event  1,  5, SPRITE_GRANNY, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, CeladonMansion1FGrannyTodoText, -1
	pokemon_event  1,  8, CLEFAIRY, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_PINK, CeladonMansion1FClefairyText, -1
	pokemon_event  4,  4, NIDORINO, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_PURPLE, CeladonMansion1FNidoranFText, -1

	object_const_def
	const CELADONMANSION1F_MEOWTH
	const CELADONMANSION1F_GRANNY
	const CELADONMANSION1F_CLEFAIRY
	const CELADONMANSION1F_NIDORANF

CeladonMansion1FMeowthText:
	text "Meowth: Meow!@"
	text_end

CeladonMansion1FGrannyTodoText:
	; TODO(yellow): placeholder; farcall CeladonMansion1FPrintGrannyText; callfar PlayPikachuSoundClip; callfar IsStarterPikachuAliveInOurParty; call GetPikachuHappinessText
	text "…"
	done

CeladonMansion1FClefairyText:
	text "Clefairy: Pi"
	line "pippippi!@"
	text_end

CeladonMansion1FNidoranFText:
	text "Nidoran: Kya"
	line "kyaoo!@"
	text_end

CeladonMansion1FManagersSuiteSignText:
	text "Celadon Mansion"
	line "Manager's Suite"
	done

CeladonMansion1Text2:
	text "My dear #mon"
	line "keep me company."

	para "Meowth even brings"
	line "money home!"
	done

CeladonMansion1Text6:
	text "Oh, you have an"
	line "adorable Pikachu"
	cont "with you.@"
	text_end

CeladonMansion1Text7:
	text "It seems like it"
	line "hasn't been tamed"
	cont "at all."
	done

CeladonMansion1Text8:
	text "Why don't you"
	line "take more care"
	cont "with Pikachu?"
	done

CeladonMansion1Text9:
	text "You must be happy"
	line "to have a #mon"
	cont "that cute."
	done

CeladonMansion1Text10:
	text "Your Pikachu seems"
	line "tamed."
	done

CeladonMansion1Text11:
	text "Your Pikachu looks"
	line "happy with you."
	done

CeladonMansion1Text12:
	text "You look like a"
	line "fantastic duo."

	para "You're making me"
	line "jealous!"
	done
