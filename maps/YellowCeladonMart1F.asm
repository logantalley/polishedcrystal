YellowCeladonMart1F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/YellowCeladonMart1F.asm"

	def_coord_events

	def_bg_events
	bg_event 11,  4, BGEVENT_JUMPTEXT, .Text ; TEXT_CELADONMART1F_DIRECTORY_SIGN
	bg_event 14,  1, BGEVENT_JUMPTEXT, .Text ; TEXT_CELADONMART1F_CURRENT_FLOOR_SIGN

	def_object_events
	object_event 8, 3, SPRITE_LINK_RECEPTIONIST, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_CELADONMART1F_RECEPTIONIST

.Text:
	text "TODO"
	done
