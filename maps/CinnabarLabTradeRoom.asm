CinnabarLabTradeRoom_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/CinnabarLabTradeRoom.asm"

	def_coord_events

	def_bg_events

	def_object_events
	object_event 3, 2, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .SuperNerdText, -1 ; TEXT_CINNABARLABTRADEROOM_SUPER_NERD
	object_event 1, 4, SPRITE_GRAMPS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_CINNABARLABTRADEROOM_GRAMPS
	object_event 5, 5, SPRITE_BEAUTY, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_CINNABARLABTRADEROOM_BEAUTY

.SuperNerdText:
	text "I found this very"
	line "strange fossil in"
	cont "MT.MOON!"
	para "I think it's a"
	line "rare, prehistoric"
	cont "POKéMON!"
	done

.Todo:
	text "TODO"
	done
