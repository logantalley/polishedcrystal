CeladonMansionRoof_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/CeladonMansionRoof.asm"

	def_coord_events

	def_bg_events
	bg_event  3,  7, BGEVENT_JUMPTEXT, .HouseSignText ; TEXT_CELADONMANSIONROOF_HOUSE_SIGN

	def_object_events

.HouseSignText:
	text "I KNOW EVERYTHING!"
	done
