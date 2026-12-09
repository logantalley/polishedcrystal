Route15Gate2F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/Route15Gate2F.asm"

	def_coord_events

	def_bg_events
	bg_event  6,  2, BGEVENT_JUMPTEXT, .Todo ; TEXT_ROUTE15GATE2F_BINOCULARS

	def_object_events
	object_event 4, 2, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_ROUTE15GATE2F_OAKS_AIDE

.Todo:
	text "TODO"
	done
