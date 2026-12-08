YellowRoute7Gate_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/YellowRoute7Gate.asm"

	def_coord_events

	def_bg_events

	def_object_events
	object_event 3, 1, SPRITE_OFFICER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_ROUTE7GATE_GUARD

.Text:
	text "TODO"
	done
