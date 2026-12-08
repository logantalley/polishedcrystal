YellowCeruleanCave2F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/YellowCeruleanCave2F.asm"

	def_coord_events

	def_bg_events

	def_object_events
	object_event 0, 11, SPRITE_BALL_CUT_TREE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_CERULEANCAVE2F_RARE_CANDY, RARE_CANDY
	object_event 16, 7, SPRITE_BALL_CUT_TREE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_CERULEANCAVE2F_ULTRA_BALL, ULTRA_BALL
	object_event 19, 11, SPRITE_BALL_CUT_TREE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_CERULEANCAVE2F_MAX_REVIVE, MAX_REVIVE
	object_event 27, 9, SPRITE_BALL_CUT_TREE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_CERULEANCAVE2F_FULL_RESTORE, FULL_RESTORE

.Text:
	text "TODO"
	done
