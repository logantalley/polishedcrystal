YellowCopycatsHouse1F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/YellowCopycatsHouse1F.asm"

	def_coord_events

	def_bg_events

	def_object_events
	object_event 2, 2, SPRITE_POKEFAN_F, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_COPYCATSHOUSE1F_MIDDLE_AGED_WOMAN
	object_event 5, 4, SPRITE_POKEFAN_M, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_COPYCATSHOUSE1F_MIDDLE_AGED_MAN
	pokemon_event 1, 4, CHANSEY, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_PINK, .Text, -1 ; TEXT_COPYCATSHOUSE1F_CHANSEY

.Text:
	text "TODO"
	done
