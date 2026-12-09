CeladonMansionRoofHouse_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/CeladonMansionRoofHouse.asm"

	def_coord_events

	def_bg_events

	def_object_events
	object_event 2, 2, SPRITE_HIKER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .TextCeladonmansionRoofHouseHikerText, -1 ; TEXT_CELADONMANSION_ROOF_HOUSE_HIKER
	object_event 4, 3, SPRITE_BALL_CUT_TREE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_CELADONMANSION_ROOF_HOUSE_EEVEE_POKEBALL

.TextCeladonmansionRoofHouseHikerText:
	text "I know everything"
	line "about the world"
	cont "of POKéMON in"
	cont "your GAME BOY!"
	para "Get together with"
	line "your friends and"
	cont "trade POKéMON!"
	done

.Todo:
	text "TODO"
	done
