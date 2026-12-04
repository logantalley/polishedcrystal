; yellow-import: generated sha1 cb2d6d94b9411c1872917da3de436196a8ba3e8f (edit freely; any edit keeps --apply from overwriting it)
; TODO(yellow): scripted — 3 item(s); see utils/yellow/README.md
SaffronPokecenter_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  3,  7, SAFFRON_CITY, 7
	warp_event  4,  7, SAFFRON_CITY, 7

	def_coord_events

	def_bg_events
	bg_event  0,  4, BGEVENT_READ, SaffronPokecenterHiddenPrintBenchGuyTextScript
	bg_event 13,  3, BGEVENT_JUMPSTD, pcscript

	def_object_events
	pc_nurse_event  3,  1
	object_event  5,  5, SPRITE_BEAUTY, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, SaffronPokecenterBeautyText, -1
	object_event  8,  3, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, SaffronPokecenterGentlemanText, -1
	object_event 11,  2, SPRITE_LINK_RECEPTIONIST, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, SaffronPokecenterLinkReceptionistTodoText, -1
	pokemon_event  4,  1, CHANSEY, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_PINK, SaffronPokecenterChanseyTodoText, -1

	object_const_def
	const SAFFRONPOKECENTER_NURSE
	const SAFFRONPOKECENTER_BEAUTY
	const SAFFRONPOKECENTER_GENTLEMAN
	const SAFFRONPOKECENTER_LINK_RECEPTIONIST
	const SAFFRONPOKECENTER_CHANSEY

; yellow: SaffronPokecenter_Script also calls: Serial_TryEstablishingExternallyClockedConnection

SaffronPokecenterHiddenPrintBenchGuyTextScript:
; TODO(yellow): hidden event PrintBenchGuyText, SPRITE_FACING_UP
	end

SaffronPokecenterBeautyText:
	text "#mon growth"
	line "rates differ from"
	cont "specie to specie."
	done

SaffronPokecenterGentlemanText:
	text "Silph Co. is very"
	line "famous. That's"
	cont "why it attracted"
	cont "Team Rocket!"
	done

SaffronPokecenterLinkReceptionistTodoText:
	; TODO(yellow): placeholder; cable club receptionist (PC: link is on Pokecenter 2F)
	text "…"
	done

SaffronPokecenterChanseyTodoText:
	; TODO(yellow): placeholder; callfar PokecenterChanseyText
	text "…"
	done
