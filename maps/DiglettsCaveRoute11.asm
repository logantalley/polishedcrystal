DiglettsCaveRoute11_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/DiglettsCaveRoute11.asm"

	def_coord_events

	def_bg_events

	def_object_events
	object_event 2, 3, SPRITE_GRAMPS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .GamblerText, -1 ; TEXT_DIGLETTSCAVEROUTE11_GAMBLER

.GamblerText:
	text "What a surprise!"
	line "DIGLETTs dug this"
	cont "long tunnel!"
	para "It goes right to"
	line "VIRIDIAN CITY!"
	done
