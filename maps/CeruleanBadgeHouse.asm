CeruleanBadgeHouse_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  2,  0, CERULEAN_CITY, 10
	warp_event  2,  7, CERULEAN_CITY, 9
	warp_event  3,  7, CERULEAN_CITY, 9

	def_coord_events

	def_bg_events

	def_object_events
	object_event  5,  3, SPRITE_POKEFAN_M, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, CeruleanBadgeHouseMiddleAgedManScript, -1

	object_const_def
	const CERULEANBADGEHOUSE_MIDDLE_AGED_MAN

CeruleanBadgeHouseMiddleAgedManScript:
	faceplayer
	opentext
	writetext CeruleanBadgeHouseMiddleAgedManText
.Loop:
	writetext CeruleanBadgeHouseMiddleAgedManWhichBadgeText
.Page1:
	loadmenu .Page1MenuHeader
	verticalmenu
	closewindow
	ifequalfwd 1, .Boulder
	ifequalfwd 2, .Cascade
	ifequalfwd 3, .Thunder
	ifequalfwd 4, .Rainbow
	ifequalfwd 5, .Page2
	sjumpfwd .Done

.Page2:
	loadmenu .Page2MenuHeader
	verticalmenu
	closewindow
	ifequalfwd 1, .Soul
	ifequalfwd 2, .Marsh
	ifequalfwd 3, .Volcano
	ifequalfwd 4, .Earth
	ifequal 5, .Page1
.Done:
	jumpopenedtext CeruleanBadgeHouseMiddleAgedManVisitAnyTimeText

.Boulder:
	writetext CeruleanBadgeHouseBoulderBadgeText
	sjump .Loop

.Cascade:
	writetext CeruleanBadgeHouseCascadeBadgeText
	sjump .Loop

.Thunder:
	writetext CeruleanBadgeHouseThunderBadgeText
	sjump .Loop

.Rainbow:
	writetext CeruleanBadgeHouseRainbowBadgeText
	sjump .Loop

.Soul:
	writetext CeruleanBadgeHouseSoulBadgeText
	sjump .Loop

.Marsh:
	writetext CeruleanBadgeHouseMarshBadgeText
	sjump .Loop

.Volcano:
	writetext CeruleanBadgeHouseVolcanoBadgeText
	sjump .Loop

.Earth:
	writetext CeruleanBadgeHouseEarthBadgeText
	sjump .Loop

.Page1MenuHeader:
	db MENU_BACKUP_TILES
	menu_coords 0, 0, 13, 13
	dw .Page1MenuData
	db 1 ; default option

.Page1MenuData:
	db STATICMENU_CURSOR
	db 6 ; items
	db "Boulderbadge@"
	db "Cascadebadge@"
	db "Thunderbadge@"
	db "Rainbowbadge@"
	db "More…@"
	db "Cancel@"

.Page2MenuHeader:
	db MENU_BACKUP_TILES
	menu_coords 0, 0, 13, 13
	dw .Page2MenuData
	db 1 ; default option

.Page2MenuData:
	db STATICMENU_CURSOR
	db 6 ; items
	db "Soulbadge@"
	db "Marshbadge@"
	db "Volcanobadge@"
	db "Earthbadge@"
	db "Back@"
	db "Cancel@"

CeruleanBadgeHouseMiddleAgedManText:
	text "#mon Badges"
	line "are owned only by"
	cont "skilled trainers."

	para "I see you have"
	line "at least one."

	para "Those Badges have"
	line "amazing secrets!"
	prompt

CeruleanBadgeHouseMiddleAgedManWhichBadgeText:
	text "Now then..."

	para "Which of the 8"
	line "Badges should I"
	cont "describe?"
	done

CeruleanBadgeHouseMiddleAgedManVisitAnyTimeText:
	text "Come visit me any-"
	line "time you wish."
	done

CeruleanBadgeHouseBoulderBadgeText:
	text "The Attack of all"
	line "#mon increases"
	cont "a little bit."

	para "It also lets you"
	line "use Flash any-"
	cont "time you desire."
	prompt

CeruleanBadgeHouseCascadeBadgeText:
	text "#mon up to L30"
	line "will obey you."

	para "Any higher, they"
	line "become unruly!"

	para "It also lets you"
	line "use Cut outside"
	cont "of battle."
	prompt

CeruleanBadgeHouseThunderBadgeText:
	text "The Speed of all"
	line "#mon increases"
	cont "a little bit."

	para "It also lets you"
	line "use Fly outside"
	cont "of battle."
	prompt

CeruleanBadgeHouseRainbowBadgeText:
	text "#mon up to L50"
	line "will obey you."

	para "Any higher, they"
	line "become unruly!"

	para "It also lets you"
	line "use Strength out-"
	cont "side of battle."
	prompt

CeruleanBadgeHouseSoulBadgeText:
	text "The Defense of all"
	line "#mon increases"
	cont "a little bit."

	para "It also lets you"
	line "use Surf outside"
	cont "of battle."
	prompt

CeruleanBadgeHouseMarshBadgeText:
	text "#mon up to L70"
	line "will obey you."

	para "Any higher, they"
	line "become unruly!"
	prompt

CeruleanBadgeHouseVolcanoBadgeText:
	text "Your #mon's"
	line "Special abilities"
	cont "increase a bit."
	prompt

CeruleanBadgeHouseEarthBadgeText:
	text "All #mon will"
	line "obey you!"
	prompt
