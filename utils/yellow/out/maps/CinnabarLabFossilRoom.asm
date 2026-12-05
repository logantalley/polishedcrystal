; yellow-import: generated sha1 c8aa593574b8035d7200c03de058773dbc9be8f2 (edit freely; any edit keeps --apply from overwriting it)
; TODO(yellow): scripted — 2 item(s); see utils/yellow/README.md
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
	object_event  5,  2, SPRITE_SCIENTIST, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 1, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, CinnabarLabFossilRoomScientist1Text, -1
	object_event  7,  6, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, CinnabarLabFossilRoomScientist2TodoText, -1

	object_const_def
	const CINNABARLABFOSSILROOM_SCIENTIST1
	const CINNABARLABFOSSILROOM_SCIENTIST2

CinnabarLabFossilRoomScientist1Text:
	text "Hiya!"

	para "I am important"
	line "doctor!"

	para "I study here rare"
	line "#mon fossils!"

	para "You! Have you a"
	line "fossil for me?"
	prompt

CinnabarLabFossilRoomScientist2TodoText:
	; TODO(yellow): placeholder; predef DoInGameTradeDialogue
	text "…"
	done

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
	; TODO(yellow): text_ram wStringBuffer -> wStringBuffer1 (verify)
	text "Where were you?"

	para "Your fossil is"
	line "back to life!"

	para "It was @"
	text_ram wStringBuffer1
	line "like I think!"
	prompt
