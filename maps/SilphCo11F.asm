SilphCo11F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/SilphCo11F.asm"

	def_coord_events

	def_bg_events

	def_object_events
	object_event 7, 5, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_SILPHCO11F_SILPH_PRESIDENT
	object_event 10, 5, SPRITE_BEAUTY, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .BeautyText, -1 ; TEXT_SILPHCO11F_BEAUTY
	object_event 6, 9, SPRITE_GIOVANNI, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .GiovanniText, -1 ; TEXT_SILPHCO11F_GIOVANNI, OPP_GIOVANNI, 2
	object_event 2, 8, SPRITE_JAMES, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_SILPHCO11F_JAMES
	object_event 15, 9, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_SILPHCO11F_ROCKET, OPP_ROCKET, 40
	object_event 3, 8, SPRITE_JESSIE, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_SILPHCO11F_JESSIE

.Todo:
	text "TODO"
	done

.BeautyText:
	text "SECRETARY: Thank"
	line "you for rescuing"
	cont "all of us!"
	para "We admire your"
	line "courage."
	done

.GiovanniText:
	text "Ah, <PLAYER>!"
	line "So we meet again!"
	para "The PRESIDENT and"
	line "I are discussing"
	cont "a vital business"
	cont "proposition."
	para "Keep your nose"
	line "out of grown-up"
	cont "matters..."
	para "or, experience a"
	line "world of pain!"
	done
