VermilionCity_MapScriptHeader:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_NEWMAP, .LeftFanClub

INCLUDE "data/maps/yellow_warps/VermilionCity.asm"

	def_coord_events
	coord_event 18, 30, SCENE_ALWAYS, .TicketCheckScript ; the dock gate

	def_bg_events
	bg_event 27,  3, BGEVENT_JUMPTEXT, .SignText ; TEXT_VERMILIONCITY_SIGN
	bg_event 37, 13, BGEVENT_JUMPTEXT, .NoticeSignText ; TEXT_VERMILIONCITY_NOTICE_SIGN
	bg_event 24, 13, BGEVENT_JUMPSTD, martsign ; TEXT_VERMILIONCITY_MART_SIGN
	bg_event 12,  3, BGEVENT_JUMPSTD, pokecentersign ; TEXT_VERMILIONCITY_POKECENTER_SIGN
	bg_event  7, 13, BGEVENT_JUMPTEXT, .PokemonFanClubSignText ; TEXT_VERMILIONCITY_POKEMON_FAN_CLUB_SIGN
	bg_event  7, 19, BGEVENT_JUMPTEXT, .GymSignText ; TEXT_VERMILIONCITY_GYM_SIGN
	bg_event 29, 15, BGEVENT_JUMPTEXT, .HarborSignText ; TEXT_VERMILIONCITY_HARBOR_SIGN
	bg_event 14, 11, BGEVENT_ITEM + MAX_ETHER, EVENT_VERMILION_CITY_HIDDEN_MAX_ETHER ; HiddenItems

	def_object_events
	object_event 19, 7, SPRITE_ACE_TRAINER_F, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 2, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .BeautyText, -1 ; TEXT_VERMILIONCITY_BEAUTY
	object_event 14, 6, SPRITE_GRAMPS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, .Gambler1Script, -1 ; TEXT_VERMILIONCITY_GAMBLER1
	object_event 19, 30, SPRITE_SAILOR, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, .Sailor1Script, -1 ; TEXT_VERMILIONCITY_SAILOR1
	object_event 30, 7, SPRITE_GRAMPS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Gambler2Text, -1 ; TEXT_VERMILIONCITY_GAMBLER2
	object_event 29, 9, SPRITE_MON_ICON, SPRITEMOVEDATA_POKEMON, 0, MACHOP, -1, PAL_MON_BROWN, OBJECTTYPE_SCRIPT, NO_FORM, .MachopScript, -1 ; TEXT_VERMILIONCITY_MACHOP
	object_event 25, 27, SPRITE_SAILOR, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 2, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Sailor2Text, -1 ; TEXT_VERMILIONCITY_SAILOR2
	object_event 19, 15, SPRITE_OFFICER_F, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, .JennyScript, -1 ; TEXT_VERMILIONCITY_OFFICER_JENNY
	cuttree_event 15, 18, -1

.LeftFanClub: ; the fans move on once the voucher leaves the club
	checkevent EVENT_GOT_BIKE_VOUCHER
	iffalsefwd .NoVoucher
	setevent EVENT_LEFT_FANCLUB_AFTER_BIKE_VOUCHER
.NoVoucher:
	endcallback

.BeautyText:
	text "We're careful"
	line "about pollution!"
	para "We've heard GRIMER"
	line "multiplies in"
	cont "toxic sludge!"
	done

.Gambler1BeforeText:
	text "Did you see S.S."
	line "ANNE moored in"
	cont "the harbor?"
	done

.Gambler1AfterText:
	text "So, S.S.ANNE has"
	line "departed!"
	para "She'll be back in"
	line "about a year."
	done

.Gambler1Script:
	checkevent EVENT_SS_ANNE_LEFT
	iftrue_jumptextfaceplayer .Gambler1AfterText
	jumptextfaceplayer .Gambler1BeforeText

	object_const_def
	const VERMILIONCITY_BEAUTY
	const VERMILIONCITY_GAMBLER1
	const VERMILIONCITY_SAILOR1

.TicketCheckScript: ; walking down to the dock
	readvar VAR_FACING
	ifnotequal DOWN, .pass
	turnobject VERMILIONCITY_SAILOR1, LEFT
	checkevent EVENT_SS_ANNE_LEFT
	iftruefwd .turned_back
	opentext
	writetext .Sailor1DoYouHaveATicketText
	promptbutton
	checkkeyitem S_S_TICKET
	iffalsefwd .no_ticket
	writetext .Sailor1FlashedTicketText
	waitbutton
	closetext
	turnobject VERMILIONCITY_SAILOR1, UP
