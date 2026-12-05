; yellow-import: generated sha1 08786910867252cb9112766fedb09dd53ca54331 (edit freely; any edit keeps --apply from overwriting it)
; TODO(yellow): scripted — 3 item(s); see utils/yellow/README.md
FuchsiaPokecenter_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  3,  7, FUCHSIA_CITY, 3
	warp_event  4,  7, FUCHSIA_CITY, 3

	def_coord_events

	def_bg_events
	bg_event 13,  3, BGEVENT_JUMPSTD, pcscript
	bg_event  0,  4, BGEVENT_READ, FuchsiaPokecenterHiddenPrintBenchGuyTextScript

	def_object_events
	pc_nurse_event  3,  1
	object_event  4,  3, SPRITE_ROCKER, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, FuchsiaPokecenterRockerText, -1
	object_event  6,  5, SPRITE_LASS, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 1, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, FuchsiaPokecenterCooltrainerFText, -1
	object_event 11,  2, SPRITE_LINK_RECEPTIONIST, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, FuchsiaPokecenterLinkReceptionistTodoText, -1
	pokemon_event  4,  1, CHANSEY, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_PINK, FuchsiaPokecenterChanseyTodoText, -1

	object_const_def
	const FUCHSIAPOKECENTER_NURSE
	const FUCHSIAPOKECENTER_ROCKER
	const FUCHSIAPOKECENTER_COOLTRAINER_F
	const FUCHSIAPOKECENTER_LINK_RECEPTIONIST
	const FUCHSIAPOKECENTER_CHANSEY

; yellow: FuchsiaPokecenter_Script also calls: Serial_TryEstablishingExternallyClockedConnection

FuchsiaPokecenterHiddenPrintBenchGuyTextScript:
; TODO(yellow): hidden event PrintBenchGuyText, SPRITE_FACING_UP
	end

FuchsiaPokecenterRockerText:
	text "You can't win"
	line "with just one"
	cont "strong #mon."

	para "It's tough, but"
	line "you have to raise"
	cont "them evenly."
	done

FuchsiaPokecenterCooltrainerFText:
	text "There's a narrow"
	line "trail west of"
	cont "Viridian City."

	para "It goes to #mon"
	line "League HQ."
	cont "The HQ governs"
	cont "all trainers."
	done

FuchsiaPokecenterLinkReceptionistTodoText:
	; TODO(yellow): placeholder; cable club receptionist (PC: link is on Pokecenter 2F)
	text "…"
	done

FuchsiaPokecenterChanseyTodoText:
	; TODO(yellow): placeholder; callfar PokecenterChanseyText
	text "…"
	done
