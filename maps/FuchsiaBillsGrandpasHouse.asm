FuchsiaBillsGrandpasHouse_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/FuchsiaBillsGrandpasHouse.asm"

	def_coord_events

	def_bg_events

	def_object_events
	object_event 2, 3, SPRITE_POKEFAN_F, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .MiddleAgedWomanText, -1 ; TEXT_FUCHSIABILLSGRANDPASHOUSE_MIDDLE_AGED_WOMAN
	object_event 7, 2, SPRITE_GRAMPS, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .BillsGrandpaText, -1 ; TEXT_FUCHSIABILLSGRANDPASHOUSE_BILLS_GRANDPA
	object_event 5, 5, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .YoungsterText, -1 ; TEXT_FUCHSIABILLSGRANDPASHOUSE_YOUNGSTER

.MiddleAgedWomanText:
	text "SAFARI ZONE's"
	line "WARDEN is old,"
	cont "but still active!"
	para "All his teeth are"
	line "false, though."
	done

.BillsGrandpaText:
	text "Hmm? You've met"
	line "BILL?"
	para "He's my grandson!"
	para "He always liked"
	line "collecting things"
	cont "even as a child!"
	done

.YoungsterText:
	text "BILL files his"
	line "own POKéMON data"
	cont "on his PC!"
	para "Did he show you?"
	done
