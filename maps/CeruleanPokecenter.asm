CeruleanPokecenter_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/CeruleanPokecenter.asm"

	def_coord_events

	def_bg_events

	def_object_events
	pc_nurse_event 3, 1 ; TEXT_CERULEANPOKECENTER_NURSE
	object_event 10, 5, SPRITE_SUPER_NERD, SPRITEMOVEDATA_WANDER, 2, 2, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .SuperNerdText, -1 ; TEXT_CERULEANPOKECENTER_SUPER_NERD
	object_event 4, 3, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .GentlemanText, -1 ; TEXT_CERULEANPOKECENTER_GENTLEMAN
	object_event 11, 2, SPRITE_LINK_RECEPTIONIST, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_CERULEANPOKECENTER_LINK_RECEPTIONIST
	pokemon_event 4, 1, CHANSEY, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_PINK, .Todo, -1 ; TEXT_CERULEANPOKECENTER_CHANSEY

.SuperNerdText:
	text "That BILL!"
	para "I heard that"
	line "he'll do whatever"
	cont "it takes to get"
	cont "rare POKéMON!"
	done

.GentlemanText:
	text "Have you heard"
	line "about BILL?"
	para "Everyone calls"
	line "him a POKéMANIAC!"
	para "I think people"
	line "are just jealous"
	cont "of BILL, though."
	para "Who wouldn't want"
	line "to boast about"
	cont "their POKéMON?"
	done

.Todo:
	text "TODO"
	done
