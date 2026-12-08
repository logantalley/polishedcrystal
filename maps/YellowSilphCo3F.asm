YellowSilphCo3F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/YellowSilphCo3F.asm"

	def_coord_events

	def_bg_events

	def_object_events
	object_event 24, 8, SPRITE_SILPH_EMPLOYEE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_SILPHCO3F_SILPH_WORKER_M
	object_event 20, 7, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_SILPHCO3F_ROCKET, OPP_ROCKET, 25
	object_event 7, 9, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_SILPHCO3F_SCIENTIST, OPP_SCIENTIST, 4
	object_event 8, 5, SPRITE_BALL_CUT_TREE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_SILPHCO3F_HYPER_POTION, HYPER_POTION

.Text:
	text "TODO"
	done
