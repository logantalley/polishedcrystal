MtMoonPokecenter_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/MtMoonPokecenter.asm"

	def_coord_events

	def_bg_events
	bg_event  0,  4, BGEVENT_LEFT, .BenchGuyScript ; PrintBenchGuyText
	bg_event 13,  3, BGEVENT_UP, .PCScript ; OpenPokemonCenterPC

	def_object_events
	pc_nurse_event 3, 1 ; TEXT_MTMOONPOKECENTER_NURSE
	object_event 4, 3, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .YoungsterText, -1 ; TEXT_MTMOONPOKECENTER_YOUNGSTER
	object_event 7, 3, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .GentlemanText, -1 ; TEXT_MTMOONPOKECENTER_GENTLEMAN
	object_event 10, 6, SPRITE_POKEFAN_M, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 2, -1, 0, OBJECTTYPE_SCRIPT, 0, .SalesmanScript, -1 ; TEXT_MTMOONPOKECENTER_MAGIKARP_SALESMAN
	object_event 7, 2, SPRITE_BOOK_PAPER_POKEDEX, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .ClipboardText, -1 ; TEXT_MTMOONPOKECENTER_CLIPBOARD
	cable_club_event 11, 2 ; TEXT_MTMOONPOKECENTER_LINK_RECEPTIONIST
	pokemon_event 4, 1, CHANSEY, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_PINK, .ChanseyText, -1 ; TEXT_MTMOONPOKECENTER_CHANSEY

.YoungsterText:
	text "I've 6 POKé BALLs"
	line "set in my belt."
	para "At most, you can"
	line "carry 6 POKéMON."
	done

.GentlemanText:
	text "TEAM ROCKET"
	line "attacks CERULEAN"
	cont "citizens..."
	para "TEAM ROCKET is"
	line "always in the"
	cont "news!"
	done

.ChanseyText:
	text "CHANSEY: Chaaan"
	line "sey!"
	done

.MtMoonPokecenterBenchGuyText:
	text "If you have too"
	line "many POKéMON, you"
	cont "should store them"
	cont "via PC!"
	done

.BenchGuyScript:
	jumptext .MtMoonPokecenterBenchGuyText

.PCScript:
	jumpstd pcscript

.ClipboardText: ; empty in Yellow too
	text_start
	done

.SalesmanScript:
	faceplayer
	opentext
	checkevent EVENT_BOUGHT_MAGIKARP
	iftrue_jumpopenedtext .NoRefundsText
	special PlaceMoneyTopRight
	writetext .DealText
	yesorno
	iffalse_jumpopenedtext .NoText
	checkmoney YOUR_MONEY, 500
	ifequalfwd HAVE_LESS, .NoMoney
	givepoke MAGIKARP, 5
	iffalsefwd .BoxFull
	takemoney YOUR_MONEY, 500
	special PlaceMoneyTopRight
	setevent EVENT_BOUGHT_MAGIKARP
	endtext

.BoxFull:
	jumpthisopenedtext

	text_far _YellowBoxFullText
	text_end

.NoMoney:
	jumpthisopenedtext

	text "You'll need more"
	line "money than that!"
	done

.DealText:
	text "MAN: Hello, there!"
	line "Have I got a deal"
	cont "just for you!"

	para "I'll let you have"
	line "a swell MAGIKARP"
	cont "for just ¥500!"
	cont "What do you say?"
	done

.NoText:
	text "No? I'm only"
	line "doing this as a"
	cont "favor to you!"
	done

.NoRefundsText:
	text "MAN: Well, I don't"
	line "give refunds!"
	done
