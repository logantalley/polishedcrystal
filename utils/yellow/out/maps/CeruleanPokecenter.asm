; yellow-import: generated sha1 6cb77defaff509e9c4bc999720acd6455e6ee052 (edit freely; any edit keeps --apply from overwriting it)
; TODO(yellow): scripted — 3 item(s); see utils/yellow/README.md
CeruleanPokecenter_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  3,  7, CERULEAN_CITY, 3
	warp_event  4,  7, CERULEAN_CITY, 3

	def_coord_events

	def_bg_events
	bg_event  0,  4, BGEVENT_READ, CeruleanPokecenterHiddenPrintBenchGuyTextScript
	bg_event 13,  3, BGEVENT_JUMPSTD, pcscript

	def_object_events
	pc_nurse_event  3,  1
	object_event 10,  5, SPRITE_SUPER_NERD, SPRITEMOVEDATA_WANDER, 1, 1, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, CeruleanPokecenterSuperNerdText, -1
	object_event  4,  3, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, CeruleanPokecenterGentlemanText, -1
	object_event 11,  2, SPRITE_LINK_RECEPTIONIST, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, CeruleanPokecenterLinkReceptionistTodoText, -1
	pokemon_event  4,  1, CHANSEY, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_PINK, CeruleanPokecenterChanseyTodoText, -1

	object_const_def
	const CERULEANPOKECENTER_NURSE
	const CERULEANPOKECENTER_SUPER_NERD
	const CERULEANPOKECENTER_GENTLEMAN
	const CERULEANPOKECENTER_LINK_RECEPTIONIST
	const CERULEANPOKECENTER_CHANSEY

; yellow: CeruleanPokecenter_Script also calls: Serial_TryEstablishingExternallyClockedConnection

CeruleanPokecenterHiddenPrintBenchGuyTextScript:
; TODO(yellow): hidden event PrintBenchGuyText, SPRITE_FACING_LEFT
	end

CeruleanPokecenterSuperNerdText:
	text "That Bill!"

	para "I heard that"
	line "he'll do whatever"
	cont "it takes to get"
	cont "rare #mon!"
	done

CeruleanPokecenterGentlemanText:
	text "Have you heard"
	line "about Bill?"

	para "Everyone calls"
	line "him a #Maniac!"

	para "I think people"
	line "are just jealous"
	cont "of Bill, though."

	para "Who wouldn't want"
	line "to boast about"
	cont "their #mon?"
	done

CeruleanPokecenterLinkReceptionistTodoText:
	; TODO(yellow): placeholder; cable club receptionist (PC: link is on Pokecenter 2F)
	text "…"
	done

CeruleanPokecenterChanseyTodoText:
	; TODO(yellow): placeholder; callfar PokecenterChanseyText
	text "…"
	done
