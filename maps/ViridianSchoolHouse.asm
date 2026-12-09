ViridianSchoolHouse_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/ViridianSchoolHouse.asm"

	def_coord_events

	def_bg_events

	def_object_events
	object_event 3, 5, SPRITE_LASS, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .BrunetteGirlText, -1 ; TEXT_VIRIDIANSCHOOLHOUSE_BRUNETTE_GIRL
	object_event 4, 1, SPRITE_ACE_TRAINER_F, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_VIRIDIANSCHOOLHOUSE_COOLTRAINER_F
	object_event 4, 5, SPRITE_TWIN, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_VIRIDIANSCHOOLHOUSE_LITTLE_GIRL

.BrunetteGirlText:
	text "Whew! I'm trying"
	line "to memorize all"
	cont "my notes."
	done

.Todo:
	text "TODO"
	done
