VermilionTradeHouse_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/VermilionTradeHouse.asm"

	def_coord_events

	def_bg_events

	def_object_events
	object_event 3, 5, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_VERMILIONTRADEHOUSE_GENTLEMAN

.Todo:
	text "TODO"
	done
