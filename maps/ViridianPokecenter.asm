ViridianPokecenter_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/ViridianPokecenter.asm"

	def_coord_events

	def_bg_events

	def_object_events
	pc_nurse_event 3, 1 ; TEXT_VIRIDIANPOKECENTER_NURSE
	object_event 10, 5, SPRITE_GENTLEMAN, SPRITEMOVEDATA_WALK_UP_DOWN, 2, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .GentlemanText, -1 ; TEXT_VIRIDIANPOKECENTER_GENTLEMAN
	object_event 4, 3, SPRITE_ACE_TRAINER_M, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .CooltrainerMText, -1 ; TEXT_VIRIDIANPOKECENTER_COOLTRAINER_M
	object_event 11, 2, SPRITE_LINK_RECEPTIONIST, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_VIRIDIANPOKECENTER_LINK_RECEPTIONIST
	pokemon_event 4, 1, CHANSEY, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_PINK, .Todo, -1 ; TEXT_VIRIDIANPOKECENTER_CHANSEY

.GentlemanText:
	text "You can use that"
	line "PC in the corner."
	para "The receptionist"
	line "told me. So kind!"
	done

.CooltrainerMText:
	text "There's a POKéMON"
	line "CENTER in every"
	cont "town ahead."
	para "They don't charge"
	line "any money either!"
	done

.Todo:
	text "TODO"
	done
