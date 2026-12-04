; yellow-import: generated sha1 32ecb82779da53854e1b48f2182e9f30d1bb91da (edit freely; any edit keeps --apply from overwriting it)
; TODO(yellow): scripted — 2 item(s); see utils/yellow/README.md
IndigoPlateauLobby_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  7, 11, INDIGO_PLATEAU, 1
	warp_event  8, 11, INDIGO_PLATEAU, 2
	warp_event  8,  0, LORELEIS_ROOM, 1

	def_coord_events

	def_bg_events
	bg_event 15,  7, BGEVENT_JUMPSTD, pcscript

	def_object_events
	pc_nurse_event  7,  5
	object_event  4,  9, SPRITE_GYM_GUY, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, IndigoPlateauLobbyGymGuideText, -1
	object_event  5,  1, SPRITE_LASS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, IndigoPlateauLobbyCooltrainerFText, -1
	object_event  0,  5, SPRITE_CLERK, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, pokemart, MARTTYPE_STANDARD, MART_INDIGO_PLATEAU_LOBBY, -1
	object_event 13,  6, SPRITE_LINK_RECEPTIONIST, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, IndigoPlateauLobbyLinkReceptionistTodoText, -1
	pokemon_event  8,  5, CHANSEY, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_PINK, IndigoPlateauLobbyChanseyTodoText, -1

	object_const_def
	const INDIGOPLATEAULOBBY_NURSE
	const INDIGOPLATEAULOBBY_GYM_GUIDE
	const INDIGOPLATEAULOBBY_COOLTRAINER_F
	const INDIGOPLATEAULOBBY_CLERK
	const INDIGOPLATEAULOBBY_LINK_RECEPTIONIST
	const INDIGOPLATEAULOBBY_CHANSEY

; yellow: IndigoPlateauLobby_Script also calls: Serial_TryEstablishingExternallyClockedConnection

IndigoPlateauLobbyGymGuideText:
	text "Yo! Champ in"
	line "making!"

	para "At #mon League,"
	line "you have to face"
	cont "the Elite Four in"
	cont "succession."

	para "If you lose, you"
	line "have to start all"
	cont "over again! This"
	cont "is it! Go for it!"
	done

IndigoPlateauLobbyCooltrainerFText:
	text "From here on, you"
	line "face the Elite"
	cont "Four one by one!"

	para "If you win, a"
	line "door opens to the"
	cont "next trainer!"
	cont "Good luck!"
	done

IndigoPlateauLobbyLinkReceptionistTodoText:
	; TODO(yellow): placeholder; cable club receptionist (PC: link is on Pokecenter 2F)
	text "…"
	done

IndigoPlateauLobbyChanseyTodoText:
	; TODO(yellow): placeholder; callfar PokecenterChanseyText
	text "…"
	done
