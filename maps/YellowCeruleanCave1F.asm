YellowCeruleanCave1F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/YellowCeruleanCave1F.asm"

	def_coord_events

	def_bg_events

	def_object_events
	object_event 29, 16, SPRITE_BALL_CUT_TREE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_CERULEANCAVE1F_RARE_CANDY, RARE_CANDY
	object_event 7, 11, SPRITE_BALL_CUT_TREE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_CERULEANCAVE1F_MAX_ELIXER, MAX_ELIXER
	object_event 29, 9, SPRITE_BALL_CUT_TREE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_CERULEANCAVE1F_MAX_REVIVE, MAX_REVIVE
	object_event 18, 3, SPRITE_BALL_CUT_TREE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_CERULEANCAVE1F_ULTRA_BALL, ULTRA_BALL

.Text:
	text "TODO"
	done
