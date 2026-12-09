Route12Gate2F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/Route12Gate2F.asm"

	def_coord_events

	def_bg_events
	bg_event  1,  2, BGEVENT_JUMPTEXT, .Todo ; TEXT_ROUTE12GATE2F_LEFT_BINOCULARS
	bg_event  6,  2, BGEVENT_JUMPTEXT, .Todo ; TEXT_ROUTE12GATE2F_RIGHT_BINOCULARS

	def_object_events
	object_event 3, 4, SPRITE_LASS, SPRITEMOVEDATA_WALK_UP_DOWN, 2, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_ROUTE12GATE2F_BRUNETTE_GIRL

.Todo:
	text "TODO"
	done
