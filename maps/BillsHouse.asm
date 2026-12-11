BillsHouse_MapScriptHeader:
	arrive_scenes BILLSHOUSE

INCLUDE "data/maps/yellow_warps/BillsHouse.asm"

	def_coord_events

	def_bg_events
	bg_event  1,  4, BGEVENT_UP, .PCScript

	def_object_events
	object_event 6, 5, SPRITE_MON_ICON, SPRITEMOVEDATA_POKEMON, 0, NIDORINO, -1, PAL_MON_PURPLE, OBJECTTYPE_SCRIPT, NO_FORM, .BillPokemonScript, EVENT_HIDE_BILL_POKEMON ; M7: Yellow's SPRITE_MONSTER
	object_event 4, 4, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, .BillSSTicketScript, EVENT_HIDE_BILL_1 ; TEXT_BILLSHOUSE_BILL_SS_TICKET
	object_event 6, 5, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .BillCheckOutMyRarePokemonText, EVENT_HIDE_BILL_2 ; TEXT_BILLSHOUSE_BILL_CHECK_OUT_MY_RARE_POKEMON

	object_const_def
	const BILLSHOUSE_BILL_POKEMON
	const BILLSHOUSE_BILL1
	const BILLSHOUSE_BILL2

	arrive_scripts BILLSHOUSE

.Arrive: ; until Bill is himself, a well Pikachu wanders off, puzzled
	checkevent EVENT_MET_BILL_2
	iftruefwd .End
	checkpikawell
	iffalsefwd .End
	pikamove .PikachuPuzzled
	showemote EMOTE_QUESTION, FOLLOWER_PIKACHU, 30
	pikastay
.End:
	end

.PikachuPuzzled:
	step_right
	step_right
	step_right
	step_up
	step_end

.BillPokemonScript: ; asks for help, then walks into the Teleporter
	faceplayer
	opentext
	writetext .BillImNotAPokemonText
	yesorno
	iftruefwd .yes
	writetext .BillNoYouGottaHelpText
	promptbutton
.yes
	writetext .BillUseSeparationSystemText
	waitbutton
	closetext
	readvar VAR_FACING
	ifequalfwd DOWN, .around ; the player is above him: walk around
	applymovement BILLSHOUSE_BILL_POKEMON, .BillToTeleporter
	sjumpfwd .in
.around
	pikadodge UP
	pikadodge RIGHT, .PikachuAroundRight ; Yellow's way, clear of Bill
	applymovement BILLSHOUSE_BILL_POKEMON, .BillAroundPlayer
.in
	disappear BILLSHOUSE_BILL_POKEMON
	setevent EVENT_BILL_SAID_USE_CELL_SEPARATOR
	end

.PikachuAroundRight:
	step_up
	step_left
	step_left
	step_down
	turn_head_right
	step_end

.BillAroundPlayer:
	step_right
	step_up
	step_up
	step_left
	step_up
	step_end

.BillToTeleporter:
	step_up
	step_up
	step_up
	step_end

.PCScript:
	checkevent EVENT_LEFT_BILLS_HOUSE_AFTER_HELPING
	iftrue .PokemonList
	checkevent EVENT_USED_CELL_SEPARATOR_ON_BILL
	iftrue_jumptext .MonitorText
	checkevent EVENT_BILL_SAID_USE_CELL_SEPARATOR
	iffalse_jumptext .MonitorText
	opentext
	writetext .InitiatedText
	promptbutton
	playmusic MUSIC_NONE
	pause 16
	playsound SFX_BOOT_PC
	waitsfx
	pause 92
	playsound SFX_GLASS_TING
	waitsfx
	pause 80
	playsound SFX_WARP_TO
	waitsfx
	pause 48
	playsound SFX_GLASS_TING
	waitsfx
	pause 32
	playsound SFX_ITEM
	waitsfx
	closetext
	playmapmusic
	setevent EVENT_USED_CELL_SEPARATOR_ON_BILL
	moveobject BILLSHOUSE_BILL1, 1, 2 ; out of the Teleporter
	appear BILLSHOUSE_BILL1
	checkpikastaying ; the puzzled one
	iffalsefwd .bill_out
	turnobject FOLLOWER_PIKACHU, LEFT
	showemote EMOTE_SHOCK, FOLLOWER_PIKACHU, 30
.bill_out
	applymovement BILLSHOUSE_BILL1, .BillLeavesTeleporter
	setevent EVENT_MET_BILL
	setevent EVENT_MET_BILL_2
	applymovement PLAYER, .PlayerToBill
	turnobject PLAYER, UP
	turnobject BILLSHOUSE_BILL1, DOWN
	sjumpfwd .ticket

