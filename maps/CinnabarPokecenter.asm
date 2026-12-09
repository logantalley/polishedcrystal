CinnabarPokecenter_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/CinnabarPokecenter.asm"

	def_coord_events

	def_bg_events

	def_object_events
	pc_nurse_event 3, 1 ; TEXT_CINNABARPOKECENTER_NURSE
	object_event 9, 4, SPRITE_ACE_TRAINER_F, SPRITEMOVEDATA_WANDER, 2, 2, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .CooltrainerFText, -1 ; TEXT_CINNABARPOKECENTER_COOLTRAINER_F
	object_event 2, 6, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .GentlemanText, -1 ; TEXT_CINNABARPOKECENTER_GENTLEMAN
	object_event 11, 2, SPRITE_LINK_RECEPTIONIST, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_CINNABARPOKECENTER_LINK_RECEPTIONIST
	pokemon_event 4, 1, CHANSEY, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_PINK, .Todo, -1 ; TEXT_CINNABARPOKECENTER_CHANSEY

.CooltrainerFText:
	text "You can cancel"
	line "evolution."
	para "When a POKéMON is"
	line "evolving, you can"
	cont "stop it and leave"
	cont "it the way it is."
	done

.GentlemanText:
	text "Do you have any"
	line "friends?"
	para "POKéMON you get"
	line "in trades grow"
	cont "very quickly."
	para "I think it's"
	line "worth a try!"
	done

.Todo:
	text "TODO"
	done
