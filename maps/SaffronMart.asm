SaffronMart_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/SaffronMart.asm"

	def_coord_events

	def_bg_events

	def_object_events
	object_event 0, 5, SPRITE_CLERK, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_SAFFRONMART_CLERK
	object_event 4, 2, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .SuperNerdText, -1 ; TEXT_SAFFRONMART_SUPER_NERD
	object_event 6, 5, SPRITE_ACE_TRAINER_F, SPRITEMOVEDATA_WANDER, 2, 2, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .CooltrainerFText, -1 ; TEXT_SAFFRONMART_COOLTRAINER_F

.Todo:
	text "TODO"
	done

.SuperNerdText:
	text "MAX REPEL lasts"
	line "longer than SUPER"
	cont "REPEL for keeping"
	cont "weaker POKéMON"
	cont "away!"
	done

.CooltrainerFText:
	text "REVIVE is costly,"
	line "but it revives"
	cont "fainted POKéMON!"
	done
