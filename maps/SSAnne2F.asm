SSAnne2F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/SSAnne2F.asm"

	def_coord_events

	def_bg_events

	def_object_events
	object_event 3, 7, SPRITE_WAITRESS, SPRITEMOVEDATA_WALK_UP_DOWN, 2, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .WaiterText, -1 ; TEXT_SSANNE2F_WAITER
	object_event 36, 4, SPRITE_BLUE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_SSANNE2F_RIVAL, OPP_RIVAL1, 1

.WaiterText:
	text "This ship, she is"
	line "a luxury liner"
	cont "for trainers!"
	para "At every port, we"
	line "hold parties with"
	cont "invited trainers!"
	done

.Todo:
	text "TODO"
	done