.BillLeavesTeleporter:
	step_down
	step_right
	step_right
	step_right
	step_down
	step_end

.PlayerToBill:
	step_right
	step_right
	step_right
	step_end

.BillSSTicketScript:
	faceplayer
.ticket
	checkevent EVENT_GOT_SS_TICKET
	iftrue_jumptext .BillWhyDontYouGoInsteadOfMeText
	opentext
	writetext .BillThankYouText
	promptbutton
	verbosegivekeyitem S_S_TICKET
	setevent EVENT_GOT_SS_TICKET
	clearevent EVENT_HIDE_CERULEAN_GUARD_1
	setevent EVENT_HIDE_CERULEAN_GUARD_2
	jumpopenedtext .BillWhyDontYouGoInsteadOfMeText

.BillImNotAPokemonText:
	text "Hiya! I'm a"
	line "POKéMON..."
	cont "...No I'm not!"

	para "Call me BILL!"
	line "I'm a true blue"
	cont "POKéMANIAC! Hey!"
	cont "What's with that"
	cont "skeptical look?"

	para "I'm not joshing"
	line "you, I screwed up"
	cont "an experiment and"
	cont "got combined with"
	cont "a POKéMON!"

	para "So, how about it?"
	line "Help me out here!"
	done

.BillUseSeparationSystemText:
	text "When I'm in the"
	line "TELEPORTER, go to"
	cont "my PC and run the"
	cont "Cell Separation"
	cont "System!"
	done

.BillNoYouGottaHelpText:
	text "No!? Come on, you"
	line "gotta help a guy"
	cont "in deep trouble!"

	para "What do you say,"
	line "chief? Please?"
	cont "OK? All right!"
	done

.BillThankYouText:
	text "BILL: Yeehah!"
	line "Thanks, bud! I"
	cont "owe you one!"

	para "So, did you come"
	line "to see my POKéMON"
	cont "collection?"
	cont "You didn't?"
	cont "That's a bummer."

	para "I've got to thank"
	line "you... Oh here,"
	cont "maybe this'll do."
	done

.BillWhyDontYouGoInsteadOfMeText:
	text "That cruise ship,"
	line "S.S.ANNE, is in"
	cont "VERMILION CITY."
	cont "Its passengers"
	cont "are all trainers!"

	para "They invited me"
	line "to their party,"
	cont "but I can't stand"
	cont "fancy do's. Why"
	cont "don't you go"
	cont "instead of me?"
	done

.MonitorText:
	text "TELEPORTER is"
	line "displayed on the"
	cont "PC monitor."
	done

.InitiatedText:
	text "<PLAYER> initiated"
	line "TELEPORTER's Cell"
	cont "Separator!"
	done

.PokemonList: ; Yellow's: pick one to see its Pokédex entry
	opentext
	writetext .PokemonListText
	promptbutton
.ListLoop:
	writetext .WhichPokemonText
	loadmenu .ListMenu
	verticalmenu
	closewindow
	ifequalfwd 1, .Eevee
	ifequalfwd 2, .Flareon
	ifequalfwd 3, .Jolteon
	ifequalfwd 4, .Vaporeon
	endtext

.Eevee:
	setmonval EEVEE
	sjumpfwd .ShowEntry
.Flareon:
	setmonval FLAREON
	sjumpfwd .ShowEntry
.Jolteon:
	setmonval JOLTEON
	sjumpfwd .ShowEntry
.Vaporeon:
	setmonval VAPOREON
.ShowEntry:
	closetext
	special SpecialShowDexEntry
	opentext
	sjump .ListLoop

.ListMenu:
	db MENU_BACKUP_TILES
	menu_coords 0, 0, 10, 11
	dw .ListMenuData
	db 1 ; default option

.ListMenuData:
	db STATICMENU_CURSOR ; flags
	db 5 ; items
	db "EEVEE@"
	db "FLAREON@"
	db "JOLTEON@"
	db "VAPOREON@"
	db "CANCEL@"

.PokemonListText:
	text "BILL's favorite"
	line "POKéMON list!"
	prompt

.WhichPokemonText:
	text "Which POKéMON do"
	line "you want to see?"
	done

.BillCheckOutMyRarePokemonText:
	text "BILL: Look, bud,"
	line "just check out"
	cont "some of my rare"
	cont "POKéMON on my PC!"
	done
