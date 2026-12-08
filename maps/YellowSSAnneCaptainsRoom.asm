YellowSSAnneCaptainsRoom_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/YellowSSAnneCaptainsRoom.asm"

	def_coord_events

	def_bg_events
	bg_event  4,  1, BGEVENT_JUMPTEXT, .Text ; TEXT_SSANNECAPTAINSROOM_TRASH
	bg_event  1,  2, BGEVENT_JUMPTEXT, .Text ; TEXT_SSANNECAPTAINSROOM_SEASICK_BOOK

	def_object_events
	object_event 4, 2, SPRITE_CAPTAIN, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_SSANNECAPTAINSROOM_CAPTAIN

.Text:
	text "TODO"
	done
