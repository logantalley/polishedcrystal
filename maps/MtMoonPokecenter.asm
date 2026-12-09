MtMoonPokecenter_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/MtMoonPokecenter.asm"

	def_coord_events

	def_bg_events

	def_object_events
	pc_nurse_event 3, 1 ; TEXT_MTMOONPOKECENTER_NURSE
	object_event 4, 3, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .YoungsterText, -1 ; TEXT_MTMOONPOKECENTER_YOUNGSTER
	object_event 7, 3, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .GentlemanText, -1 ; TEXT_MTMOONPOKECENTER_GENTLEMAN
	object_event 10, 6, SPRITE_POKEFAN_M, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 2, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_MTMOONPOKECENTER_MAGIKARP_SALESMAN
	object_event 7, 2, SPRITE_BOOK_PAPER_POKEDEX, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_MTMOONPOKECENTER_CLIPBOARD
	object_event 11, 2, SPRITE_LINK_RECEPTIONIST, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_MTMOONPOKECENTER_LINK_RECEPTIONIST
	pokemon_event 4, 1, CHANSEY, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_PINK, .Todo, -1 ; TEXT_MTMOONPOKECENTER_CHANSEY

.YoungsterText:
	text "I've 6 POKé BALLs"
	line "set in my belt."
	para "At most, you can"
	line "carry 6 POKéMON."
	done

.GentlemanText:
	text "TEAM ROCKET"
	line "attacks CERULEAN"
	cont "citizens..."
	para "TEAM ROCKET is"
	line "always in the"
	cont "news!"
	done

.Todo:
	text "TODO"
	done
