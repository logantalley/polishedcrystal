PokemonTower5F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/PokemonTower5F.asm"

	def_coord_events

	def_bg_events

	def_object_events
	object_event 12, 8, SPRITE_HEX_MANIAC, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Channeler1Text, -1 ; TEXT_POKEMONTOWER5F_CHANNELER1
	object_event 17, 7, SPRITE_HEX_MANIAC, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_POKEMONTOWER5F_CHANNELER2, OPP_CHANNELER, 14
	object_event 14, 3, SPRITE_HEX_MANIAC, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_POKEMONTOWER5F_CHANNELER3, OPP_CHANNELER, 16
	object_event 6, 10, SPRITE_HEX_MANIAC, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_POKEMONTOWER5F_CHANNELER4, OPP_CHANNELER, 17
	object_event 9, 16, SPRITE_HEX_MANIAC, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_POKEMONTOWER5F_CHANNELER5, OPP_CHANNELER, 18
	object_event 6, 14, SPRITE_BALL_CUT_TREE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_POKEMONTOWER5F_NUGGET, NUGGET

.Channeler1Text:
	text "Come, child! I"
	line "sealed this space"
	cont "with white magic!"
	para "You can rest here!"
	done

.Todo:
	text "TODO"
	done
