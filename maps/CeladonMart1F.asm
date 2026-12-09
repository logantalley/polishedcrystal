CeladonMart1F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/CeladonMart1F.asm"

	def_coord_events

	def_bg_events
	bg_event 11,  4, BGEVENT_JUMPTEXT, .DirectorySignText ; TEXT_CELADONMART1F_DIRECTORY_SIGN
	bg_event 14,  1, BGEVENT_JUMPTEXT, .CurrentFloorSignText ; TEXT_CELADONMART1F_CURRENT_FLOOR_SIGN

	def_object_events
	object_event 8, 3, SPRITE_LINK_RECEPTIONIST, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .ReceptionistText, -1 ; TEXT_CELADONMART1F_RECEPTIONIST

.ReceptionistText:
	text "Hello! Welcome to"
	line "CELADON DEPT."
	cont "STORE."
	para "The board on the"
	line "right describes"
	cont "the store layout."
	done

.DirectorySignText:
	text "1F: SERVICE"
	line "    COUNTER"
	para "2F: TRAINER'S"
	line "    MARKET"
	para "3F: TV GAME SHOP"
	para "4F: WISEMAN GIFTS"
	para "5F: DRUG STORE"
	para "ROOFTOP SQUARE:"
	line "VENDING MACHINES"
	done

.CurrentFloorSignText:
	text "1F: SERVICE"
	line "    COUNTER"
	done
