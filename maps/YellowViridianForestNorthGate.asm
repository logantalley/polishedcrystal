YellowViridianForestNorthGate_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/YellowViridianForestNorthGate.asm"

	def_coord_events

	def_bg_events

	def_object_events
	object_event 3, 2, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_VIRIDIANFORESTNORTHGATE_SUPER_NERD
	object_event 2, 5, SPRITE_GRAMPS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_VIRIDIANFORESTNORTHGATE_GRAMPS

.Text:
	text "TODO"
	done
