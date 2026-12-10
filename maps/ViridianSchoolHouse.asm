ViridianSchoolHouse_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/ViridianSchoolHouse.asm"

	def_coord_events

	def_bg_events
	bg_event  3,  4, BGEVENT_READ, .NotebookScript ; ViridianSchoolNotebook
	bg_event  3,  0, BGEVENT_READ, .BlackboardScript ; ViridianSchoolBlackboard

	def_object_events
	object_event 3, 5, SPRITE_LASS, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .BrunetteGirlText, -1 ; TEXT_VIRIDIANSCHOOLHOUSE_BRUNETTE_GIRL
	object_event 4, 1, SPRITE_ACE_TRAINER_F, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .CooltrainerFText, -1 ; TEXT_VIRIDIANSCHOOLHOUSE_COOLTRAINER_F
	object_event 4, 5, SPRITE_TWIN, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .LittleGirlText, -1 ; TEXT_VIRIDIANSCHOOLHOUSE_LITTLE_GIRL

.BrunetteGirlText:
	text "Whew! I'm trying"
	line "to memorize all"
	cont "my notes."
	done

.CooltrainerFText:
	text "Okay!"
	para "Be sure to read"
	line "the blackboard"
	cont "carefully!"
	done

.LittleGirlText:
	text "Sis says POKéMON"
	line "will become tame"
	cont "if you treat them"
	cont "nicely."
	done

.NotebookScript:
	opentext
	writetext .Page1Text
	promptbutton
	writetext .TurnPageText
	yesorno
	iffalse_endtext
	writetext .Page2Text
	promptbutton
	writetext .TurnPageText
	yesorno
	iffalse_endtext
	writetext .Page3Text
	promptbutton
	writetext .TurnPageText
	yesorno
	iffalse_endtext
	writetext .Page4Text
	promptbutton
	jumpthisopenedtext

	text "GIRL: Hey! Don't"
	line "look at my notes!"
	done

; Yellow's two-column board (SLP PSN PAR / BRN FRZ QUIT) as one list; B quits.
.BlackboardScript:
	opentext
	writetext .BlackboardText
	promptbutton
.Board:
	writetext .WhichHeadingText
	loadmenu .StatusMenu
	verticalmenu
	closewindow
	ifequalfwd 1, .Sleep
	ifequalfwd 2, .Poison
	ifequalfwd 3, .Prlz
	ifequalfwd 4, .Burn
	ifequalfwd 5, .Frozen
	endtext

.Sleep:
	writetext .SleepText
	waitbutton
	sjump .Board

.Poison:
	writetext .PoisonText
	waitbutton
	sjump .Board

.Prlz:
	writetext .PrlzText
	waitbutton
	sjump .Board

.Burn:
	writetext .BurnText
	waitbutton
	sjump .Board

.Frozen:
	writetext .FrozenText
	waitbutton
	sjump .Board

.StatusMenu:
	db MENU_BACKUP_TILES
	menu_coords 0, 0, 6, 11
	dw .StatusMenuData
	db 1 ; default option

.StatusMenuData:
	db STATICMENU_CURSOR ; flags
	db 5 ; items
	db "SLP@"
	db "PSN@"
	db "PAR@"
	db "BRN@"
	db "FRZ@"

.Page1Text:
	text "Looked at the"
	line "notebook!"

	para "First page..."

	para "POKé BALLs are"
	line "used to catch"
	cont "POKéMON."

	para "Up to 6 POKéMON"
	line "can be carried."

	para "People who raise"
	line "and make POKéMON"
	cont "fight are called"
	cont "POKéMON trainers."
	done

.Page2Text:
	text "Second page..."

	para "A healthy POKéMON"
	line "may be hard to"
	cont "catch, so weaken"
	cont "it first!"

	para "Poison, burns and"
	line "other damage are"
	cont "effective!"
	done

.Page3Text:
	text "Third page..."

	para "POKéMON trainers"
	line "seek others to"
	cont "engage in POKéMON"
	cont "fights."

	para "Battles are"
	line "constantly fought"
	cont "at POKéMON GYMs."
	done

.Page4Text:
	text "Fourth page..."

	para "The goal for"
	line "POKéMON trainers"
	cont "is to beat the"
	cont "top 8 POKéMON"
	cont "GYM LEADERs."

	para "Do so to earn the"
	line "right to face..."

	para "The ELITE FOUR of"
	line "POKéMON LEAGUE!"
	done

.TurnPageText:
	text "Turn the page?"
	done

.BlackboardText:
	text "The blackboard"
	line "describes POKéMON"
	cont "STATUS changes"
	cont "during battles."
	done

.WhichHeadingText:
	text "Which heading do"
	line "you want to read?"
	done

.SleepText:
	text "A POKéMON can't"
	line "attack if it's"
	cont "asleep!"

	para "POKéMON will stay"
	line "asleep even after"
	cont "battles."

	para "Use AWAKENING to"
	line "wake them up!"
	done

.PoisonText:
	text "When poisoned, a"
	line "POKéMON's health"
	cont "steadily drops."

	para "Poison lingers"
	line "after battles."

	para "Use an ANTIDOTE"
	line "to cure poison!"
	done

.PrlzText:
	text "Paralysis could"
	line "make POKéMON"
	cont "moves misfire!"

	para "Paralysis remains"
	line "after battles."

	para "Use PARLYZ HEAL"
	line "for treatment!"
	done

.BurnText:
	text "A burn reduces"
	line "power and speed."
	cont "It also causes"
	cont "ongoing damage."

	para "Burns remain"
	line "after battles."

	para "Use BURN HEAL to"
	line "cure a burn!"
	done

.FrozenText:
	text "If frozen, a"
	line "POKéMON becomes"
	cont "totally immobile!"

	para "It stays frozen"
	line "even after the"
	cont "battle ends."

	para "Use ICE HEAL to"
	line "thaw out POKéMON!"
	done
