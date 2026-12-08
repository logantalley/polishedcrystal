YellowCeladonMansionRoofHouse_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/YellowCeladonMansionRoofHouse.asm"

	def_coord_events

	def_bg_events

	def_object_events
	object_event 2, 2, SPRITE_HIKER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_CELADONMANSION_ROOF_HOUSE_HIKER
	object_event 4, 3, SPRITE_BALL_CUT_TREE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_CELADONMANSION_ROOF_HOUSE_EEVEE_POKEBALL

.Text:
	text "TODO"
	done
