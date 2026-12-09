CeladonChiefHouse_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/CeladonChiefHouse.asm"

	def_coord_events

	def_bg_events

	def_object_events
	object_event 4, 2, SPRITE_GRAMPS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .ChiefText, -1 ; TEXT_CELADONCHIEFHOUSE_CHIEF
	object_event 1, 4, SPRITE_ROCKET, SPRITEMOVEDATA_WANDER, 2, 2, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .RocketText, -1 ; TEXT_CELADONCHIEFHOUSE_ROCKET
	object_event 5, 6, SPRITE_SAILOR, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .SailorText, -1 ; TEXT_CELADONCHIEFHOUSE_SAILOR

.ChiefText:
	text "Hehehe! The slots"
	line "just reel in the"
	cont "dough, big time!"
	done

.RocketText:
	text "CHIEF!"
	para "We just shipped"
	line "2000 POKéMON as"
	cont "slot prizes!"
	done

.SailorText:
	text "Don't touch the"
	line "poster at the"
	cont "GAME CORNER!"
	para "There's no secret"
	line "switch behind it!"
	done
