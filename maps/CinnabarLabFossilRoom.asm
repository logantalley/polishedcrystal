CinnabarLabFossilRoom_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  2,  7, CINNABAR_LAB, 5
	warp_event  3,  7, CINNABAR_LAB, 5

	def_coord_events

	def_bg_events
	bg_event  0,  4, BGEVENT_JUMPSTD, pcscript
	bg_event  2,  4, BGEVENT_JUMPSTD, pcscript

	def_object_events
	object_event  5,  2, SPRITE_SCIENTIST, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 1, -1, 0, OBJECTTYPE_SCRIPT, 0, CinnabarLabFossilRoomScientist1Script, -1
	object_event  7,  6, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, CinnabarLabFossilRoomScientist2Script, -1

	object_const_def
	const CINNABARLABFOSSILROOM_SCIENTIST1
	const CINNABARLABFOSSILROOM_SCIENTIST2

; Yellow: hand a fossil over, go for a walk (leaving Cinnabar's lab clears
; EVENT_LAB_STILL_REVIVING_FOSSIL, see CinnabarIsland.asm), get it back at L30.
; Which fossil is kept in EVENT_LAB_REVIVING_HELIX/DOME_FOSSIL (neither: amber).
CinnabarLabFossilRoomScientist1Script:
	faceplayer
	opentext
	checkevent EVENT_GAVE_FOSSIL_TO_LAB
	iftruefwd .Reviving
	writetext CinnabarLabFossilRoomScientist1Text
	checkitem HELIX_FOSSIL
	iftruefwd .HaveFossil
	checkitem DOME_FOSSIL
	iftruefwd .HaveFossil
	checkitem OLD_AMBER
	iftruefwd .HaveFossil
	jumpopenedtext CinnabarLabFossilRoomScientist1NoFossilsText

.HaveFossil:
	loadmenu .MenuHeader
	verticalmenu
	closewindow
	ifequalfwd 1, .Helix
	ifequalfwd 2, .Dome
	ifequalfwd 3, .Amber
.Cancel:
	jumpopenedtext CinnabarLabFossilRoomScientist1ComeAgainText

.Helix:
	checkitem HELIX_FOSSIL
	iffalse .Cancel
	getitemname HELIX_FOSSIL, STRING_BUFFER_4
	getmonname OMANYTE, STRING_BUFFER_3
	scall .Ask
	iffalse .Cancel
	takeitem HELIX_FOSSIL
	setevent EVENT_LAB_REVIVING_HELIX_FOSSIL
	sjumpfwd .Took

.Dome:
	checkitem DOME_FOSSIL
	iffalse .Cancel
	getitemname DOME_FOSSIL, STRING_BUFFER_4
	getmonname KABUTO, STRING_BUFFER_3
	scall .Ask
	iffalse .Cancel
	takeitem DOME_FOSSIL
	setevent EVENT_LAB_REVIVING_DOME_FOSSIL
	sjumpfwd .Took

.Amber:
	checkitem OLD_AMBER
	iffalse .Cancel
	getitemname OLD_AMBER, STRING_BUFFER_4
	getmonname AERODACTYL, STRING_BUFFER_3
	scall .Ask
	iffalse .Cancel
	takeitem OLD_AMBER
.Took:
	writetext CinnabarLabFossilRoomScientist1TakesFossilText
	setevent EVENT_GAVE_FOSSIL_TO_LAB
	setevent EVENT_LAB_STILL_REVIVING_FOSSIL
	jumpopenedtext CinnabarLabFossilRoomScientist1GoForAWalkText

.Ask:
	writetext CinnabarLabFossilRoomScientist1SeesFossilText
	yesorno
	end

.Reviving:
	checkevent EVENT_LAB_STILL_REVIVING_FOSSIL
	iffalsefwd .Done
	jumpopenedtext CinnabarLabFossilRoomScientist1GoForAWalkText

.Done:
	checkevent EVENT_LAB_REVIVING_HELIX_FOSSIL
	iftruefwd .GiveOmanyte
	checkevent EVENT_LAB_REVIVING_DOME_FOSSIL
	iftruefwd .GiveKabuto
	getmonname AERODACTYL, STRING_BUFFER_3
	writetext CinnabarLabFossilRoomScientist1FossilIsBackToLifeText
	setevent EVENT_LAB_HANDING_OVER_FOSSIL_MON
	givepoke AERODACTYL, 30
	sjumpfwd .Given

.GiveOmanyte:
	getmonname OMANYTE, STRING_BUFFER_3
	writetext CinnabarLabFossilRoomScientist1FossilIsBackToLifeText
	setevent EVENT_LAB_HANDING_OVER_FOSSIL_MON
	givepoke OMANYTE, 30
	sjumpfwd .Given

.GiveKabuto:
	getmonname KABUTO, STRING_BUFFER_3
	writetext CinnabarLabFossilRoomScientist1FossilIsBackToLifeText
	setevent EVENT_LAB_HANDING_OVER_FOSSIL_MON
	givepoke KABUTO, 30
.Given:
	iffalsefwd .NoRoom
	clearevent EVENT_GAVE_FOSSIL_TO_LAB
	clearevent EVENT_LAB_STILL_REVIVING_FOSSIL
	clearevent EVENT_LAB_HANDING_OVER_FOSSIL_MON
	clearevent EVENT_LAB_REVIVING_HELIX_FOSSIL
	clearevent EVENT_LAB_REVIVING_DOME_FOSSIL
.NoRoom:
	endtext

.MenuHeader:
	db MENU_BACKUP_TILES
	menu_coords 0, 2, 15, 11
	dw .MenuData
	db 1 ; default option

.MenuData:
	db $80 ; flags
	db 4 ; items
	db "Helix Fossil@"
	db "Dome Fossil@"
	db "Old Amber@"
	db "Cancel@"

CinnabarLabFossilRoomScientist1Text:
	text "Hiya!"

	para "I am important"
	line "doctor!"

	para "I study here rare"
	line "#mon fossils!"

	para "You! Have you a"
	line "fossil for me?"
	done

CinnabarLabFossilRoomScientist2Script:
	faceplayer
	opentext
	trade NPC_TRADE_STICKY
	waitendtext

CinnabarLabFossilRoomScientist1NoFossilsText:
	text "No! Is too bad!"
	done

CinnabarLabFossilRoomScientist1GoForAWalkText:
	text "I take a little"
	line "time!"

	para "You go for walk a"
	line "little while!"
	done

CinnabarLabFossilRoomScientist1FossilIsBackToLifeText:
	text "Where were you?"

	para "Your fossil is"
	line "back to life!"

	para "It was @"
	text_ram wStringBuffer3
	text ""
	line "like I think!"
	prompt

CinnabarLabFossilRoomScientist1SeesFossilText:
	text "Oh! That is"
	line "@"
	text_ram wStringBuffer4
	text "!"

	para "It is fossil of"
	line "@"
	text_ram wStringBuffer3
	text ", a"
	cont "#mon that is"
	cont "already extinct!"

	para "My Resurrection"
	line "Machine will make"
	cont "that #mon live"
	cont "again!"
	done

CinnabarLabFossilRoomScientist1TakesFossilText:
	text "So! You hurry and"
	line "give me that!"

	para "<PLAYER> handed"
	line "over @"
	text_ram wStringBuffer4
	text "!"
	prompt

CinnabarLabFossilRoomScientist1ComeAgainText:
	text "Aiyah! You come"
	line "again!"
	done
