; yellow-import: generated sha1 0c066c411cbba1b9c984e1f5e0ac058b5fb82f4f (edit freely; any edit keeps --apply from overwriting it)
; TODO(yellow): scripted — 4 item(s); see utils/yellow/README.md
PewterPokecenter_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  3,  7, PEWTER_CITY, 7
	warp_event  4,  7, PEWTER_CITY, 7

	def_coord_events

	def_bg_events
	bg_event  0,  4, BGEVENT_READ, PewterPokecenterHiddenPrintBenchGuyTextScript
	bg_event 13,  3, BGEVENT_JUMPSTD, pcscript

	def_object_events
	pc_nurse_event  3,  1
	object_event 11,  7, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, PewterPokecenterGentlemanText, -1
	pokemon_event  1,  3, JIGGLYPUFF, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_PINK, PewterPokecenterJigglypuffText, -1
	object_event 11,  2, SPRITE_LINK_RECEPTIONIST, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, PewterPokecenterLinkReceptionistTodoText, -1
	object_event  4,  3, SPRITE_LASS, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, PewterPokecenterText3, -1
	pokemon_event  4,  1, CHANSEY, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_PINK, PewterPokecenterChanseyTodoText, -1

	object_const_def
	const PEWTERPOKECENTER_NURSE
	const PEWTERPOKECENTER_GENTLEMAN
	const PEWTERPOKECENTER_JIGGLYPUFF
	const PEWTERPOKECENTER_LINK_RECEPTIONIST
	const PEWTERPOKECENTER_COOLTRAINER_F
	const PEWTERPOKECENTER_CHANSEY

; yellow: PewterPokecenter_Script also calls: Serial_TryEstablishingExternallyClockedConnection

PewterPokecenterHiddenPrintBenchGuyTextScript:
; TODO(yellow): hidden event PrintBenchGuyText, SPRITE_FACING_LEFT
	end

PewterPokecenterGentlemanText:
	text "What!?"

	para "Team Rocket is"
	line "at Mt.Moon? Huh?"
	cont "I'm on the phone!"

	para "Scram!"
	done

PewterPokecenterJigglypuffText:
	text "Jigglypuff: Puu"
	line "pupuu!"
	done

PewterPokecenterLinkReceptionistTodoText:
	; TODO(yellow): placeholder; cable club receptionist (PC: link is on Pokecenter 2F)
	text "…"
	done

PewterPokecenterText3:
	text "#mon Centers"
	line "are wonderful!"

	para "They heal #mon"
	line "completely."

	para "Even conditions"
	line "like sleep, burn,"
	cont "poison and others"
	cont "are cured."
	done

PewterPokecenterChanseyTodoText:
	; TODO(yellow): placeholder; callfar PokecenterChanseyText
	text "…"
	done
