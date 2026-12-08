YellowCeladonMansionRoof_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/YellowCeladonMansionRoof.asm"

	def_coord_events

	def_bg_events
	bg_event  3,  7, BGEVENT_JUMPTEXT, .Text ; TEXT_CELADONMANSIONROOF_HOUSE_SIGN

	def_object_events

.Text:
	text "TODO"
	done
