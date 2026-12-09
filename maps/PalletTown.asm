PalletTown_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/PalletTown.asm"

	def_coord_events

	def_bg_events
	bg_event 13, 13, BGEVENT_JUMPTEXT, .OakslabSignText ; TEXT_PALLETTOWN_OAKSLAB_SIGN
	bg_event  7,  9, BGEVENT_JUMPTEXT, .Todo ; TEXT_PALLETTOWN_SIGN
	bg_event  3,  5, BGEVENT_JUMPTEXT, .PlayershouseSignText ; TEXT_PALLETTOWN_PLAYERSHOUSE_SIGN
	bg_event 11,  5, BGEVENT_JUMPTEXT, .RivalshouseSignText ; TEXT_PALLETTOWN_RIVALSHOUSE_SIGN

	def_object_events
	object_event 10, 4, SPRITE_OAK, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_PALLETTOWN_OAK
	object_event 3, 8, SPRITE_LASS, SPRITEMOVEDATA_WANDER, 2, 2, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .GirlText, -1 ; TEXT_PALLETTOWN_GIRL
	object_event 11, 14, SPRITE_FISHER, SPRITEMOVEDATA_WANDER, 2, 2, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .FisherText, -1 ; TEXT_PALLETTOWN_FISHER

.Todo:
	text "TODO"
	done

.GirlText:
	text "I'm raising"
	line "POKéMON too!"
	para "When they get"
	line "strong, they can"
	cont "protect me!"
	done

.FisherText:
	text "Technology is"
	line "incredible!"
	para "You can now store"
	line "and recall items"
	cont "and POKéMON as"
	cont "data via PC!"
	done

.OakslabSignText:
	text "OAK POKéMON"
	line "RESEARCH LAB"
	done

.PlayershouseSignText:
	text "<PLAYER>'s house "
	done

.RivalshouseSignText:
	text "<RIVAL>'s house "
	done
