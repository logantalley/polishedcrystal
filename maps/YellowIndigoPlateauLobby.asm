YellowIndigoPlateauLobby_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/YellowIndigoPlateauLobby.asm"

	def_coord_events

	def_bg_events

	def_object_events
	object_event 7, 5, SPRITE_NURSE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_INDIGOPLATEAULOBBY_NURSE
	object_event 4, 9, SPRITE_GYM_GUY, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_INDIGOPLATEAULOBBY_GYM_GUIDE
	object_event 5, 1, SPRITE_ACE_TRAINER_F, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_INDIGOPLATEAULOBBY_COOLTRAINER_F
	object_event 0, 5, SPRITE_CLERK, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_INDIGOPLATEAULOBBY_CLERK
	object_event 13, 6, SPRITE_LINK_RECEPTIONIST, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_INDIGOPLATEAULOBBY_LINK_RECEPTIONIST
	pokemon_event 8, 5, CHANSEY, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_PINK, .Text, -1 ; TEXT_INDIGOPLATEAULOBBY_CHANSEY

.Text:
	text "TODO"
	done
