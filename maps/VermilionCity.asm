; yellow-import: generated sha1 77a52c7f306b3a94608ca9987935c06491f61293 (edit freely; any edit keeps --apply from overwriting it)
; TODO(yellow): scripted — 7 item(s); see utils/yellow/README.md
VermilionCity_MapScriptHeader:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_NEWMAP, VermilionCityFlyPoint

	def_warp_events
	warp_event 11,  3, VERMILION_POKECENTER, 1
	warp_event  9, 13, POKEMON_FAN_CLUB, 1
	warp_event 23, 13, VERMILION_MART, 1
	warp_event 12, 19, VERMILION_GYM, 1
	warp_event 23, 19, VERMILION_PIDGEY_HOUSE, 1
	warp_event 18, 31, VERMILION_DOCK, 1
	warp_event 19, 31, VERMILION_DOCK, 1
	warp_event 15, 13, VERMILION_TRADE_HOUSE, 1
	warp_event  7,  3, VERMILION_OLD_ROD_HOUSE, 1

	def_coord_events

	def_bg_events
	bg_event 27,  3, BGEVENT_JUMPTEXT, VermilionCitySignText
	bg_event 37, 13, BGEVENT_JUMPTEXT, VermilionCityNoticeSignText
	bg_event 24, 13, BGEVENT_JUMPSTD, martsign
	bg_event 12,  3, BGEVENT_JUMPSTD, pokecentersign
	bg_event  7, 13, BGEVENT_JUMPTEXT, VermilionCityPokemonFanClubSignText
	bg_event  7, 19, BGEVENT_JUMPTEXT, VermilionCityGymSignText
	bg_event 29, 15, BGEVENT_JUMPTEXT, VermilionCityHarborSignText
	bg_event 14, 11, BGEVENT_ITEM + MAX_ETHER, EVENT_VERMILION_CITY_HIDDEN_MAX_ETHER

	def_object_events
	object_event 19,  7, SPRITE_LASS, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 1, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, VermilionCityBeautyText, -1
	object_event 14,  6, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, VermilionCityGambler1DidYouSeeText, -1
	object_event 19, 30, SPRITE_SAILOR, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, VermilionCitySailor1WelcomeToSSAnneText, -1
	object_event 30,  7, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, VermilionCityGambler2Text, -1
	pokemon_event 29,  9, MACHOP, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_GRAY, VermilionCityMachopText, -1
	object_event 25, 27, SPRITE_SAILOR, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 1, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, VermilionCitySailor2Text, -1
	object_event 19, 15, SPRITE_OFFICER_F, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, VermilionCityOfficerJennyTodoText, -1

	object_const_def
	const VERMILIONCITY_BEAUTY
	const VERMILIONCITY_GAMBLER1
	const VERMILIONCITY_SAILOR1
	const VERMILIONCITY_GAMBLER2
	const VERMILIONCITY_MACHOP
	const VERMILIONCITY_SAILOR2
	const VERMILIONCITY_OFFICER_JENNY

; yellow: VermilionCity_Script also calls: VermilionCityLeftSSAnneCallbackScript, .setFirstLockTrashCanIndex, .checkLeftFanClubAfterBikeVoucher

VermilionCityFlyPoint:
	setflag ENGINE_FLYPOINT_VERMILION
	endcallback

VermilionCityBeautyText:
	text "We're careful"
	line "about pollution!"

	para "We've heard Grimer"
	line "multiplies in"
	cont "toxic sludge!"
	done

VermilionCityGambler1DidYouSeeText:
	text "Did you see S.S."
	line "Anne moored in"
	cont "the harbor?"
	done

VermilionCitySailor1WelcomeToSSAnneText:
	text "Welcome to S.S."
	line "Anne!"
	done

VermilionCityGambler2Text:
	text "I'm putting up a"
	line "building on this"
	cont "plot of land."

	para "My #mon is"
	line "tamping the land."
	done

VermilionCityMachopText:
	text "Machop: Guoh!"
	line "Gogogoh!@"
	text_end

VermilionCitySailor2Text:
	text "S.S.Anne is a"
	line "famous luxury"
	cont "cruise ship."

	para "We visit Vermilion"
	line "once a year."
	done

VermilionCityOfficerJennyTodoText:
	; TODO(yellow): placeholder; farcall VermilionCityPrintOfficerJennyText; checks EVENT_GOT_SQUIRTLE_FROM_OFFICER_JENNY; yes/no; call GetMonName; gives mon SQUIRTLE, 10; call WaitForTextScrollButtonPress; sets EVENT_GOT_SQUIRTLE_FROM_OFFICER_JENNY
	text "…"
	done

VermilionCitySignText:
	text "Vermilion City"
	line "The Port of"
	cont "Exquisite Sunsets"
	done

VermilionCityNoticeSignText:
	text "Notice!"

	para "Route 12 may be"
	line "blocked off by a"
	cont "sleeping #mon."

	para "Detour through"
	line "Rock Tunnel to"
	cont "Lavender Town."

	para "Vermilion Police"
	done

VermilionCityPokemonFanClubSignText:
	text "#mon Fan Club"
	line "All #mon fans"
	cont "welcome!"
	done

VermilionCityGymSignText:
	text "Vermilion City"
	line "#mon Gym"
	cont "Leader: Lt.Surge"

	para "The Lightning "
	line "American!"
	done

VermilionCityHarborSignText:
	text "Vermilion Harbor"
	done

VermilionCityGambler1SSAnneDepartedText:
	text "So, S.S.Anne has"
	line "departed!"

	para "She'll be back in"
	line "about a year."
	done

VermilionCitySailor1DoYouHaveATicketText:
	text "Welcome to S.S."
	line "Anne!"

	para "Excuse me, do you"
	line "have a ticket?"
	prompt

VermilionCitySailor1FlashedTicketText:
	text "<PLAYER> flashed"
	line "the S.S.Ticket!"

	para "Great! Welcome to"
	line "S.S.Anne!"
	done

VermilionCitySailor1YouNeedATicketText:
	text "<PLAYER> doesn't"
	line "have the needed"
	cont "S.S.Ticket."

	para "Sorry!"

	para "You need a ticket"
	line "to get aboard."
	done

VermilionCitySailor1ShipSetSailText:
	text "The ship set sail."
	done

VermilionCityMachopStompingTheLandFlatText:
	text ""

	para "A Machop is"
	line "stomping the land"
	cont "flat."
	done

OfficerJennyText1:
	text "I just caught a"
	line "Squirtle that was"
	cont "always getting"
	cont "into mischief."

	para "I think it needs a"
	line "good trainer to"
	cont "set it straight."
	done

OfficerJennyText2:
	text "You have the"
	line "Thunderbadge!?"

	para "You must be a"
	line "good trainer!"

	para "I just caught a"
	line "Squirtle that was"
	cont "always getting"
	cont "into mischief."

	para "Would you take"
	line "good care of it?"
	done

OfficerJennyText3:
	text "OK! Please treat"
	line "Squirtle right!@"
	text_end

OfficerJennyText4:
	text "Oh... What am I"
	line "to do now?"
	done

OfficerJennyText5:
	text "How is Squirtle"
	line "doing?"
	done
