YellowCeruleanCaveB1F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/YellowCeruleanCaveB1F.asm"

	def_coord_events

	def_bg_events

	def_object_events
	pokemon_event 27, 13, NIDORINO, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_PURPLE, .Text, -1 ; TEXT_CERULEANCAVEB1F_MEWTWO, MEWTWO, 70
	object_event 26, 1, SPRITE_BALL_CUT_TREE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_CERULEANCAVEB1F_ULTRA_BALL1, ULTRA_BALL
	object_event 2, 13, SPRITE_BALL_CUT_TREE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_CERULEANCAVEB1F_ULTRA_BALL2, ULTRA_BALL
	object_event 3, 13, SPRITE_BALL_CUT_TREE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_CERULEANCAVEB1F_MAX_REVIVE, MAX_REVIVE
	object_event 15, 3, SPRITE_BALL_CUT_TREE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_CERULEANCAVEB1F_MAX_ELIXER, MAX_ELIXER

.Text:
	text "TODO"
	done
