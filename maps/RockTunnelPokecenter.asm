; yellow-import: generated sha1 a01ca6c0f8a24037f7209602c9f378ad39909385 (edit freely; any edit keeps --apply from overwriting it)
; TODO(yellow): scripted — 3 item(s); see utils/yellow/README.md
RockTunnelPokecenter_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  3,  7, ROUTE_10, 1
	warp_event  4,  7, ROUTE_10, 1

	def_coord_events

	def_bg_events
	bg_event  0,  4, BGEVENT_READ, RockTunnelPokecenterHiddenPrintBenchGuyTextScript
	bg_event 13,  3, BGEVENT_JUMPSTD, pcscript

	def_object_events
	pc_nurse_event  3,  1
	object_event  7,  3, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, RockTunnelPokecenterGentlemanText, -1
	object_event  2,  5, SPRITE_FISHER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, RockTunnelPokecenterFisherText, -1
	object_event 11,  2, SPRITE_LINK_RECEPTIONIST, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, RockTunnelPokecenterLinkReceptionistTodoText, -1
	pokemon_event  4,  1, CHANSEY, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_PINK, RockTunnelPokecenterChanseyTodoText, -1

	object_const_def
	const ROCKTUNNELPOKECENTER_NURSE
	const ROCKTUNNELPOKECENTER_GENTLEMAN
	const ROCKTUNNELPOKECENTER_FISHER
	const ROCKTUNNELPOKECENTER_LINK_RECEPTIONIST
	const ROCKTUNNELPOKECENTER_CHANSEY

; yellow: RockTunnelPokecenter_Script also calls: Serial_TryEstablishingExternallyClockedConnection

RockTunnelPokecenterHiddenPrintBenchGuyTextScript:
; TODO(yellow): hidden event PrintBenchGuyText, SPRITE_FACING_LEFT
	end

RockTunnelPokecenterGentlemanText:
	text "The element types"
	line "of #mon make"
	cont "them stronger"
	cont "than some types"
	cont "and weaker than"
	cont "others!"
	done

RockTunnelPokecenterFisherText:
	text "I sold a useless"
	line "Nugget for ¥5000!"
	done

RockTunnelPokecenterLinkReceptionistTodoText:
	; TODO(yellow): placeholder; cable club receptionist (PC: link is on Pokecenter 2F)
	text "…"
	done

RockTunnelPokecenterChanseyTodoText:
	; TODO(yellow): placeholder; callfar PokecenterChanseyText
	text "…"
	done
