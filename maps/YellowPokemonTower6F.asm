YellowPokemonTower6F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/YellowPokemonTower6F.asm"

	def_coord_events

	def_bg_events

	def_object_events
	object_event 12, 10, SPRITE_HEX_MANIAC, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_POKEMONTOWER6F_CHANNELER1, OPP_CHANNELER, 19
	object_event 9, 5, SPRITE_HEX_MANIAC, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_POKEMONTOWER6F_CHANNELER2, OPP_CHANNELER, 20
	object_event 16, 5, SPRITE_HEX_MANIAC, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_POKEMONTOWER6F_CHANNELER3, OPP_CHANNELER, 21
	object_event 6, 8, SPRITE_BALL_CUT_TREE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_POKEMONTOWER6F_RARE_CANDY, RARE_CANDY
	object_event 14, 14, SPRITE_BALL_CUT_TREE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_POKEMONTOWER6F_X_ACCURACY, X_ACCURACY

.Text:
	text "TODO"
	done
