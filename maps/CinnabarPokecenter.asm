; yellow-import: generated sha1 816832c42c8996ecb768d869d5b041341692a5ef (edit freely; any edit keeps --apply from overwriting it)
; TODO(yellow): scripted — 3 item(s); see utils/yellow/README.md
CinnabarPokecenter_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  3,  7, CINNABAR_ISLAND, 4
	warp_event  4,  7, CINNABAR_ISLAND, 4

	def_coord_events

	def_bg_events
	bg_event  0,  4, BGEVENT_READ, CinnabarPokecenterHiddenPrintBenchGuyTextScript
	bg_event 13,  3, BGEVENT_JUMPSTD, pcscript

	def_object_events
	pc_nurse_event  3,  1
	object_event  9,  4, SPRITE_LASS, SPRITEMOVEDATA_WANDER, 1, 1, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, CinnabarPokecenterCooltrainerFText, -1
	object_event  2,  6, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, CinnabarPokecenterGentlemanText, -1
	object_event 11,  2, SPRITE_LINK_RECEPTIONIST, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, CinnabarPokecenterLinkReceptionistTodoText, -1
	pokemon_event  4,  1, CHANSEY, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_PINK, CinnabarPokecenterChanseyTodoText, -1

	object_const_def
	const CINNABARPOKECENTER_NURSE
	const CINNABARPOKECENTER_COOLTRAINER_F
	const CINNABARPOKECENTER_GENTLEMAN
	const CINNABARPOKECENTER_LINK_RECEPTIONIST
	const CINNABARPOKECENTER_CHANSEY

; yellow: CinnabarPokecenter_Script also calls: Serial_TryEstablishingExternallyClockedConnection

CinnabarPokecenterHiddenPrintBenchGuyTextScript:
; TODO(yellow): hidden event PrintBenchGuyText, SPRITE_FACING_UP
	end

CinnabarPokecenterCooltrainerFText:
	text "You can cancel"
	line "evolution."

	para "When a #mon is"
	line "evolving, you can"
	cont "stop it and leave"
	cont "it the way it is."
	done

CinnabarPokecenterGentlemanText:
	text "Do you have any"
	line "friends?"

	para "#mon you get"
	line "in trades grow"
	cont "very quickly."

	para "I think it's"
	line "worth a try!"
	done

CinnabarPokecenterLinkReceptionistTodoText:
	; TODO(yellow): placeholder; cable club receptionist (PC: link is on Pokecenter 2F)
	text "…"
	done

CinnabarPokecenterChanseyTodoText:
	; TODO(yellow): placeholder; callfar PokecenterChanseyText
	text "…"
	done
