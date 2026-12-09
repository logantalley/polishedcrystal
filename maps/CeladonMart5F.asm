CeladonMart5F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/CeladonMart5F.asm"

	def_coord_events

	def_bg_events
	bg_event 14,  1, BGEVENT_JUMPTEXT, .CurrentFloorSignText ; TEXT_CELADONMART5F_CURRENT_FLOOR_SIGN

	def_object_events
	object_event 14, 5, SPRITE_GENTLEMAN, SPRITEMOVEDATA_WALK_UP_DOWN, 2, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .GentlemanText, -1 ; TEXT_CELADONMART5F_GENTLEMAN
	object_event 2, 6, SPRITE_SAILOR, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .SailorText, -1 ; TEXT_CELADONMART5F_SAILOR
	object_event 5, 3, SPRITE_CLERK, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_CELADONMART5F_CLERK1
	object_event 6, 3, SPRITE_CLERK, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_CELADONMART5F_CLERK2

.GentlemanText:
	text "POKéMON ability"
	line "enhancers can be"
	cont "bought only here."
	para "Use CALCIUM to"
	line "increase SPECIAL"
	cont "abilities."
	para "Use CARBOS to"
	line "increase SPEED."
	done

.SailorText:
	text "I'm here for"
	line "POKéMON ability"
	cont "enhancers."
	para "PROTEIN increases"
	line "ATTACK power."
	para "IRON increases"
	line "DEFENSE!"
	done

.Todo:
	text "TODO"
	done

.CurrentFloorSignText:
	text "5F: DRUG STORE"
	done
