YellowPokemonTower2F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/YellowPokemonTower2F.asm"

	def_coord_events

	def_bg_events

	def_object_events
	object_event 14, 5, SPRITE_BLUE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_POKEMONTOWER2F_RIVAL
	object_event 3, 7, SPRITE_HEX_MANIAC, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_POKEMONTOWER2F_CHANNELER

.Text:
	text "TODO"
	done
