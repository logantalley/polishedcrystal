CinnabarIsland_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/CinnabarIsland.asm"

	def_coord_events

	def_bg_events
	bg_event  9,  5, BGEVENT_JUMPTEXT, .SignText ; TEXT_CINNABARISLAND_SIGN
	bg_event 16, 11, BGEVENT_JUMPTEXT, .Todo ; TEXT_CINNABARISLAND_MART_SIGN
	bg_event 12, 11, BGEVENT_JUMPTEXT, .Todo ; TEXT_CINNABARISLAND_POKECENTER_SIGN
	bg_event  9, 11, BGEVENT_JUMPTEXT, .PokemonlabSignText ; TEXT_CINNABARISLAND_POKEMONLAB_SIGN
	bg_event 13,  3, BGEVENT_JUMPTEXT, .GymSignText ; TEXT_CINNABARISLAND_GYM_SIGN

	def_object_events
	object_event 12, 5, SPRITE_LASS, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 2, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .GirlText, -1 ; TEXT_CINNABARISLAND_GIRL
	object_event 14, 6, SPRITE_GRAMPS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .GamblerText, -1 ; TEXT_CINNABARISLAND_GAMBLER

.GirlText:
	text "CINNABAR GYM's"
	line "BLAINE is an odd"
	cont "man who has lived"
	cont "here for decades."
	done

.GamblerText:
	text "Scientists conduct"
	line "experiments in"
	cont "the burned-out"
	cont "building."
	done

.SignText:
	text "CINNABAR ISLAND"
	line "The Fiery Town of"
	cont "Burning Desire"
	done

.Todo:
	text "TODO"
	done

.PokemonlabSignText:
	text "POKéMON LAB"
	done

.GymSignText:
	text "CINNABAR ISLAND"
	line "POKéMON GYM"
	cont "LEADER: BLAINE"
	para "The Hot-Headed"
	line "Quiz Master!"
	done
