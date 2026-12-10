CeruleanBadgeHouse_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/CeruleanBadgeHouse.asm"

	def_coord_events

	def_bg_events

	def_object_events
	object_event 5, 3, SPRITE_POKEFAN_M, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, .ManScript, -1 ; TEXT_CERULEANBADGEHOUSE_MIDDLE_AGED_MAN

.ManScript:
	faceplayer
	opentext
	writetext .IntroText
	waitbutton
.Loop:
	writetext .WhichBadgeText
	loadmenu .Page1
	verticalmenu
	closewindow
	ifequalfwd 1, .Boulder
	ifequalfwd 2, .Cascade
	ifequalfwd 3, .Thunder
	ifequalfwd 4, .Rainbow
	ifequalfwd 5, .Page2
.Done:
	jumpthisopenedtext

	text "Come visit me any-"
	line "time you wish."
	done

.Page2:
	loadmenu .Page2Menu
	verticalmenu
	closewindow
	ifequalfwd 1, .Soul
	ifequalfwd 2, .Marsh
	ifequalfwd 3, .Volcano
	ifequalfwd 4, .Earth
	sjump .Done

.Boulder:
	writetext .BoulderText
	waitbutton
	sjump .Loop

.Cascade:
	writetext .CascadeText
	waitbutton
	sjump .Loop

.Thunder:
	writetext .ThunderText
	waitbutton
	sjump .Loop

.Rainbow:
	writetext .RainbowText
	waitbutton
	sjump .Loop

.Soul:
	writetext .SoulText
	waitbutton
	sjump .Loop

.Marsh:
	writetext .MarshText
	waitbutton
	sjump .Loop

.Volcano:
	writetext .VolcanoText
	waitbutton
	sjump .Loop

.Earth:
	writetext .EarthText
	waitbutton
	sjump .Loop

.Page1:
	db MENU_BACKUP_TILES
	menu_coords 0, 0, 14, 11
	dw .Page1Data
	db 1 ; default option

.Page1Data:
	db STATICMENU_CURSOR ; flags
	db 5 ; items
	db "BOULDERBADGE@"
	db "CASCADEBADGE@"
	db "THUNDERBADGE@"
	db "RAINBOWBADGE@"
	db "MORE@"

.Page2Menu:
	db MENU_BACKUP_TILES
	menu_coords 0, 0, 14, 11
	dw .Page2MenuData
	db 1 ; default option

.Page2MenuData:
	db STATICMENU_CURSOR ; flags
	db 5 ; items
	db "SOULBADGE@"
	db "MARSHBADGE@"
	db "VOLCANOBADGE@"
	db "EARTHBADGE@"
	db "CANCEL@"

.IntroText:
	text "POKéMON BADGEs"
	line "are owned only by"
	cont "skilled trainers."

	para "I see you have"
	line "at least one."

	para "Those BADGEs have"
	line "amazing secrets!"
	done

.WhichBadgeText:
	text "Now then..."

	para "Which of the 8"
	line "BADGEs should I"
	cont "describe?"
	done

.BoulderText:
	text "The ATTACK of all"
	line "POKéMON increases"
	cont "a little bit."

	para "It also lets you"
	line "use FLASH any-"
	cont "time you desire."
	done

.CascadeText:
	text "POKéMON up to L30"
	line "will obey you."

	para "Any higher, they"
	line "become unruly!"

	para "It also lets you"
	line "use CUT outside"
	cont "of battle."
	done

.ThunderText:
	text "The SPEED of all"
	line "POKéMON increases"
	cont "a little bit."

	para "It also lets you"
	line "use FLY outside"
	cont "of battle."
	done

.RainbowText:
	text "POKéMON up to L50"
	line "will obey you."

	para "Any higher, they"
	line "become unruly!"

	para "It also lets you"
	line "use STRENGTH out-"
	cont "side of battle."
	done

.SoulText:
	text "The DEFENSE of all"
	line "POKéMON increases"
	cont "a little bit."

	para "It also lets you"
	line "use SURF outside"
	cont "of battle."
	done

.MarshText:
	text "POKéMON up to L70"
	line "will obey you."

	para "Any higher, they"
	line "become unruly!"
	done

.VolcanoText:
	text "Your POKéMON's"
	line "SPECIAL abilities"
	cont "increase a bit."
	done

.EarthText:
	text "All POKéMON will"
	line "obey you!"
	done
