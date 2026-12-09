FuchsiaPokecenter_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/FuchsiaPokecenter.asm"

	def_coord_events

	def_bg_events

	def_object_events
	pc_nurse_event 3, 1 ; TEXT_FUCHSIAPOKECENTER_NURSE
	object_event 4, 3, SPRITE_ROCKER, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .RockerText, -1 ; TEXT_FUCHSIAPOKECENTER_ROCKER
	object_event 6, 5, SPRITE_ACE_TRAINER_F, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 2, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .CooltrainerFText, -1 ; TEXT_FUCHSIAPOKECENTER_COOLTRAINER_F
	object_event 11, 2, SPRITE_LINK_RECEPTIONIST, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Todo, -1 ; TEXT_FUCHSIAPOKECENTER_LINK_RECEPTIONIST
	pokemon_event 4, 1, CHANSEY, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_PINK, .Todo, -1 ; TEXT_FUCHSIAPOKECENTER_CHANSEY

.RockerText:
	text "You can't win"
	line "with just one"
	cont "strong POKéMON."
	para "It's tough, but"
	line "you have to raise"
	cont "them evenly."
	done

.CooltrainerFText:
	text "There's a narrow"
	line "trail west of"
	cont "VIRIDIAN CITY."
	para "It goes to POKéMON"
	line "LEAGUE HQ."
	cont "The HQ governs"
	cont "all trainers."
	done

.Todo:
	text "TODO"
	done
