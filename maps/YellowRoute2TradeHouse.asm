YellowRoute2TradeHouse_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/YellowRoute2TradeHouse.asm"

	def_coord_events

	def_bg_events

	def_object_events
	object_event 2, 4, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_ROUTE2TRADEHOUSE_SCIENTIST
	object_event 4, 1, SPRITE_GAMEBOY_KID, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_ROUTE2TRADEHOUSE_GAMEBOY_KID

.Text:
	text "TODO"
	done
