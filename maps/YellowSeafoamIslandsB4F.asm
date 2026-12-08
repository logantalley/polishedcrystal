YellowSeafoamIslandsB4F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/YellowSeafoamIslandsB4F.asm"

	def_coord_events

	def_bg_events
	bg_event  9, 15, BGEVENT_JUMPTEXT, .Text ; TEXT_SEAFOAMISLANDSB4F_BOULDERS_SIGN
	bg_event 23,  1, BGEVENT_JUMPTEXT, .Text ; TEXT_SEAFOAMISLANDSB4F_DANGER_SIGN

	def_object_events
	strengthboulder_event 4, 15 ; TEXT_SEAFOAMISLANDSB4F_BOULDER1
	strengthboulder_event 5, 15 ; TEXT_SEAFOAMISLANDSB4F_BOULDER2
	pokemon_event 6, 1, PIDGEY, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_BROWN, .Text, -1 ; TEXT_SEAFOAMISLANDSB4F_ARTICUNO, ARTICUNO, 50

.Text:
	text "TODO"
	done
