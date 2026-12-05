ViridianSchoolHouse_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  2,  7, VIRIDIAN_CITY, 3
	warp_event  3,  7, VIRIDIAN_CITY, 3

	def_coord_events

	def_bg_events
	bg_event  3,  4, BGEVENT_READ, ViridianSchoolHouseNotebookScript
	bg_event  3,  0, BGEVENT_READ, ViridianSchoolHouseBlackboardScript

	def_object_events
	object_event  3,  5, SPRITE_PICNICKER, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, ViridianSchoolHouseBrunetteGirlText, -1
	object_event  4,  1, SPRITE_LASS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, ViridianSchoolHouseCooltrainerFText, -1
	object_event  4,  5, SPRITE_TWIN, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, ViridianSchoolHouseLittleGirlText, -1

	object_const_def
	const VIRIDIANSCHOOLHOUSE_BRUNETTE_GIRL
	const VIRIDIANSCHOOLHOUSE_COOLTRAINER_F
	const VIRIDIANSCHOOLHOUSE_LITTLE_GIRL

ViridianSchoolHouseNotebookScript:
	opentext
	writetext ViridianSchoolNotebookText1
	writetext ViridianSchoolTurnPageText
	yesorno
	iffalsefwd .done
	writetext ViridianSchoolNotebookText2
	writetext ViridianSchoolTurnPageText
	yesorno
	iffalsefwd .done
	writetext ViridianSchoolNotebookText3
	writetext ViridianSchoolTurnPageText
	yesorno
	iffalsefwd .done
	writetext ViridianSchoolNotebookText4
	turnobject VIRIDIANSCHOOLHOUSE_BRUNETTE_GIRL, DOWN
	writetext ViridianSchoolNotebookText5
	waitbutton
.done
	endtext

ViridianSchoolHouseBlackboardScript:
	opentext
	writetext ViridianSchoolBlackboardText1
.Loop:
	writetext ViridianSchoolBlackboardText2
	loadmenu .MenuHeader
	_2dmenu
	closewindow
	ifequalfwd $1, .Sleep
	ifequalfwd $2, .Poison
	ifequalfwd $3, .Paralysis
	ifequalfwd $4, .Burn
	ifequalfwd $5, .Freeze
	endtext

.Sleep:
	writetext ViridianBlackboardSleepText
	sjump .Loop

.Poison:
	writetext ViridianBlackboardPoisonText
	sjump .Loop

.Paralysis:
	writetext ViridianBlackboardPrlzText
	sjump .Loop

.Burn:
	writetext ViridianBlackboardBurnText
	sjump .Loop

.Freeze:
	writetext ViridianBlackboardFrozenText
	sjump .Loop

.MenuHeader:
	db MENU_BACKUP_TILES
	menu_coords 0, 0, 11, 8
	dw .Data
	db 1 ; default option

.Data:
	db $80 ; flags
	dn 3, 2 ; rows, columns
	db 5 ; spacing
	dba .Text
	dbw BANK(ViridianSchoolHouseBlackboardScript), 0

.Text:
	db "Slp@"
	db "Psn@"
	db "Par@"
	db "Brn@"
	db "Frz@"
	db "Quit@"

ViridianSchoolTurnPageText:
	text "Turn the page?"
	done

ViridianSchoolNotebookText1:
	text "Looked at the"
	line "notebook!"

	para "First page…"

	para "# Balls are"
	line "used to catch"
	cont "#mon."

	para "Up to 6 #mon"
	line "can be carried."

	para "People who raise"
	line "and make #mon"
	cont "fight are called"
	cont "#mon trainers."
	prompt

ViridianSchoolNotebookText2:
	text "Second page…"

	para "A healthy #mon"
	line "may be hard to"
	cont "catch, so weaken"
	cont "it first!"

	para "Poison, burns and"
	line "other damage are"
	cont "effective!"
	prompt

ViridianSchoolNotebookText3:
	text "Third page…"

	para "#mon trainers"
	line "seek others to"
	cont "engage in #mon"
	cont "fights."

	para "Battles are"
	line "constantly fought"
	cont "at #mon Gyms."
	prompt

ViridianSchoolNotebookText4:
	text "Fourth page…"

	para "The goal for"
	line "#mon trainers"
	cont "is to beat the "
	cont "top 8 #mon"
	cont "Gym Leaders."

	para "Do so to earn the"
	line "right to face…"

	para "The Elite Four of"
	line "#mon League!"
	prompt

ViridianSchoolNotebookText5:
	text "Girl: Hey! Don't"
	line "look at my notes!"
	done

ViridianSchoolBlackboardText1:
	text "The blackboard"
	line "describes #mon"
	cont "status changes"
	cont "during battles."
	prompt

ViridianSchoolBlackboardText2:
	text "Which heading do"
	line "you want to read?"
	done

ViridianBlackboardSleepText:
	text "A #mon can't"
	line "attack if it's"
	cont "asleep!"

	para "#mon will stay"
	line "asleep even after"
	cont "battles."

	para "Use Awakening to"
	line "wake them up!"
	prompt

ViridianBlackboardPoisonText:
	text "When poisoned, a"
	line "#mon's health"
	cont "steadily drops."

	para "Poison lingers"
	line "after battles."

	para "Use an Antidote"
	line "to cure poison!"
	prompt

ViridianBlackboardPrlzText:
	text "Paralysis could"
	line "make #mon"
	cont "moves misfire!"

	para "Paralysis remains"
	line "after battles."

	para "Use Parlyz Heal"
	line "for treatment!"
	prompt

ViridianBlackboardBurnText:
	text "A burn reduces"
	line "power and speed."
	cont "It also causes"
	cont "ongoing damage."

	para "Burns remain"
	line "after battles."

	para "Use Burn Heal to"
	line "cure a burn!"
	prompt

ViridianBlackboardFrozenText:
	text "If frozen, a"
	line "#mon becomes"
	cont "totally immobile!"

	para "It stays frozen"
	line "even after the"
	cont "battle ends."

	para "Use Ice Heal to"
	line "thaw out #mon!"
	prompt

ViridianSchoolHouseBrunetteGirlText:
	text "Whew! I'm trying"
	line "to memorize all"
	cont "my notes."
	done

ViridianSchoolHouseCooltrainerFText:
	text "Okay!"

	para "Be sure to read"
	line "the blackboard"
	cont "carefully!"
	done

ViridianSchoolHouseLittleGirlText:
	text "Sis says #mon"
	line "will become tame"
	cont "if you treat them"
	cont "nicely."
	done
