VermilionPokecenter_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/VermilionPokecenter.asm"

	def_coord_events

	def_bg_events

	def_object_events
	pc_nurse_event 3, 1 ; TEXT_VERMILIONPOKECENTER_NURSE
	object_event 10, 5, SPRITE_FISHING_GURU, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .FishingGuruText, -1 ; TEXT_VERMILIONPOKECENTER_FISHING_GURU
	object_event 5, 4, SPRITE_SAILOR, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .SailorText, -1 ; TEXT_VERMILIONPOKECENTER_SAILOR
	object_event 11, 2, SPRITE_LINK_RECEPTIONIST, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_VERMILIONPOKECENTER_LINK_RECEPTIONIST
	pokemon_event 4, 1, CHANSEY, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_PINK, .Todo, -1 ; TEXT_VERMILIONPOKECENTER_CHANSEY

.FishingGuruText:
	text "Even if they are"
	line "the same level,"
	cont "POKéMON can have"
	cont "very different"
	cont "abilities."
	para "A POKéMON raised"
	line "by a trainer is"
	cont "stronger than one"
	cont "in the wild."
	done

.SailorText:
	text "My POKéMON was"
	line "poisoned! It"
	cont "fainted while we"
	cont "were walking!"
	done

.Todo:
	text "TODO"
	done
