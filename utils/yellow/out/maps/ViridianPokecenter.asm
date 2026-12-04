; yellow-import: generated sha1 9307153c1cd5e2f367fc81cd16df151fdf4fb62a (edit freely; any edit keeps --apply from overwriting it)
; TODO(yellow): scripted — 3 item(s); see utils/yellow/README.md
ViridianPokecenter_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  3,  7, VIRIDIAN_CITY, 1
	warp_event  4,  7, VIRIDIAN_CITY, 1

	def_coord_events

	def_bg_events
	bg_event  0,  4, BGEVENT_READ, ViridianPokecenterHiddenPrintBenchGuyTextScript
	bg_event 13,  3, BGEVENT_JUMPSTD, pcscript

	def_object_events
	pc_nurse_event  3,  1
	object_event 10,  5, SPRITE_GENTLEMAN, SPRITEMOVEDATA_WALK_UP_DOWN, 1, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, ViridianPokecenterGentlemanText, -1
	object_event  4,  3, SPRITE_ACE_TRAINER_M, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, ViridianPokecenterCooltrainerMText, -1
	object_event 11,  2, SPRITE_LINK_RECEPTIONIST, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, ViridianPokecenterLinkReceptionistTodoText, -1
	pokemon_event  4,  1, CHANSEY, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_PINK, ViridianPokeCenterChanseyTodoText, -1

	object_const_def
	const VIRIDIANPOKECENTER_NURSE
	const VIRIDIANPOKECENTER_GENTLEMAN
	const VIRIDIANPOKECENTER_COOLTRAINER_M
	const VIRIDIANPOKECENTER_LINK_RECEPTIONIST
	const VIRIDIANPOKECENTER_CHANSEY

; yellow: ViridianPokecenter_Script also calls: Serial_TryEstablishingExternallyClockedConnection

ViridianPokecenterHiddenPrintBenchGuyTextScript:
; TODO(yellow): hidden event PrintBenchGuyText, SPRITE_FACING_LEFT
	end

ViridianPokecenterGentlemanText:
	text "You can use that"
	line "PC in the corner."

	para "The receptionist"
	line "told me. So kind!"
	done

ViridianPokecenterCooltrainerMText:
	text "There's a #mon"
	line "Center in every"
	cont "town ahead."

	para "They don't charge"
	line "any money either!"
	done

ViridianPokecenterLinkReceptionistTodoText:
	; TODO(yellow): placeholder; cable club receptionist (PC: link is on Pokecenter 2F)
	text "…"
	done

ViridianPokeCenterChanseyTodoText:
	; TODO(yellow): placeholder; callfar PokecenterChanseyText
	text "…"
	done
