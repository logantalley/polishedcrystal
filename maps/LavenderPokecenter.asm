LavenderPokecenter_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/LavenderPokecenter.asm"

	def_coord_events

	def_bg_events

	def_object_events
	pc_nurse_event 3, 1 ; TEXT_LAVENDERPOKECENTER_NURSE
	object_event 5, 3, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .GentlemanText, -1 ; TEXT_LAVENDERPOKECENTER_GENTLEMAN
	object_event 10, 5, SPRITE_TWIN, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 2, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .LittleGirlText, -1 ; TEXT_LAVENDERPOKECENTER_LITTLE_GIRL
	object_event 11, 2, SPRITE_LINK_RECEPTIONIST, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_LAVENDERPOKECENTER_LINK_RECEPTIONIST
	pokemon_event 4, 1, CHANSEY, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_PINK, .Todo, -1 ; TEXT_LAVENDERPOKECENTER_CHANSEY

.GentlemanText:
	text "TEAM ROCKET will"
	line "do anything for"
	cont "the sake of gold!"
	done

.LittleGirlText:
	text "I saw CUBONE's"
	line "mother die trying"
	cont "to escape from"
	cont "TEAM ROCKET!"
	done

.Todo:
	text "TODO"
	done
