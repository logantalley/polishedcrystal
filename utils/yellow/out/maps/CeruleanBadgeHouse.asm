; yellow-import: generated sha1 ce9eb5fc0cf2dc1409a96713acd997bdfe570be6 (edit freely; any edit keeps --apply from overwriting it)
; TODO(yellow): scripted — 1 item(s); see utils/yellow/README.md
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
	object_event  5,  3, SPRITE_POKEFAN_M, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, CeruleanBadgeHouseMiddleAgedManText, -1

	object_const_def
	const CERULEANBADGEHOUSE_MIDDLE_AGED_MAN

CeruleanBadgeHouseMiddleAgedManText:
	text "#mon BADGEs"
	line "are owned only by"
	cont "skilled trainers."

	para "I see you have"
	line "at least one."

	para "Those BADGEs have"
	line "amazing secrets!"
	prompt

CeruleanBadgeHouseMiddleAgedManWhichBadgeText:
	text "Now then..."

	para "Which of the 8"
	line "BADGEs should I"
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
