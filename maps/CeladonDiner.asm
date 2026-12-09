CeladonDiner_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/CeladonDiner.asm"

	def_coord_events

	def_bg_events

	def_object_events
	object_event 8, 5, SPRITE_BAKER, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 2, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .CookText, -1 ; TEXT_CELADONDINER_COOK
	object_event 7, 2, SPRITE_POKEFAN_F, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .MiddleAgedWomanText, -1 ; TEXT_CELADONDINER_MIDDLE_AGED_WOMAN
	object_event 1, 4, SPRITE_POKEFAN_M, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .MiddleAgedManText, -1 ; TEXT_CELADONDINER_MIDDLE_AGED_MAN
	object_event 5, 3, SPRITE_FISHER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .FisherText, -1 ; TEXT_CELADONDINER_FISHER
	object_event 0, 1, SPRITE_GYM_GUY, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_CELADONDINER_GYM_GUIDE

.CookText:
	text "Hi!"
	para "We're taking a"
	line "break now."
	done

.MiddleAgedWomanText:
	text "My POKéMON are"
	line "weak, so I often"
	cont "have to go to the"
	cont "DRUG STORE."
	done

.MiddleAgedManText:
	text "Psst! There's a"
	line "basement under"
	cont "the GAME CORNER."
	done

.FisherText:
	text "Munch..."
	para "The man at that"
	line "table lost it all"
	cont "at the slots."
	done

.Todo:
	text "TODO"
	done
