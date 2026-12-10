SummerBeachHouse_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/SummerBeachHouse.asm"

	def_coord_events

	def_bg_events
	bg_event  3,  0, BGEVENT_JUMPTEXT, .Poster1Text ; TEXT_SUMMERBEACHHOUSE_POSTER1
	bg_event  7,  0, BGEVENT_JUMPTEXT, .Poster2Text ; TEXT_SUMMERBEACHHOUSE_POSTER2
	bg_event 11,  0, BGEVENT_JUMPTEXT, .Poster3Text ; TEXT_SUMMERBEACHHOUSE_POSTER3
	bg_event 13,  1, BGEVENT_JUMPTEXT, .PrinterText ; TEXT_SUMMERBEACHHOUSE_PRINTER

	def_object_events
	object_event 2, 3, SPRITE_FISHING_GURU, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .SurfinDudeText, -1 ; TEXT_SUMMERBEACHHOUSE_SURFINDUDE
	pokemon_event 5, 3, PIKACHU, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_YELLOW, .PikachuText, -1 ; TEXT_SUMMERBEACHHOUSE_PIKACHU

; Without a surfing Pikachu (the surfing minigame isn't ported) everything
; here shows Yellow's ordinary texts.
.SurfinDudeText:
	text "Dogs and burgers"
	line "on special today!"
	done

.PikachuText:
	text "PIKACHU: Pikaa"
	done

.Poster1Text:
	text "30 years of waves!"
	line "SURFIN' DUDE"
	done

.Poster2Text:
	text "SUMMER BEACH HOUSE"
	line "POKéMON welcome!"
	done

.Poster3Text:
	text "The sea unites"
	line "all in surfdom!"
	done

.PrinterText:
	text "It's some sort of"
	line "a machine..."
	done
