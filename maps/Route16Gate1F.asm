Route16Gate1F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/Route16Gate1F.asm"

	def_coord_events

	def_bg_events

	def_object_events
	object_event 4, 5, SPRITE_OFFICER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_ROUTE16GATE1F_GUARD
	object_event 4, 3, SPRITE_GRAMPS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .GamblerText, -1 ; TEXT_ROUTE16GATE1F_GAMBLER

.Todo:
	text "TODO"
	done

.GamblerText:
	text "How'd you get in?"
	line "Good effort!"
	done