.pass
	end

.no_ticket
	writetext .Sailor1YouNeedATicketText
	waitbutton
	closetext
	applyonemovement PLAYER, step_up
	end

.turned_back
	showtext .Sailor1ShipSetSailText
	applyonemovement PLAYER, step_up
	end

.Sailor1Script:
	checkevent EVENT_SS_ANNE_LEFT
	iftrue_jumptextfaceplayer .Sailor1ShipSetSailText
	jumptextfaceplayer .Sailor1WelcomeToSSAnneText

.Sailor1WelcomeToSSAnneText:
	text "Welcome to S.S."
	line "ANNE!"
	done

.Sailor1DoYouHaveATicketText:
	text "Welcome to S.S."
	line "ANNE!"

	para "Excuse me, do you"
	line "have a ticket?"
	done

.Sailor1FlashedTicketText:
	text "<PLAYER> flashed"
	line "the S.S.TICKET!"

	para "Great! Welcome to"
	line "S.S.ANNE!"
	done

.Sailor1YouNeedATicketText:
	text "<PLAYER> doesn't"
	line "have the needed"
	cont "S.S.TICKET."

	para "Sorry!"

	para "You need a ticket"
	line "to get aboard."
	done

.Sailor1ShipSetSailText:
	text "The ship set sail."
	done

.Gambler2Text:
	text "I'm putting up a"
	line "building on this"
	cont "plot of land."
	para "My POKéMON is"
	line "tamping the land."
	done

.Sailor2Text:
	text "S.S.ANNE is a"
	line "famous luxury"
	cont "cruise ship."
	para "We visit VERMILION"
	line "once a year."
	done

.SignText:
	text "VERMILION CITY"
	line "The Port of"
	cont "Exquisite Sunsets"
	done

.NoticeSignText:
	text "NOTICE!"
	para "ROUTE 12 may be"
	line "blocked off by a"
	cont "sleeping POKéMON."
	para "Detour through"
	line "ROCK TUNNEL to"
	cont "LAVENDER TOWN."
	para "VERMILION POLICE"
	done

.PokemonFanClubSignText:
	text "POKéMON FAN CLUB"
	line "All POKéMON fans"
	cont "welcome!"
	done

.GymSignText:
	text "VERMILION CITY"
	line "POKéMON GYM"
	cont "LEADER: LT.SURGE"
	para "The Lightning"
	line "American!"
	done

.HarborSignText:
	text "VERMILION HARBOR"
	done

.MachopScript:
	opentext
	writetext .MachopText
	cry MACHOP
	waitsfx
	promptbutton
	writetext .StompingText
	waitendtext

.MachopText:
	text "MACHOP: Guoh!"
	line "Gogogoh!"
	done

.StompingText:
	text "A MACHOP is"
	line "stomping the land"
	cont "flat."
	done

.JennyScript:
	checkevent EVENT_GOT_SQUIRTLE_FROM_OFFICER_JENNY
	iftruefwd .JennyOffer
	checkflag ENGINE_THUNDERBADGE
	iffalse_jumptextfaceplayer .JennySquirtleText
.JennyOffer:
	offer_mon EVENT_GOT_SQUIRTLE_FROM_OFFICER_JENNY, SQUIRTLE, 10, .JennyOfferText, .JennyThanksText, .JennyRefusedText, .JennyAfterText

.JennySquirtleText:
	text "I just caught a"
	line "SQUIRTLE that was"
	cont "always getting"
	cont "into mischief."

	para "I think it needs a"
	line "good trainer to"
	cont "set it straight."
	done

.JennyOfferText:
	text "You have the"
	line "THUNDERBADGE!?"

	para "You must be a"
	line "good trainer!"

	para "I just caught a"
	line "SQUIRTLE that was"
	cont "always getting"
	cont "into mischief."

	para "Would you take"
	line "good care of it?"
	done

.JennyThanksText:
	text "OK! Please treat"
	line "SQUIRTLE right!"
	done

.JennyRefusedText:
	text "Oh... What am I"
	line "to do now?"
	done

.JennyAfterText:
	text "How is SQUIRTLE"
	line "doing?"
	done
