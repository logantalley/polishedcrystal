SSAnneBow_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/SSAnneBow.asm"

	def_coord_events

	def_bg_events

	def_object_events
	object_event 5, 2, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .SuperNerdText, -1 ; TEXT_SSANNEBOW_SUPER_NERD
	object_event 4, 9, SPRITE_SAILOR, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Sailor1Text, -1 ; TEXT_SSANNEBOW_SAILOR1
	object_event 7, 11, SPRITE_ACE_TRAINER_M, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .CooltrainerMText, -1 ; TEXT_SSANNEBOW_COOLTRAINER_M
	object_event 4, 4, SPRITE_SAILOR, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_SSANNEBOW_SAILOR2, OPP_SAILOR, 1
	object_event 10, 8, SPRITE_SAILOR, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_SSANNEBOW_SAILOR3, OPP_SAILOR, 2

.SuperNerdText:
	text "The party's over."
	line "The ship will be"
	cont "departing soon."
	done

.Sailor1Text:
	text "Scrubbing decks"
	line "is hard work!"
	done

.CooltrainerMText:
	text "Urf. I feel ill."
	para "I stepped out to"
	line "get some air."
	done

.Todo:
	text "TODO"
	done
