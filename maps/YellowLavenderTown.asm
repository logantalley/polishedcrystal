YellowLavenderTown_MapScriptHeader:
	def_scene_scripts

	def_callbacks

INCLUDE "data/maps/yellow_warps/YellowLavenderTown.asm"

	def_coord_events

	def_bg_events
	bg_event 11,  9, BGEVENT_JUMPTEXT, .Text ; TEXT_LAVENDERTOWN_SIGN
	bg_event  9,  3, BGEVENT_JUMPTEXT, .Text ; TEXT_LAVENDERTOWN_SILPH_SCOPE_SIGN
	bg_event 16, 13, BGEVENT_JUMPTEXT, .Text ; TEXT_LAVENDERTOWN_MART_SIGN
	bg_event  4,  5, BGEVENT_JUMPTEXT, .Text ; TEXT_LAVENDERTOWN_POKECENTER_SIGN
	bg_event  5,  9, BGEVENT_JUMPTEXT, .Text ; TEXT_LAVENDERTOWN_POKEMON_HOUSE_SIGN
	bg_event 17,  7, BGEVENT_JUMPTEXT, .Text ; TEXT_LAVENDERTOWN_POKEMON_TOWER_SIGN

	def_object_events
	object_event 15, 9, SPRITE_TWIN, SPRITEMOVEDATA_WANDER, 2, 2, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_LAVENDERTOWN_LITTLE_GIRL
	object_event 9, 10, SPRITE_ACE_TRAINER_M, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_LAVENDERTOWN_COOLTRAINER_M
	object_event 8, 7, SPRITE_SUPER_NERD, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 2, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, .Text, -1 ; TEXT_LAVENDERTOWN_SUPER_NERD

.Text:
	text "TODO"
	done
