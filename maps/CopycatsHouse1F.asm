CopycatsHouse1F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/CopycatsHouse1F.asm"

	def_coord_events

	def_bg_events

	def_object_events
	object_event 2, 2, SPRITE_POKEFAN_F, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .MiddleAgedWomanText, -1 ; TEXT_COPYCATSHOUSE1F_MIDDLE_AGED_WOMAN
	object_event 5, 4, SPRITE_POKEFAN_M, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .MiddleAgedManText, -1 ; TEXT_COPYCATSHOUSE1F_MIDDLE_AGED_MAN
	pokemon_event 1, 4, CHANSEY, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_PINK, .Todo, -1 ; TEXT_COPYCATSHOUSE1F_CHANSEY

.MiddleAgedWomanText:
	text "My daughter is so"
	line "self-centered."
	cont "She only has a"
	cont "few friends."
	done

.MiddleAgedManText:
	text "My daughter likes"
	line "to mimic people."
	para "Her mimicry has"
	line "earned her the"
	cont "nickname COPYCAT"
	cont "around here!"
	done

.Todo:
	text "TODO"
	done
