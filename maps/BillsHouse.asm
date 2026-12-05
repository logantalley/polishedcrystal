BillsHouse_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  2,  7, ROUTE_25, 1
	warp_event  3,  7, ROUTE_25, 1

	def_coord_events

	def_bg_events
	bg_event  1,  4, BGEVENT_UP, BillsHousePCScript

	def_object_events
	object_event  6,  5, SPRITE_MON_ICON, SPRITEMOVEDATA_POKEMON, 0, NIDORINO, -1, PAL_MON_PURPLE, OBJECTTYPE_SCRIPT, NO_FORM, BillsHouseBillPokemonScript, EVENT_TOGGLE_BILL_POKEMON
	object_event  4,  4, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, BillsHouseBillSSTicketScript, EVENT_TOGGLE_BILL_1
	object_event  6,  5, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, BillsHouseBillCheckOutMyRarePokemonText, EVENT_TOGGLE_BILL_2

	object_const_def
	const BILLSHOUSE_BILL_POKEMON
	const BILLSHOUSE_BILL1
	const BILLSHOUSE_BILL2

; Yellow's Pikachu reacts to Bill (confused) and gets out of his way; its
; walk into the Cell Separator is not ported.

BillsHouseBillPokemonScript:
	faceplayer
	opentext
	writetext BillsHouseBillImNotAPokemonText
	yesorno
	iftruefwd .Help
	writetext BillsHouseBillNoYouGottaHelpText
.Help:
	writetext BillsHouseBillUseSeparationSystemText
	waitbutton
	closetext
	special CheckPikachuShown
	iffalsefwd .no_pikachu
	showemote EMOTE_QUESTION, PIKACHU_FOLLOWER_MAPOBJ, 30
	special PikachuFollowerHide
.no_pikachu
	setlasttalked BILLSHOUSE_BILL_POKEMON
	readvar VAR_FACING
	ifequalfwd DOWN, .WalkAround
	applymovement BILLSHOUSE_BILL_POKEMON, BillsHouseBillToCellSeparatorMovement
	sjumpfwd .InSeparator

.WalkAround:
	applymovement BILLSHOUSE_BILL_POKEMON, BillsHouseBillWalkAroundPlayerMovement
.InSeparator:
	disappear BILLSHOUSE_BILL_POKEMON
	setevent EVENT_BILL_SAID_USE_CELL_SEPARATOR
	end

BillsHousePCScript:
	checkevent EVENT_LEFT_BILLS_HOUSE_AFTER_HELPING
	iftruefwd BillsHousePokemonList
	checkevent EVENT_USED_CELL_SEPARATOR_ON_BILL
	iftrue_jumptext BillsHouseMonitorText
	checkevent EVENT_BILL_SAID_USE_CELL_SEPARATOR
	iffalse_jumptext BillsHouseMonitorText
	opentext
	writetext BillsHouseInitiatedText
	promptbutton
	special Special_FadeOutMusic
	pause 16
	playsound SFX_PUSH_BUTTON
	waitsfx
	pause 60
	closetext
	pause 32
	playsound SFX_GLASS_TING ; Yellow: SFX_TINK, SFX_SHRINK, SFX_TINK, SFX_GET_ITEM_1
	waitsfx
	pause 80
	playsound SFX_SHINE
	waitsfx
	pause 48
	playsound SFX_GLASS_TING
	waitsfx
	pause 32
	playsound SFX_ITEM
	waitsfx
	special RestartMapMusic
	setevent EVENT_USED_CELL_SEPARATOR_ON_BILL
	moveobject BILLSHOUSE_BILL1, 1, 2
	appear BILLSHOUSE_BILL1
	pause 8
	applymovement BILLSHOUSE_BILL1, BillsHouseBillExitMachineMovement
	setevent EVENT_MET_BILL_2
	setevent EVENT_MET_BILL
	readvar VAR_XCOORD
	ifnotequal 1, .Talk
	applymovement PLAYER, BillsHousePlayerWalkToBillMovement
.Talk:
	turnobject PLAYER, UP
	turnobject BILLSHOUSE_BILL1, DOWN
	sjumpfwd BillsHouseBillSSTicket

BillsHouseBillSSTicketScript:
	faceplayer
BillsHouseBillSSTicket:
	opentext
	checkevent EVENT_GOT_SS_TICKET
	iftruefwd .GotTicket
	writetext BillsHouseBillThankYouText
	givekeyitem S_S_TICKET
	setevent EVENT_GOT_SS_TICKET
	writetext SSTicketReceivedText
	playsound SFX_KEY_ITEM
	waitsfx
	promptbutton
	clearevent EVENT_TOGGLE_CERULEAN_GUARD_1
	setevent EVENT_TOGGLE_CERULEAN_GUARD_2
