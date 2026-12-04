; yellow-import: generated sha1 02e383dcb190dd2e33b089376d7e8a3d1cd20c76 (edit freely; any edit keeps --apply from overwriting it)
; TODO(yellow): scripted — 4 item(s); see utils/yellow/README.md
MtMoonPokecenter_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  3,  7, ROUTE_4, 1
	warp_event  4,  7, ROUTE_4, 1

	def_coord_events

	def_bg_events
	bg_event  0,  4, BGEVENT_READ, MtMoonPokecenterHiddenPrintBenchGuyTextScript
	bg_event 13,  3, BGEVENT_JUMPSTD, pcscript

	def_object_events
	pc_nurse_event  3,  1
	object_event  4,  3, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, MtMoonPokecenterYoungsterText, -1
	object_event  7,  3, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, MtMoonPokecenterGentlemanText, -1
	object_event 10,  6, SPRITE_POKEFAN_M, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 1, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, MtMoonPokecenterMagikarpSalesmanIGotADealText, -1
	object_event  7,  2, SPRITE_BOOK_PAPER_POKEDEX, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptext, MtMoonPokecenterClipboardText, -1
	object_event 11,  2, SPRITE_LINK_RECEPTIONIST, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, MtMoonPokecenterLinkReceptionistTodoText, -1
	pokemon_event  4,  1, CHANSEY, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_PINK, MtMoonPokecenterChanseyTodoText, -1

	object_const_def
	const MTMOONPOKECENTER_NURSE
	const MTMOONPOKECENTER_YOUNGSTER
	const MTMOONPOKECENTER_GENTLEMAN
	const MTMOONPOKECENTER_MAGIKARP_SALESMAN
	const MTMOONPOKECENTER_CLIPBOARD
	const MTMOONPOKECENTER_LINK_RECEPTIONIST
	const MTMOONPOKECENTER_CHANSEY

; yellow: MtMoonPokecenter_Script also calls: Serial_TryEstablishingExternallyClockedConnection

MtMoonPokecenterHiddenPrintBenchGuyTextScript:
; TODO(yellow): hidden event PrintBenchGuyText, SPRITE_FACING_LEFT
	end

MtMoonPokecenterYoungsterText:
	text "I've 6 # BALLs"
	line "set in my belt."

	para "At most, you can"
	line "carry 6 #mon."
	done

MtMoonPokecenterGentlemanText:
	text "Team Rocket"
	line "attacks Cerulean"
	cont "citizens..."

	para "Team Rocket is"
	line "always in the"
	cont "news!"
	done

MtMoonPokecenterMagikarpSalesmanIGotADealText:
	text "Man: Hello, there!"
	line "Have I got a deal"
	cont "just for you!"

	para "I'll let you have"
	line "a swell Magikarp"
	cont "for just ¥500!"
	cont "What do you say?"
	done

MtMoonPokecenterClipboardText:
	text ""
	done

MtMoonPokecenterLinkReceptionistTodoText:
	; TODO(yellow): placeholder; cable club receptionist (PC: link is on Pokecenter 2F)
	text "…"
	done

MtMoonPokecenterChanseyTodoText:
	; TODO(yellow): placeholder; callfar PokecenterChanseyText
	text "…"
	done

MtMoonPokecenterMagikarpSalesmanNoText:
	text "No? I'm only"
	line "doing this as a"
	cont "favor to you!"
	done

MtMoonPokecenterMagikarpSalesmanNoMoneyText:
	text "You'll need more"
	line "money than that!"
	done

MtMoonPokecenterMagikarpSalesmanNoRefundsText:
	text "Man: Well, I don't"
	line "give refunds!"
	done
