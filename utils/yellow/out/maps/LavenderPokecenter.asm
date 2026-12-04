; yellow-import: generated sha1 cabaaeb021901d3070b373e6299ccf319c3ea84f (edit freely; any edit keeps --apply from overwriting it)
; TODO(yellow): scripted — 3 item(s); see utils/yellow/README.md
LavenderPokecenter_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  3,  7, LAVENDER_TOWN, 1
	warp_event  4,  7, LAVENDER_TOWN, 1

	def_coord_events

	def_bg_events
	bg_event  0,  4, BGEVENT_READ, LavenderPokecenterHiddenPrintBenchGuyTextScript
	bg_event 13,  3, BGEVENT_JUMPSTD, pcscript

	def_object_events
	pc_nurse_event  3,  1
	object_event  5,  3, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, LavenderPokecenterGentlemanText, -1
	object_event 10,  5, SPRITE_TWIN, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 1, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, LavenderPokecenterLittleGirlText, -1
	object_event 11,  2, SPRITE_LINK_RECEPTIONIST, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, LavenderPokecenterLinkReceptionistTodoText, -1
	pokemon_event  4,  1, CHANSEY, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_PINK, LavenderPokecenterChanseyTodoText, -1

	object_const_def
	const LAVENDERPOKECENTER_NURSE
	const LAVENDERPOKECENTER_GENTLEMAN
	const LAVENDERPOKECENTER_LITTLE_GIRL
	const LAVENDERPOKECENTER_LINK_RECEPTIONIST
	const LAVENDERPOKECENTER_CHANSEY

; yellow: LavenderPokecenter_Script also calls: Serial_TryEstablishingExternallyClockedConnection

LavenderPokecenterHiddenPrintBenchGuyTextScript:
; TODO(yellow): hidden event PrintBenchGuyText, SPRITE_FACING_LEFT
	end

LavenderPokecenterGentlemanText:
	text "Team Rocket will"
	line "do anything for"
	cont "the sake of gold!"
	done

LavenderPokecenterLittleGirlText:
	text "I saw Cubone's"
	line "mother die trying"
	cont "to escape from"
	cont "Team Rocket!"
	done

LavenderPokecenterLinkReceptionistTodoText:
	; TODO(yellow): placeholder; cable club receptionist (PC: link is on Pokecenter 2F)
	text "…"
	done

LavenderPokecenterChanseyTodoText:
	; TODO(yellow): placeholder; callfar PokecenterChanseyText
	text "…"
	done