.GotTicket:
	jumpopenedtext BillsHouseBillWhyDontYouGoInsteadOfMeText

BillsHousePokemonList:
	; Yellow's BillsHousePokemonList: Eevee and its evolutions' Pokédex entries
	opentext
	writetext BillsHousePokemonListText1
	promptbutton
.Loop:
	writetext BillsHousePokemonListText2
	loadmenu .MenuHeader
	verticalmenu
	closewindow
	ifequalfwd 1, .Eevee
	ifequalfwd 2, .Flareon
	ifequalfwd 3, .Jolteon
	ifequalfwd 4, .Vaporeon
	endtext

.Eevee:
	setmonval EEVEE
	sjumpfwd .Show

.Flareon:
	setmonval FLAREON
	sjumpfwd .Show

.Jolteon:
	setmonval JOLTEON
	sjumpfwd .Show

.Vaporeon:
	setmonval VAPOREON
.Show:
	special Special_YellowShowDexEntry
	opentext
	sjump .Loop

.MenuHeader:
	db MENU_BACKUP_TILES
	menu_coords 0, 0, 10, 11
	dw .MenuData
	db 1 ; default option

.MenuData:
	db STATICMENU_CURSOR
	db 5 ; items
	db "Eevee@"
	db "Flareon@"
	db "Jolteon@"
	db "Vaporeon@"
	db "Cancel@"

BillsHouseBillToCellSeparatorMovement:
	step_up
	step_up
	step_up
	step_end

BillsHouseBillWalkAroundPlayerMovement:
	step_right
	step_up
	step_up
	step_left
	step_up
	step_end

BillsHouseBillExitMachineMovement:
	step_down
	step_right
	step_right
	step_right
	step_down
	step_end

BillsHousePlayerWalkToBillMovement:
	step_right
	step_right
	step_right
	step_end

BillsHouseMonitorText:
	text "Teleporter is"
	line "displayed on the"
	cont "PC monitor."
	done

BillsHouseInitiatedText:
	text "<PLAYER> initiated"
	line "Teleporter's Cell"
	cont "Separator!@"
	text_end

BillsHousePokemonListText1:
	text "Bill's favorite"
	line "#mon list!"
	done

BillsHousePokemonListText2:
	text "Which #mon do"
	line "you want to see?"
	done

BillsHouseBillImNotAPokemonText:
	text "Hiya! I'm a"
	line "#mon..."
	cont "...No I'm not!"

	para "Call me Bill!"
	line "I'm a true blue"
	cont "#Maniac! Hey!"
	cont "What's with that"
	cont "skeptical look?"

	para "I'm not joshing"
	line "you, I screwed up"
	cont "an experiment and"
	cont "got combined with"
	cont "a #mon!"

	para "So, how about it?"
	line "Help me out here!"
	done

BillsHouseBillThankYouText:
	text "Bill: Yeehah!"
	line "Thanks, bud! I"
	cont "owe you one!"

	para "So, did you come"
	line "to see my #mon"
	cont "collection?"
	cont "You didn't?"
	cont "That's a bummer."

	para "I've got to thank"
	line "you... Oh here,"
	cont "maybe this'll do."
	prompt

BillsHouseBillCheckOutMyRarePokemonText:
	text "Bill: Look, bud,"
	line "just check out"
	cont "some of my rare"
	cont "#mon on my PC!"
	done

BillsHouseBillDontLeaveText:
	text "Whoa, don't go"
	line "anywhere, wait!"
	done

BillsHouseBillUseSeparationSystemText:
	text "When I'm in the"
	line "Teleporter, go to"
	cont "my PC and run the"
	cont "Cell Separation"
	cont "System!"
	done

BillsHouseBillNoYouGottaHelpText:
	text "No!? Come on, you"
	line "gotta help a guy"
	cont "in deep trouble!"

	para "What do you say,"
	line "chief? Please?"
	cont "OK? All right!"
	prompt

SSTicketReceivedText:
	text "<PLAYER> received"
	line "an S.S.Ticket!@"
	text_end

SSTicketNoRoomText:
	text "You've got too"
	line "much stuff, bud!"
	done

BillsHouseBillWhyDontYouGoInsteadOfMeText:
	text "That cruise ship,"
	line "S.S.Anne, is in"
	cont "Vermilion City."
	cont "Its passengers"
	cont "are all trainers!"

	para "They invited me"
	line "to their party,"
	cont "but I can't stand"
	cont "fancy do's. Why"
	cont "don't you go"
	cont "instead of me?"
	done
