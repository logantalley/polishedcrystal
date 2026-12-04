; yellow-import: generated sha1 3254ae1cc953dcda96e836ed33be45059a52f823 (edit freely; any edit keeps --apply from overwriting it)
; TODO(yellow): scripted — 3 item(s); see utils/yellow/README.md
CeladonPokecenter_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  3,  7, CELADON_CITY, 6
	warp_event  4,  7, CELADON_CITY, 6

	def_coord_events

	def_bg_events
	bg_event  0,  4, BGEVENT_READ, CeladonPokecenterHiddenPrintBenchGuyTextScript
	bg_event 13,  3, BGEVENT_JUMPSTD, pcscript

	def_object_events
	pc_nurse_event  3,  1
	object_event  7,  3, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, CeladonPokecenterGentlemanText, -1
	object_event 10,  5, SPRITE_BEAUTY, SPRITEMOVEDATA_WANDER, 1, 1, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, CeladonPokecenterBeautyText, -1
	object_event 11,  2, SPRITE_LINK_RECEPTIONIST, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, CeladonPokecenterLinkReceptionistTodoText, -1
	pokemon_event  4,  1, CHANSEY, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_PINK, CeladonPokecenterChanseyTodoText, -1

	object_const_def
	const CELADONPOKECENTER_NURSE
	const CELADONPOKECENTER_GENTLEMAN
	const CELADONPOKECENTER_BEAUTY
	const CELADONPOKECENTER_LINK_RECEPTIONIST
	const CELADONPOKECENTER_CHANSEY

; yellow: CeladonPokecenter_Script also calls: Serial_TryEstablishingExternallyClockedConnection

CeladonPokecenterHiddenPrintBenchGuyTextScript:
; TODO(yellow): hidden event PrintBenchGuyText, SPRITE_FACING_LEFT
	end

CeladonPokecenterGentlemanText:
	text "# Flute awakens"
	line "#mon with a"
	cont "sound that only"
	cont "they can hear!"
	done

CeladonPokecenterBeautyText:
	text "I rode uphill on"
	line "Cycling Road from"
	cont "Fuchsia!"
	done

CeladonPokecenterLinkReceptionistTodoText:
	; TODO(yellow): placeholder; cable club receptionist (PC: link is on Pokecenter 2F)
	text "…"
	done

CeladonPokecenterChanseyTodoText:
	; TODO(yellow): placeholder; callfar PokecenterChanseyText
	text "…"
	done
