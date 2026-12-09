SaffronPokecenter_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/SaffronPokecenter.asm"

	def_coord_events

	def_bg_events

	def_object_events
	pc_nurse_event 3, 1 ; TEXT_SAFFRONPOKECENTER_NURSE
	object_event 5, 5, SPRITE_BEAUTY, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .BeautyText, -1 ; TEXT_SAFFRONPOKECENTER_BEAUTY
	object_event 8, 3, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .GentlemanText, -1 ; TEXT_SAFFRONPOKECENTER_GENTLEMAN
	object_event 11, 2, SPRITE_LINK_RECEPTIONIST, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_SAFFRONPOKECENTER_LINK_RECEPTIONIST
	pokemon_event 4, 1, CHANSEY, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_PINK, .Todo, -1 ; TEXT_SAFFRONPOKECENTER_CHANSEY

.BeautyText:
	text "POKéMON growth"
	line "rates differ from"
	cont "specie to specie."
	done

.GentlemanText:
	text "SILPH CO. is very"
	line "famous. That's"
	cont "why it attracted"
	cont "TEAM ROCKET!"
	done

.Todo:
	text "TODO"
	done
