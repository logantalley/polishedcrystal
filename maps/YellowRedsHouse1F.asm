YellowRedsHouse1F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/YellowRedsHouse1F.asm"

	def_coord_events

	def_bg_events
	bg_event  3,  1, BGEVENT_JUMPTEXT, .Text ; TEXT_REDSHOUSE1F_TV

	def_object_events
	object_event 5, 4, SPRITE_MOM, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_REDSHOUSE1F_MOM

.Text:
	text "TODO"
	done
