CeladonMansionRoofHouse_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/CeladonMansionRoofHouse.asm"

	def_coord_events

	def_bg_events
	bg_event  3,  0, BGEVENT_READ, .LinkCableHelpScript ; LinkCableHelp
	bg_event  4,  0, BGEVENT_READ, .LinkCableHelpScript ; LinkCableHelp
	bg_event  3,  4, BGEVENT_JUMPTEXT, .TMNotebookText ; TMNotebook

	def_object_events
	object_event 2, 2, SPRITE_HIKER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .TextCeladonmansionRoofHouseHikerText, -1 ; TEXT_CELADONMANSION_ROOF_HOUSE_HIKER
	object_event 4, 3, SPRITE_BALL_CUT_TREE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, PAL_NPC_ENV_RED, OBJECTTYPE_SCRIPT, 0, .TextCeladonmansionRoofHouseEeveePokeballScript, EVENT_HIDE_CELADON_MANSION_EEVEE_GIFT ; TEXT_CELADONMANSION_ROOF_HOUSE_EEVEE_POKEBALL

.TextCeladonmansionRoofHouseHikerText:
	text "I know everything"
	line "about the world"
	cont "of POKéMON in"
	cont "your GAME BOY!"
	para "Get together with"
	line "your friends and"
	cont "trade POKéMON!"
	done

.TextCeladonmansionRoofHouseEeveePokeballScript:
	gift_mon EEVEE, 25, 0

.TMNotebookText:
	text "It's a pamphlet"
	line "on TMs."
	para "..."
	para "There are 50 TMs"
	line "in all."
	para "There are also 5"
	line "HMs that can be"
	cont "used repeatedly."
	para "SILPH CO."
	done

; Yellow's link tips; linking itself isn't ported.
.LinkCableHelpScript:
	opentext
	writetext .TipsText
	promptbutton
.Tips:
	writetext .WhichHeadingText
	loadmenu .TipsMenu
	verticalmenu
	closewindow
	ifequalfwd 1, .HowToLink
	ifequalfwd 2, .Colosseum
	ifequalfwd 3, .TradeCenter
	endtext

.HowToLink:
	writetext .HowToLinkText
	sjumpfwd .Read
.Colosseum:
	writetext .ColosseumText
	sjumpfwd .Read
.TradeCenter:
	writetext .TradeCenterText
.Read:
	waitbutton
	sjump .Tips

.TipsMenu:
	db MENU_BACKUP_TILES
	menu_coords 0, 0, 14, 9
	dw .TipsMenuData
	db 1 ; default option

.TipsMenuData:
	db STATICMENU_CURSOR ; flags
	db 4 ; items
	db "HOW TO LINK@"
	db "COLOSSEUM@"
	db "TRADE CENTER@"
	db "STOP READING@"

.TipsText:
	text "TRAINER TIPS"

	para "Using a Game Link"
	line "Cable"
	done

.WhichHeadingText:
	text "Which heading do"
	line "you want to read?"
	done

.HowToLinkText:
	text "When you have"
	line "linked your GAME"
	cont "BOY with another"
	cont "GAME BOY, talk to"
	cont "the attendant on"
	cont "the right in any"
	cont "POKéMON CENTER."
	done

.ColosseumText:
	text "COLOSSEUM lets"
	line "you play against"
	cont "a friend."
	done

.TradeCenterText:
	text "TRADE CENTER is"
	line "used for trading"
	cont "POKéMON."
	done
