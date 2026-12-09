ViridianMart_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/ViridianMart.asm"

	def_coord_events

	def_bg_events

	def_object_events
	object_event 0, 5, SPRITE_CLERK, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_VIRIDIANMART_CLERK
	object_event 5, 5, SPRITE_YOUNGSTER, SPRITEMOVEDATA_WALK_UP_DOWN, 2, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .YoungsterText, -1 ; TEXT_VIRIDIANMART_YOUNGSTER
	object_event 3, 3, SPRITE_ACE_TRAINER_M, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .CooltrainerMText, -1 ; TEXT_VIRIDIANMART_COOLTRAINER_M

.Todo:
	text "TODO"
	done

.YoungsterText:
	text "This shop sells a"
	line "lot of PARLYZ"
	cont "HEALs."
	done

.CooltrainerMText:
	text "The shop finally"
	line "has some POTIONs"
	cont "in stock."
	done
