RockTunnelPokecenter_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/RockTunnelPokecenter.asm"

	def_coord_events

	def_bg_events

	def_object_events
	pc_nurse_event 3, 1 ; TEXT_ROCKTUNNELPOKECENTER_NURSE
	object_event 7, 3, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .GentlemanText, -1 ; TEXT_ROCKTUNNELPOKECENTER_GENTLEMAN
	object_event 2, 5, SPRITE_FISHER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .FisherText, -1 ; TEXT_ROCKTUNNELPOKECENTER_FISHER
	object_event 11, 2, SPRITE_LINK_RECEPTIONIST, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_ROCKTUNNELPOKECENTER_LINK_RECEPTIONIST
	pokemon_event 4, 1, CHANSEY, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_PINK, .Todo, -1 ; TEXT_ROCKTUNNELPOKECENTER_CHANSEY

.GentlemanText:
	text "The element types"
	line "of POKéMON make"
	cont "them stronger"
	cont "than some types"
	cont "and weaker than"
	cont "others!"
	done

.FisherText:
	text "I sold a useless"
	line "NUGGET for ¥5000!"
	done

.Todo:
	text "TODO"
	done
