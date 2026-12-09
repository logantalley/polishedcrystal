CeladonPokecenter_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/CeladonPokecenter.asm"

	def_coord_events

	def_bg_events

	def_object_events
	pc_nurse_event 3, 1 ; TEXT_CELADONPOKECENTER_NURSE
	object_event 7, 3, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .GentlemanText, -1 ; TEXT_CELADONPOKECENTER_GENTLEMAN
	object_event 10, 5, SPRITE_BEAUTY, SPRITEMOVEDATA_WANDER, 2, 2, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .BeautyText, -1 ; TEXT_CELADONPOKECENTER_BEAUTY
	object_event 11, 2, SPRITE_LINK_RECEPTIONIST, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_CELADONPOKECENTER_LINK_RECEPTIONIST
	pokemon_event 4, 1, CHANSEY, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_PINK, .Todo, -1 ; TEXT_CELADONPOKECENTER_CHANSEY

.GentlemanText:
	text "POKé FLUTE awakens"
	line "POKéMON with a"
	cont "sound that only"
	cont "they can hear!"
	done

.BeautyText:
	text "I rode uphill on"
	line "CYCLING ROAD from"
	cont "FUCHSIA!"
	done

.Todo:
	text "TODO"
	done
