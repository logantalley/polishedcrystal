PokemonFanClub_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/PokemonFanClub.asm"

	def_coord_events

	def_bg_events

	def_object_events
	object_event 6, 3, SPRITE_FISHER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_POKEMONFANCLUB_CLEFAIRY_FAN
	object_event 1, 3, SPRITE_LASS, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_POKEMONFANCLUB_SEEL_FAN
	object_event 6, 4, SPRITE_CLEFAIRY, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_POKEMONFANCLUB_CLEFAIRY
	pokemon_event 1, 4, SEEL, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_WHITE, .Todo, -1 ; TEXT_POKEMONFANCLUB_SEEL
	object_event 3, 1, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_POKEMONFANCLUB_CHAIRMAN
	object_event 5, 1, SPRITE_LINK_RECEPTIONIST, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .ReceptionistText, -1 ; TEXT_POKEMONFANCLUB_RECEPTIONIST

.Todo:
	text "TODO"
	done

.ReceptionistText:
	text "Our CHAIRMAN is"
	line "very vocal about"
	cont "POKéMON."
	done
